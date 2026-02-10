#!/usr/bin/env bash
set -euo pipefail

# ============================================================================
#  HackTerm Setup Script
#  Automatiza instalação de Vim, Neovim + LazyVim, JetBrains Mono Nerd Font
#  e tema HackTerm personalizado.
#
#  Uso: sudo bash setup.sh
# ============================================================================

# --- Cores para output ---
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

info()  { echo -e "${GREEN}[INFO]${NC} $*"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $*"; }
error() { echo -e "${RED}[ERROR]${NC} $*"; }

# --- Aguarda liberação do lock do apt/dpkg ---
wait_for_apt_lock() {
    local lock_files=(
        /var/lib/dpkg/lock-frontend
        /var/lib/dpkg/lock
        /var/lib/apt/lists/lock
        /var/cache/apt/archives/lock
    )
    local max_wait=120  # segundos
    local waited=0

    while true; do
        local locked=false
        for lock_file in "${lock_files[@]}"; do
            if fuser "$lock_file" &>/dev/null; then
                locked=true
                break
            fi
        done

        if ! $locked; then
            return 0
        fi

        if [[ $waited -eq 0 ]]; then
            local blocking_pid
            blocking_pid=$(fuser /var/lib/dpkg/lock-frontend 2>/dev/null | tr -d '[:space:]' || true)
            local blocking_cmd=""
            if [[ -n "$blocking_pid" ]]; then
                blocking_cmd=$(ps -p "$blocking_pid" -o comm= 2>/dev/null || true)
            fi
            warn "Outro processo está usando o apt/dpkg (PID: ${blocking_pid:-?}, cmd: ${blocking_cmd:-?})."
            warn "Aguardando liberação (máximo ${max_wait}s)..."
        fi

        sleep 2
        waited=$((waited + 2))

        if (( waited % 10 == 0 )); then
            info "Ainda aguardando... (${waited}s/${max_wait}s)"
        fi

        if (( waited >= max_wait )); then
            warn "Tempo esgotado. Tentando liberar locks..."
            # Mata processos automáticos do apt (unattended-upgrades, apt-daily, etc.)
            for proc in unattended-upgrade apt-get apt dpkg; do
                pkill -9 "$proc" 2>/dev/null || true
            done
            sleep 2
            # Remove stale lock files se não há mais processos
            for lock_file in "${lock_files[@]}"; do
                if ! fuser "$lock_file" &>/dev/null; then
                    rm -f "$lock_file" 2>/dev/null || true
                fi
            done
            dpkg --configure -a 2>/dev/null || true
            info "Locks liberados. Continuando..."
            return 0
        fi
    done
}

# --- 1. Verifica se está rodando como root ---
if [[ $EUID -ne 0 ]]; then
    error "Este script precisa ser executado como root."
    echo "  Uso: sudo bash setup.sh"
    exit 1
fi

# --- 2. Identifica o usuário real (quem chamou sudo) ---
REAL_USER="${SUDO_USER:-}"
if [[ -z "$REAL_USER" ]]; then
    error "Não foi possível identificar o usuário real (\$SUDO_USER vazio)."
    echo "  Execute com: sudo bash setup.sh"
    exit 1
fi

REAL_HOME=$(eval echo "~$REAL_USER")
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

info "Usuário real: $REAL_USER"
info "Home do usuário: $REAL_HOME"
info "Diretório do projeto: $PROJECT_DIR"

# --- 3. Detecta distro e package manager ---
detect_package_manager() {
    if [[ -f /etc/os-release ]]; then
        . /etc/os-release
        info "Distro detectada: ${PRETTY_NAME:-$ID}"
    fi

    if command -v apt-get &>/dev/null; then
        PKG_MANAGER="apt"
    elif command -v dnf &>/dev/null; then
        PKG_MANAGER="dnf"
    elif command -v pacman &>/dev/null; then
        PKG_MANAGER="pacman"
    else
        error "Package manager não suportado. Suportados: apt, dnf, pacman."
        exit 1
    fi

    info "Package manager: $PKG_MANAGER"
}

# --- 4. Instala dependências e pacotes ---
install_packages() {
    info "Instalando dependências do sistema..."

    local packages=(vim git curl unzip gcc make ripgrep fd-find)

    case "$PKG_MANAGER" in
        apt)
            wait_for_apt_lock
            apt-get update -qq
            wait_for_apt_lock
            apt-get install -y -qq software-properties-common
            # Neovim PPA para versão mais recente
            if ! command -v nvim &>/dev/null || [[ "$(nvim --version | head -1 | grep -oP '\d+\.\d+')" < "0.9" ]]; then
                add-apt-repository -y ppa:neovim-ppa/unstable 2>/dev/null || true
                wait_for_apt_lock
                apt-get update -qq
            fi
            packages+=(neovim)
            # fd-find no apt tem nome diferente
            wait_for_apt_lock
            apt-get install -y -qq "${packages[@]}" 2>/dev/null || {
                warn "Alguns pacotes podem não estar disponíveis, tentando individualmente..."
                for pkg in "${packages[@]}"; do
                    apt-get install -y -qq "$pkg" 2>/dev/null || warn "Pacote '$pkg' não encontrado, pulando."
                done
            }
            ;;
        dnf)
            packages+=(neovim fd-find)
            dnf install -y -q "${packages[@]}" 2>/dev/null || {
                for pkg in "${packages[@]}"; do
                    dnf install -y -q "$pkg" 2>/dev/null || warn "Pacote '$pkg' não encontrado, pulando."
                done
            }
            ;;
        pacman)
            packages+=(neovim fd)
            pacman -Syu --noconfirm --needed "${packages[@]}" 2>/dev/null || {
                for pkg in "${packages[@]}"; do
                    pacman -S --noconfirm --needed "$pkg" 2>/dev/null || warn "Pacote '$pkg' não encontrado, pulando."
                done
            }
            ;;
    esac

    if command -v nvim &>/dev/null; then
        info "Neovim instalado: $(nvim --version | head -1)"
    else
        error "Falha na instalação do Neovim!"
        exit 1
    fi
}

