WaitCTRLS = {}
local deltatime = 0
local timerActive = false
local timeLeft = 0
local selectedAction = nil
local selectedMode = "after"
function reset()
    timerActive = false
    timeLeft = 0
    selectedAction = nil
end

function initializeTimer(secondWait, action, mode)
    if mode == nil then
        selectedMode = "after"
    else
        selectedMode = mode
    end
    timerActive = true
    timeLeft = secondWait
    selectedAction = action
end

function WaitCTRLS.HandDT(dt)
    deltatime = dt
    if timerActive == true then
        timeLeft = timeLeft - deltatime
        if selectedMode == "during" and selectedAction then
            selectedAction()
        end
        if timeLeft <= 0 and selectedAction and string.lower(selectedMode) == "after" then
            selectedAction()
            reset()
        end
    end
end

function WaitCTRLS.WaitForSeconds(secondWait, action, mode)
    initializeTimer(secondWait, action, mode)
end

return WaitCTRLS