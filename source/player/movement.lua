-- Require animation to handle animating direction
local anim = require "source.player.animation"

local move = {}

local key_down = love.keyboard.isDown

function move:init(x, y)
    self.acceleration = 1000
    self.x_velocity = 0
    self.y_velocity = 0
    self.max_speed = 200
    self.friction = 500

    self.x = x or 100
    self.y = y or 100
end

function move:update(dt)
    if key_down("right", "d") then
        self.x_velocity = math.min(self.x_velocity + self.acceleration * dt, self.max_speed)
    elseif key_down("left", "a") then
        self.x_velocity = math.max(self.x_velocity - self.acceleration * dt, -self.max_speed)
    elseif key_down("up", "w") then
        self.y_velocity = math.max(self.y_velocity - self.acceleration * dt, -self.max_speed)
    elseif key_down("down", "s") then
        self.y_velocity = math.max(self.y_velocity + self.acceleration * dt, self.max_speed)
    end

    self.x = self.x + self.x_velocity * dt
    self.y = self.y + self.y_velocity * dt
end

return move