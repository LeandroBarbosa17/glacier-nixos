Status:children_add(function()
    -- Executa o df de forma limpa pegando apenas o espaço disponível
    local handle = io.popen("df -h / | awk 'NR==2 {print $4}'")
    local res = handle:read("*a"):gsub("%s+", "")
    handle:close()
    
    -- Retorna apenas o texto limpo, sem misturar com variáveis antigas
    return ui.Span(" Disponível: " .. res .. " "):fg("cyan")
end, 1000, Status.RIGHT)

