local Player = {}
Player.animation = require "source.player.animation"
Player.movement = require "source.player.movement"
Player.physics = require "source.player.physics"

-- Local reference
local anim = Player.animation
local move = Player.movement
local physics = Player.physics

-- Load all the stuff related to the player (movement script, animation, physics, etc)
function Player:load(world)
    anim:init()
    move:init()
    physics:init(world)
end

function Player:update(dt)
    anim:update(dt)
    move:update(dt)
    physics:update(dt)
end

function Player:draw(debug)
    anim:draw(move.x, move.y - move.z)
    physics:debug_mode(debug)
end

function Player:sync()
    physics:sync()
end

-- =))
function Player:test()
    print("Everything is not very ok :)")
end

function Player:jump(key)
    if key == "space" then
        move:jump()
    end
end

return Player