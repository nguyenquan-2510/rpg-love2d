love.graphics.setDefaultFilter("nearest", "nearest")

local STI = require "sti"
local Player = require "source.player"

function love.load()
    love.window.setMode(1280, 720, {fullscreen=false, resizable=false})
    love.window.setTitle("RPG v1")

    MAP = STI("map/lua/1.lua", {"box2d"})
    WORLD = love.physics.newWorld(0, 0, true)

    MAP:box2d_init(WORLD)
    Player:load(WORLD)
end

function love.update(dt)
    Player:update(dt)
end

function love.draw()
    -- Scale to 
    love.graphics.push()
    love.graphics.scale(2.5, 2.5)
    MAP:draw(0, 0, 2.5, 2.5)
    Player:draw()
    love.graphics.pop()
end
