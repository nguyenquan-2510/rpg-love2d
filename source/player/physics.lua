local physics = {}
local move = require "source.player.movement"

---@param world love.World
function physics:init(world)
    physics.body = love.physics.newBody(world, move.x, move.y, "dynamic")
    physics.body:setFixedRotation(true)
    physics.width = 16
    physics.height = 8
    physics.shape = love.physics.newPolygonShape( -3, 0,   3, 0,   6, 3,   6, 5,
     3, 8,  -3, 8,  -6, 5,  -6, 3)
    physics.fixture = love.physics.newFixture(physics.body, physics.shape)
    physics.fixture:setFriction(0)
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
        love.graphics.polygon("line", physics.body:getWorldPoints(physics.shape:getPoints()))
        love.graphics.setColor(1, 1, 1, 1)
    end
end

return physics