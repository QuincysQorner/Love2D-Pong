WaitCTRLS = {}
local deltatime = 0
local timerActive = false
local timeLeft = 0

function WaitCTRLS.HandDT(dt)
    deltatime = dt
end

function activateTimer(secondWait)
    timerActive = true
    timeLeft = secondWait
end

function WaitCTRLS.WaitForSeconds(secondWait)
    
end

return WaitCTRLS