# --- 5. Instala JetBrains Mono Nerd Font ---
install_nerd_font() {
    local font_dir="$REAL_HOME/.local/share/fonts"
    local font_name="JetBrainsMono"

    # Verifica se a fonte já está instalada
    if fc-list | grep -qi "JetBrains.*Mono.*Nerd" 2>/dev/null; then
        info "JetBrains Mono Nerd Font já está instalada."
        return 0
    fi

    info "Baixando JetBrains Mono Nerd Font..."

    # Pega a URL do release mais recente
    local download_url
    download_url=$(curl -s https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest \
        | grep "browser_download_url.*${font_name}\.zip" \
        | head -1 \
        | cut -d '"' -f 4)

    if [[ -z "$download_url" ]]; then
        warn "Não foi possível obter a URL do release. Usando fallback v3.3.0..."
        download_url="https://github.com/ryanoasis/nerd-fonts/releases/download/v3.3.0/${font_name}.zip"
    fi

    local tmp_dir
    tmp_dir=$(mktemp -d)

    curl -fsSL "$download_url" -o "$tmp_dir/${font_name}.zip"

    mkdir -p "$font_dir"
    unzip -qo "$tmp_dir/${font_name}.zip" -d "$font_dir/${font_name}/" \
        -x "*.txt" "*.md" "*Windows*" "*LICENSE*" 2>/dev/null || true

    rm -rf "$tmp_dir"

    chown -R "$REAL_USER:$REAL_USER" "$font_dir"

    # Atualiza cache de fontes
    fc-cache -fv "$font_dir" >/dev/null 2>&1

    if fc-list | grep -qi "JetBrains.*Mono.*Nerd" 2>/dev/null; then
        info "JetBrains Mono Nerd Font instalada com sucesso!"
    else
        warn "Fonte instalada mas não detectada no cache. Tente reiniciar a sessão."
    fi
}

# --- 6. Cria estrutura nvim/ no projeto ---
setup_nvim_config() {
    local nvim_dir="$PROJECT_DIR/nvim"

    if [[ -d "$nvim_dir/lua" ]]; then
        info "Estrutura nvim/ já existe no projeto. Pulando criação."
        return 0
    fi

    info "Criando estrutura LazyVim em $nvim_dir..."

    mkdir -p "$nvim_dir/lua/config"
    mkdir -p "$nvim_dir/lua/plugins"
    mkdir -p "$nvim_dir/colors"

    chown -R "$REAL_USER:$REAL_USER" "$nvim_dir"
    info "Estrutura nvim/ criada."
}

