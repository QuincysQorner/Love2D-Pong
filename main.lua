require("conf")

function love.load()
    PaddleSpeed = 4

    DefaultWidth = 10
    DefaultHeight = 80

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
    Ball.VelocityX = 1
    Ball.VelocityY = 0

    WindowDimensions = {}
    WindowDimensions.width, WindowDimensions.height = love.graphics.getDimensions()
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

function love.update(dt)
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        Player.y = Player.y - PaddleSpeed
    elseif love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        Player.y = Player.y + PaddleSpeed
    end
    Bot.x = 800 - Bot.width
    -- bot crappy ai
    if Ball.VelocityX >= 0 and Ball.x >= 400 then
        if math.floor(Ball.y) > Bot.y + Bot.height/2 then
            Bot.y = Bot.y + PaddleSpeed
        elseif math.floor(Ball.y) < Bot.y + Bot.height/2 then
            Bot.y = Bot.y - PaddleSpeed
        end
    end
    -- ball movement
    -- No, stop thinking that
    Ball.x = Ball.x + Ball.VelocityX
    Ball.y = Ball.y + Ball.VelocityY

    -- Paddle collision detection
    local Ballspread = 0.5
    local BallSpeedIncrease = 1.2

    if CheckCollision(Ball, Bot) == true then
        Ball.VelocityX = (Ball.VelocityX * -1) * BallSpeedIncrease
        Ball.VelocityY = Ball.VelocityY + math.random(Ballspread * -1, Ballspread)
    end
    if CheckCollision(Ball, Player) == true then
        Ball.VelocityX = (Ball.VelocityX * -1) * BallSpeedIncrease
        Ball.VelocityY = Ball.VelocityY + math.random(Ballspread * -1, Ballspread)
    end
    -- Bounce of ceiling & floor
    if CheckCollision(Ball,{x = 0,y = 0,width = WindowDimensions.width,height = 2,}) or CheckCollision(Ball, {x = 0, y = WindowDimensions.height, width = WindowDimensions.width, height = 2}) then
        Ball.VelocityY = Ball.VelocityY * -1
    end
end

function love.draw()

    -- Decor
    love.graphics.rectangle("fill", WindowDimensions.width/2, 0, 3, WindowDimensions.height)

    -- Paddles n ball
    love.graphics.rectangle("fill", Player.x, Player.y, Player.width, Player.height)
    love.graphics.rectangle("fill", Bot.x, Bot.y, Bot.width, Bot.height)
    love.graphics.circle("fill", Ball.x, Ball.y, Ball.radius)
end