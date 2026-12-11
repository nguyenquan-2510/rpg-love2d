function love.load()
    love.window.setMode(1280, 720, {fullscreen=false, resizable=false})
end

function love.update(dt)
end

function love.draw()
    love.graphics.rectangle("fill", 100, 100, 200, 100)
end
