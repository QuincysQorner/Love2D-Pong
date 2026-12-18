local WaitCTRLS = require("WaitCTRLS")
local WindowShake = require("WindowShake")

function love.load()
    -- Config
    BallStartUpVel = -200
    Fontsize = 64

    -- Loading n stuff
    Font = love.graphics.newFont("assets/ByteBounce.ttf",Fontsize)
    love.graphics.setFont(Font)
    ExplosionSound = love.audio.newSource("assets/Explosion.mp3", "static")
    -- funny resizing: love.window.setMode(800, 600, {resizable=true})


    -- Paddle conf
    PaddleSpeed = 300
    DefaultWidth = 10
    DefaultHeight = 80

    -- Window dimensions
    WindowDimensions = {}
    WindowDimensions.width, WindowDimensions.height = love.graphics.getDimensions()
    WindowDimensions.x, WindowDimensions.y = love.window.getPosition()

    Player = {}
    -- Player props
    Player.width = DefaultWidth
    Player.height = DefaultHeight
    Player.x = 0
    Player.y = (WindowDimensions.height/2) - (Player.height/2)
    Player.hitsound = love.audio.newSource("assets/P1HitSound.mp3", "static")
    Player.score = 0

    Bot = {}
    -- Bot props
    Bot.width = DefaultWidth
    Bot.height = DefaultHeight
    Bot.y = (WindowDimensions.height/2) - (Bot.height/2)
    Bot.x = WindowDimensions.width - Bot.width
    Bot.hitsound = love.audio.newSource("assets/P2HitSound.mp3", "static")
    Bot.score = 0
    
    Ball = {}
    -- Ball props
    Ball.x = WindowDimensions.width/2
    Ball.y = WindowDimensions.height/2
    Ball.radius = 10
    Ball.VelocityX = -200
    Ball.VelocityY = 0
end

-- Probably should put this in a module... ehh too late im lazy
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

function ResetBoard()
    -- Ball
    Ball.x = WindowDimensions.width/2
    Ball.y = WindowDimensions.height/2
    Ball.VelocityX = BallStartUpVel
    Ball.VelocityY = 0
    -- Paddles
    Bot.y = (WindowDimensions.height/2) - (Bot.height/2)
    Player.y = (WindowDimensions.height/2) - (Player.height/2)
end

function love.update(dt)
    -- Window properties
    WindowDimensions.width, WindowDimensions.height = love.graphics.getDimensions()

    -- Hand values to modules
    WaitCTRLS.HandDT(dt)

    -- Keyboard input
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        Player.y = Player.y - PaddleSpeed * dt
    elseif love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        Player.y = Player.y + PaddleSpeed * dt
    end
    Bot.x = WindowDimensions.width - Bot.width

    -- Bot AI
    if Ball.VelocityX >= 0 and Ball.x >= WindowDimensions.width/2 then
        if math.floor(Ball.y) > Bot.y + Bot.height/2 then
            Bot.y = Bot.y + PaddleSpeed * dt
        elseif math.floor(Ball.y) < Bot.y + Bot.height/2 then
            Bot.y = Bot.y - PaddleSpeed * dt
        end
    end

    -- Ball movement logic
    Ball.x = Ball.x + Ball.VelocityX * dt
    Ball.y = Ball.y + Ball.VelocityY * dt

    -- Ball config
    local ballSpread = 90
    local ballSpeedIncrease = 10
    
    -- Ball collisions 
    if CheckCollision(Ball, Bot) == true then
        Ball.VelocityX = (Ball.VelocityX * -1) + ballSpeedIncrease
        Ball.x = Ball.x - 1 
        Ball.VelocityY = Ball.VelocityY + love.math.random(ballSpread*-1, ballSpread)
        love.audio.play(Bot.hitsound)
    end
    if CheckCollision(Ball, Player) == true then
        Ball.VelocityX = (Ball.VelocityX * -1) + ballSpeedIncrease
        Ball.x = Ball.x + 1
        Ball.VelocityY = Ball.VelocityY + love.math.random(ballSpread*-1, ballSpread)
        love.audio.play(Player.hitsound)
    end
    if CheckCollision(Ball,{x = 0,y = 0,width = WindowDimensions.width,height = 5,}) or CheckCollision(Ball, {x = 0, y = WindowDimensions.height, width = WindowDimensions.width, height = 5}) then
        Ball.VelocityY = Ball.VelocityY * -1.05
    end

    -- Points    
    if Ball.x < 0 then
        WaitCTRLS.WaitForSeconds(0.2, ResetBoard(), "after")
        WindowShake.Shake(5, 3, 0.2)
        love.audio.play(ExplosionSound)
        Bot.score = Bot.score + 1
    elseif Ball.x > WindowDimensions.width then
        WaitCTRLS.WaitForSeconds(1, ResetBoard(), "after")
        WindowShake.Shake(5, 3, 0.2)
        love.audio.play(ExplosionSound)
        Player.score = Player.score + 1
    end

    -- Paddle collisions with ceiling & floor
    if Player.y < 0 then
        Player.y = 0
    elseif Player.y > WindowDimensions.height - Player.height then
        Player.y = WindowDimensions.height - Player.height
    end
    if Bot.y < 0 then
        Bot.y = 0
    elseif Bot.y > WindowDimensions.height - Bot.height then
        Bot.y = WindowDimensions.height - Bot.height
    end
end

function love.draw()
    -- Decor
    love.graphics.rectangle("fill", WindowDimensions.width/2, 0, 3, WindowDimensions.height)

    -- Paddles n ball
    love.graphics.rectangle("fill", Player.x, Player.y, Player.width, Player.height)
    love.graphics.rectangle("fill", Bot.x, Bot.y, Bot.width, Bot.height)
    love.graphics.circle("fill", Ball.x, Ball.y, Ball.radius)

    -- Scores
    love.graphics.print(Player.score, (WindowDimensions.width/2)-75 - Fontsize/2, 80)
    love.graphics.print(Bot.score, (WindowDimensions.width/2)+75, 80)
end