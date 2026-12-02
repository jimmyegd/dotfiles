return {
  "David-Kunz/gen.nvim",
  opts = {
    model = "qwen-coder",
    host = "127.0.0.1",
    port = "8080",
    display_mode = "float",
    show_prompt = true,
    show_model = false,
    no_auto_close = true,
    
    command = function(options)
      -- 1. Creamos la estructura de la petición (Sin streaming)
      local payload = {
        messages = {{role = "user", content = options.prompt}},
        temperature = 0.2,
        stream = false
      }
      
      -- 2. Creamos un archivo temporal nativo y guardamos el JSON ahí
      local tmpfile = vim.fn.tempname()
      vim.fn.writefile({vim.fn.json_encode(payload)}, tmpfile)
      
      -- 3. Ejecutamos curl leyendo el archivo con -d @archivo
      return "curl --silent -X POST http://127.0.0.1:8080/v1/chat/completions -H 'Content-Type: application/json' -d @" .. tmpfile .. " | jq -r '.choices[0].message.content'"
    end,
  }
}
