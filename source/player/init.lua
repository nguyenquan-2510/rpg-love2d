local Player = {}
Player.animation = require "source.player.animation"
Player.movement = require "source.player.movement"

-- Local reference
local anim = Player.animation
local move = Player.movement

Player.x = 100
Player.y = 100

function Player:load()
    anim:init(Player.x, Player.y)
    move:init(Player.x, Player.y)
end

function Player:update(dt)
    anim:update(dt)
    move:update(dt)
    Player.x = move.x
    Player.y = move.y
end

function Player:draw()
    anim:draw(Player.x, Player.y)

end


-- =))
function Player:test()
    print("Everything is not very ok :)")
end

return Player