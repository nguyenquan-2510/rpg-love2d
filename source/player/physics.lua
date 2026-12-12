local physics = {}
local move = require "source.player.movement"

---@param world love.World
function physics:init(world)
    physics.body = love.physics.newBody(world, move.x, move.y, "dynamic")
    physics.body:setFixedRotation(true)
    physics.width = 16
    physics.height = 8
    physics.shape = love.physics.newRectangleShape(0, 4, physics.width, physics.height)
    physics.fixture = love.physics.newFixture(physics.body, physics.shape)
end

function physics:update(dt)
    physics.body:setLinearVelocity(move.x_velocity, move.y_velocity)
end

function physics:sync()
    move.x, move.y = physics.body:getPosition()
    move.x_velocity, move.y_velocity = physics.body:getLinearVelocity()
end

function physics:debug_mode(debug)
    if debug then
        love.graphics.setColor(1, 0, 0, 1)
        local x = move.x - physics.width / 2
        local y = move.y
        love.graphics.rectangle("line", x, y, physics.width, physics.height)
        love.graphics.setColor(1, 1, 1, 1)
    end
end

return physics