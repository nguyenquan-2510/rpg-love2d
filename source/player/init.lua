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

    -- Jump through objects (eventhough it can jump through all stuff cuz it's a sensor at that time)
    physics.fixture:setSensor(move.z > 0)
end

function Player:draw(debug)
    self:draw_shadow()
    anim:draw(move.x, move.y - move.z)
    physics:debug_mode(debug)
end

function Player:sync()
    physics:sync()
end

function Player:jump(key)
    if key == "space" then
        move:jump()
    end
end

function Player:draw_shadow()
    love.graphics.setColor(0, 0, 0, 0.3)
    love.graphics.ellipse("fill", move.x, move.y + 6, 5, 2)
    love.graphics.setColor(1, 1, 1, 1)
end

-- =))
function Player:test()
    print("Everything is not very ok :)")
end

function Player:begin_contact(a, b, contact)
end

function Player:end_contact(a, b, contact)
end

function Player:pre_solve(a, b, contact)
end

return Player