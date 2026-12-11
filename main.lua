local STI = require "sti"

function love.load()
    love.window.setMode(1280, 720, {fullscreen=false, resizable=false})

    MAP = STI("map/lua/1.lua", {"box2d_init"})
end

function love.update(dt)
end

function love.draw()
    -- Scale to 
    love.graphics.push()
    love.graphics.scale(40, 40)
    MAP:draw()
    love.graphics.pop()
end
