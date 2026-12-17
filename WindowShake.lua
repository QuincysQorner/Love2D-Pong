local WaitCTRLS = require("WaitCTRLS")

WindowShake = {}

function WindowShake.Shake(Xpower, Ypower, length)
    local oldPoses = {}
    oldPoses.x, oldPoses.y = love.window.getPosition()
    WaitCTRLS.WaitForSeconds(length, function ()
        love.window.setPosition(oldPoses.x + love.math.random(Xpower * -1, Xpower), oldPoses.y + love.math.random(Ypower * -1, Ypower))
    end, "during", function()
        love.window.setPosition(oldPoses.x, oldPoses.y)
    end)
end

return WindowShake

