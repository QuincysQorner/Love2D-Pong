function love.load()
    PaddleSpeed = 4

    DefaultWidth = 10
    DefaultHeight = 60

    Player = {}
    -- Player props
    Player.x = 0
    Player.y = 300
    Player.width = DefaultWidth
    Player.height = DefaultHeight

    Bot = {}
    -- Bot props
    Bot.width = DefaultWidth
    Bot.height = DefaultHeight
    Bot.y = 300
    Bot.x = 800 - Bot.width

    Ball = {}
    Ball.x = 400
    Ball.y = 200
    Ball.radius = 10
    Ball.VelocityX = 10
    Ball.VelocityY = 0
end

function CheckCollision(Obj1, Obj2)
    local x1, x2, y1, y2 = Obj1.x, Obj2.x, Obj1.y, Obj2.y
    local w1, w2, h1, h2 = nil, nil, nil, nil
    if Obj1.radius then
        w1, h1 = Obj1.radius, Obj1.radius
    else
        w1, h1 = Obj1.width, Obj1.height
    end
    if Obj2.radius then
        w2, h2 = Obj2.radius, Obj2.radius
    else
        w2, h2 = Obj2.width, Obj2.height
    end
    
    return x1<x2+w2 and
    x2 < x1 + w1 and
    y1 < y2 + h2 and
    y2<y1 + h1
end

function math.roundToNearest(num, roundTo)
    return (num / roundTo + 0.5) * roundTo
end

function love.update(dt)
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        Player.y = Player.y - PaddleSpeed
    elseif love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        Player.y = Player.y + PaddleSpeed
    end
    Bot.x = 800 - Bot.width
    -- bot crappy ai
    if Ball.VelocityX >= 0 then
        if math.roundToNearest(Ball.y, PaddleSpeed) > Bot.y + Bot.height/2 then
            Bot.y = Bot.y + PaddleSpeed
        elseif math.roundToNearest(Ball.y, PaddleSpeed) < Bot.y + Bot.height/2 then
            Bot.y = Bot.y - PaddleSpeed
        end
    end 
end

function love.draw()
    love.graphics.rectangle("fill", Player.x, Player.y, Player.width, Player.height)
    love.graphics.rectangle("fill", Bot.x, Bot.y, Bot.width, Bot.height)
    love.graphics.circle("fill", Ball.x, Ball.y, Ball.radius)
end