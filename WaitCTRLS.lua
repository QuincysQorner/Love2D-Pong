WaitCTRLS = {}
local deltatime = 0
local waits = {}
function reset(pos)
    table.remove(waits, pos)
end

function initializeTimer(secondWait, action, mode, endAction)
    props = {}
    if mode == nil then
        props.selectedMode = "after"
    else
        props.selectedMode = mode
    end
    props.timerActive = true
    props.timeLeft = secondWait
    props.selectedAction = action
    if endAction then
        props.endAction = endAction
    else
        props.endAction = action
    end
    table.insert(waits, props)
end

function WaitCTRLS.HandDT(dt)
    deltatime = dt
    for i, v in ipairs(waits) do
        if v.timerActive == true then
            v.timeLeft = v.timeLeft - deltatime

            if v.selectedMode == "during" and v.selectedAction then
                v.selectedAction()
            end
            if v.timeLeft <= 0 and v.endAction then
                v.endAction()
                reset(i)
            end
        end
    end
end

function WaitCTRLS.WaitForSeconds(secondWait, action, mode, endAction)
    initializeTimer(secondWait, action, mode, endAction)
end

return WaitCTRLS
