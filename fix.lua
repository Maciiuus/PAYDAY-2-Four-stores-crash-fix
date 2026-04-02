Hooks:PreHook(CrimeNetContractGui, "init", "FixAprilFoolsContractVisuals", function(self, ws, fullscreen_ws, node)
    if node and node:parameters() and node:parameters().menu_component_data then
        local data = node:parameters().menu_component_data
        
        if type(data.min_mission_xp) == "number" then
            local val = data.min_mission_xp
            data.min_mission_xp = {val, val, val, val, val, val, val, val}
        end
        if type(data.max_mission_xp) == "number" then
            local val = data.max_mission_xp
            data.max_mission_xp = {val, val, val, val, val, val, val, val}
        end
        
                if data.contract_visuals then
            if type(data.contract_visuals.min_mission_xp) == "number" then
                local val = data.contract_visuals.min_mission_xp
                data.contract_visuals.min_mission_xp = {val, val, val, val, val, val, val, val}
            end
            if type(data.contract_visuals.max_mission_xp) == "number" then
                local val = data.contract_visuals.max_mission_xp
                data.contract_visuals.max_mission_xp = {val, val, val, val, val, val, val, val}
            end
        end
    end
end)