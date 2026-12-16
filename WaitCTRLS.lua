WaitCTRLS = {}
local deltatime = 0
local timerActive = false
local timeLeft = 0
local selectedAction = nil
function reset()
    timerActive = false
    timeLeft = 0
    selectedAction = nil
end

function initializeTimer(secondWait, action)
    timerActive = true
    timeLeft = secondWait
    selectedAction = action
end

function WaitCTRLS.HandDT(dt)
    deltatime = dt
    if timerActive == true then
        timeLeft = timeLeft - deltatime
        if timeLeft <= 0 and selectedAction then
            selectedAction()
            reset()
        end
    end
end

function WaitCTRLS.WaitForSeconds(secondWait, action)
    initializeTimer(secondWait, action)
end

return WaitCTRLS