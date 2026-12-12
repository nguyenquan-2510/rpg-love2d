local Player = {}

local idle_left = love.graphics.newImage("assets/character/idle_left.png")

local img_size = 16
local counter = 0

local quad_x = counter * img_size
local quad_y = 0

local quad = love.graphics.newQuad(quad_x, quad_y, img_size, img_size, idle_left)

local last_time = 0
local time = 0
local interval = 0.1

function Player:update(dt)
    time = love.timer.getTime()
    if time - last_time > interval then
        counter = counter + 1
        if counter > 5 then
            counter = 0
        end
        quad_x = counter * img_size
        quad = love.graphics.newQuad(quad_x, quad_y, img_size, img_size, idle_left)
        last_time = time
    end
end


function Player:draw()
    love.graphics.draw(idle_left, quad, 100, 100)
end



function Player:test()
    print("Everything is not very ok :)")
end

return Player