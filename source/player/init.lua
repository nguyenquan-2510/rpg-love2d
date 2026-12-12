local Player = {}
Player.animation = require "source.player.animation"
Player.movement = require "source.player.movement"
Player.physics = require "source.player.physics"

-- Local reference
local anim = Player.animation
local move = Player.movement
local physics = Player.physics

Player.x = 100
Player.y = 100

-- Load all the stuff related to the player (movement script, animation, physics, etc)
function Player:load(world)
    anim:init()
    move:init(Player.x, Player.y)
    physics:init(world)
end

function Player:update(dt)
    Player.x = move.x
    Player.y = move.y
    anim:update(dt)
    move:update(dt)
    physics:update(dt)
end

function Player:draw()
    anim:draw(Player.x, Player.y)
    physics:debug_mode(true)
end


-- =))
function Player:test()
    print("Everything is not very ok :)")
end

return Player