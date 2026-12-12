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
end
function love.update(dt)
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        Player.y = Player.y - PaddleSpeed
    elseif love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        Player.y = Player.y + PaddleSpeed
    end
    Bot.x = 800 - Bot.width
end

function love.draw()
    love.graphics.rectangle("fill", Player.x, Player.y, Player.width, Player.height)
    love.graphics.rectangle("fill", Bot.x, Bot.y, Bot.width, Bot.height)
end