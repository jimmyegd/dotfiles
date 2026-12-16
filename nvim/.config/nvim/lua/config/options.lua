-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.diagnostic.enable(true)
vim.cmd(
  'abb ajx $.ajax({<CR> type:"POST", <CR> url:"",<CR>data: { <CR> \'\':   , <CR>},<CR> success: function(response){<CR><CR><Down>,error: fuction(e<Right>{<CR> console.log(JSON.stringify(e<Right><Right>;<Down><Down>;'
)
vim.cmd("abb phpc <?php<CR><CR>?><Up>")
vim.cmd("abb phpi ?><CR><CR><?php<Up>")
vim.cmd("nmap oo o<Esc>")
vim.cmd("nnoremap ss i<space><esc>")
vim.cmd("nnoremap <A-2> :bn<CR>")
vim.cmd("nnoremap <A-1> :bp<CR>")
vim.cmd("nnoremap <A-w> :wq!<CR>")
vim.cmd("nnoremap <A-q> :q!<CR>")
vim.cmd("nnoremap <A-s> :w!<CR>")
vim.cmd("nnoremap <A-f> :set foldmethod=expr<CR>:set foldexpr=nvim_treesitter#foldexpr()<CR>")
vim.keymap.set("n", "<C-z>", function()
  require("dial.map").manipulate("increment", "normal")
end)

vim.g.omni_sql_no_default_maps = 1

vim.opt.clipboard = ""

vim.g.clipboard = {
  name = "netcat-tunnel",
  copy = {
    ["+"] = "nc -N localhost 9999",
    ["*"] = "nc -N localhost 9999",
  },
  paste = {
    ["+"] = 'echo ""', -- El pegado se maneja nativo en Alacritty
    ["*"] = 'echo ""',
  },
  cache_enabled = 0,
}
