WaitCTRLS = {}
local deltatime = 0
local timerActive = false
local timeLeft = 0
local selectedAction = nil
local selectedMode = "after"
local waits = {}
function reset(pos)
    table.remove(waits, pos)
end

function initializeTimer(secondWait, action, mode)
    props = {}
    if mode == nil then
        props.selectedMode = "after"
    else
        props.selectedMode = mode
    end
    props.timerActive = true
    props.timeLeft = secondWait
    props.selectedAction = action
    table.insert(waits, props)
end

function WaitCTRLS.HandDT(dt)
    deltatime = dt
    for i, v in ipairs(waits) do
        if v.timerActive == true then
            v.timeLeft = v.timeLeft - deltatime
            if selectedMode == "during" and v.selectedAction then
                v.selectedAction()
            end
            if v.timeLeft <= 0 and v.selectedAction then
                v.selectedAction()
                reset(i)
            end
        end
    end
end

function WaitCTRLS.WaitForSeconds(secondWait, action, mode)
    initializeTimer(secondWait, action, mode)
end

return WaitCTRLS