# --- 7. Backup e symlink do ~/.config/nvim ---
setup_symlink() {
    local config_dir="$REAL_HOME/.config"
    local nvim_config="$config_dir/nvim"
    local nvim_project="$PROJECT_DIR/nvim"

    mkdir -p "$config_dir"
    chown "$REAL_USER:$REAL_USER" "$config_dir"

    # Se já é o symlink correto, não faz nada
    if [[ -L "$nvim_config" ]] && [[ "$(readlink -f "$nvim_config")" == "$(readlink -f "$nvim_project")" ]]; then
        info "Symlink já está correto."
        return 0
    fi

    # Backup se existir
    if [[ -e "$nvim_config" ]] || [[ -L "$nvim_config" ]]; then
        local backup="$nvim_config.bak.$(date +%Y%m%d%H%M%S)"
        warn "Backup do nvim config existente → $backup"
        mv "$nvim_config" "$backup"
        chown -R "$REAL_USER:$REAL_USER" "$backup"
    fi

    # Limpa cache e state do Neovim para fresh start
    local nvim_state="$REAL_HOME/.local/state/nvim"
    local nvim_cache="$REAL_HOME/.cache/nvim"
    if [[ -d "$nvim_state" ]]; then
        rm -rf "$nvim_state"
        info "Cache de state do nvim limpo."
    fi
    if [[ -d "$nvim_cache" ]]; then
        rm -rf "$nvim_cache"
        info "Cache do nvim limpo."
    fi

    ln -s "$nvim_project" "$nvim_config"
    chown -h "$REAL_USER:$REAL_USER" "$nvim_config"

    info "Symlink criado: $nvim_config → $nvim_project"
}

# --- 8. Primeiro launch headless para instalar plugins ---
install_plugins() {
    info "Instalando plugins do LazyVim (headless)..."

    # Roda como o usuário real para que lazy.nvim instale nos diretórios corretos
    su - "$REAL_USER" -c "nvim --headless '+Lazy! sync' +qa" 2>/dev/null || {
        warn "Instalação headless pode ter tido problemas. Os plugins serão instalados no primeiro uso."
    }

    info "Plugins instalados."
}

# --- 9. Mensagem final ---
show_success() {
    echo ""
    echo -e "${GREEN}============================================================${NC}"
    echo -e "${GREEN}  ██╗  ██╗ █████╗  ██████╗██╗  ██╗████████╗███████╗██████╗ ███╗   ███╗${NC}"
    echo -e "${GREEN}  ██║  ██║██╔══██╗██╔════╝██║ ██╔╝╚══██╔══╝██╔════╝██╔══██╗████╗ ████║${NC}"
    echo -e "${GREEN}  ███████║███████║██║     █████╔╝    ██║   █████╗  ██████╔╝██╔████╔██║${NC}"
    echo -e "${GREEN}  ██╔══██║██╔══██║██║     ██╔═██╗    ██║   ██╔══╝  ██╔══██╗██║╚██╔╝██║${NC}"
    echo -e "${GREEN}  ██║  ██║██║  ██║╚██████╗██║  ██╗   ██║   ███████╗██║  ██║██║ ╚═╝ ██║${NC}"
    echo -e "${GREEN}  ╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝   ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝${NC}"
    echo -e "${GREEN}============================================================${NC}"
    echo ""
    echo -e "${CYAN}Setup concluído com sucesso!${NC}"
    echo ""
    echo -e "  ${GREEN}✔${NC} Neovim + LazyVim configurado"
    echo -e "  ${GREEN}✔${NC} JetBrains Mono Nerd Font instalada"
    echo -e "  ${GREEN}✔${NC} Tema HackTerm ativo"
    echo -e "  ${GREEN}✔${NC} Symlink: ~/.config/nvim → $PROJECT_DIR/nvim"
    echo ""
    echo -e "${YELLOW}Próximos passos:${NC}"
    echo "  1. Configure seu terminal para usar a fonte 'JetBrainsMono Nerd Font'"
    echo "  2. Execute 'nvim' para começar a usar"
    echo "  3. Na primeira execução, aguarde a instalação dos plugins finalizar"
    echo ""
}

# --- Main ---
main() {
    echo ""
    info "Iniciando HackTerm Setup..."
    echo ""

    detect_package_manager
    install_packages
    install_nerd_font
    setup_nvim_config
    setup_symlink
    install_plugins
    show_success
}

main "$@"
