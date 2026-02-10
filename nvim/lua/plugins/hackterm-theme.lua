-- HackTerm Theme Plugin
-- Registra o colorscheme hackterm como um plugin local para que o LazyVim o reconheça
return {
  {
    dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":h:h:h:h"),
    name = "hackterm-theme",
    lazy = false,
    priority = 1000,
  },
}
