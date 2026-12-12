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
function love.update(dt)
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        Player.y = Player.y - PaddleSpeed
    elseif love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        Player.y = Player.y + PaddleSpeed
    end
    Bot.x = 800 - Bot.width
    -- bot crappy ai
    if Ball.VelocityX >= 0 then
        if Ball.y > Bot.y + Bot.height/2 then
            Bot.y = Bot.y + PaddleSpeed
        elseif Ball.y < Bot.y + Bot.height/2 then
            Bot.y = Bot.y - PaddleSpeed
        end
    end 
end

function love.draw()
    love.graphics.rectangle("fill", Player.x, Player.y, Player.width, Player.height)
    love.graphics.rectangle("fill", Bot.x, Bot.y, Bot.width, Bot.height)
    love.graphics.circle("fill", Ball.x, Ball.y, Ball.radius)
end