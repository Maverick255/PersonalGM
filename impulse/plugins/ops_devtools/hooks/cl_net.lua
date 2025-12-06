net.Receive("opsDevOpen",function()
    local lp = LocalPlayer()
    if not lp then return end
    if not lp:IsDeveloper() then return end
    if not lp:IsSuperAdmin() then return end
    impulse.DevTools = vgui.Create("impulseOpsDevTools") 
end)