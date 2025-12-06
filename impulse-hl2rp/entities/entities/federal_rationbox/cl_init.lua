include("shared.lua")

function ENT:Draw()
    self:DrawModel()
    local pos = self:GetPos() + Vector(0, 0, 10)
    local ang = self:GetAngles() + Angle(90, 0, -90)  -- Use the entity's angles

    -- Adjust the angle to face the front of the entity
    ang:RotateAroundAxis(ang:Up(), 90)  -- Rotate to face the front

    cam.Start3D2D(pos, ang, 0.09)
        if self:GetItemCount() == 1 then
            draw.SimpleText("Items: 1/5", "Impulse-3D2D-1", 0, 0, Color(222, 246, 220), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        elseif self:GetItemCount() == 2 then
            draw.SimpleText("Items: 2/5", "Impulse-3D2D-1", 0, 0, Color(195, 243, 192), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)      
        elseif self:GetItemCount() == 3 then
            draw.SimpleText("Items: 3/5", "Impulse-3D2D-1", 0, 0, Color(145, 244, 138), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)  
        elseif self:GetItemCount() == 4 then
            draw.SimpleText("Items: 4/5", "Impulse-3D2D-1", 0, 0, Color(86, 212, 77), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)    
        elseif self:GetItemCount() == 0 then
            draw.SimpleText("Items: 0/5", "Impulse-3D2D-1", 0, 0, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)            
        else
            draw.SimpleText("Items: 5/5", "Impulse-3D2D-1", 0, 0, Color(30, 192, 19), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("Ready!", "Impulse-3D2D-2", 0, 40, Color(30, 192, 19), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)        
        end
    cam.End3D2D()
end