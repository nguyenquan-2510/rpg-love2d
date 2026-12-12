-- Require animation to handle animating direction
local anim = require "source.player.animation"

local move = {}

local key_down = love.keyboard.isDown

function move:init(x, y)
    -- Basic stats
    self.acceleration = 1000
    self.x_velocity = 0
    self.y_velocity = 0
    self.max_speed = 200
    self.friction = 300

    self.x = x or 100
    self.y = y or 100

    -- For jump action
    self.z = 0
    self.z_velocity = 0
    self.gravity = 1000
    self.jump_amount = 200
    self.can_jump = true
end

function move:update(dt)
    if key_down("right", "d") then
        self.x_velocity = math.min(self.x_velocity + self.acceleration * dt, self.max_speed)
        anim.direction = "right"
    elseif key_down("left", "a") then
        self.x_velocity = math.max(self.x_velocity - self.acceleration * dt, -self.max_speed)
        anim.direction = "left"
    else
        if self.x_velocity > 0 then
            self.x_velocity = math.max(self.x_velocity - self.friction*dt, 0)
        elseif self.x_velocity < 0 then
            self.x_velocity = math.min(self.x_velocity + self.friction*dt, 0)
        end
    end
    
    if key_down("up", "w") then
        self.y_velocity = math.max(self.y_velocity - self.acceleration * dt, -self.max_speed)
        anim.direction = "up"
    elseif key_down("down", "s") then
        self.y_velocity = math.min(self.y_velocity + self.acceleration * dt, self.max_speed)
        anim.direction = "down"
    else
        if self.y_velocity > 0 then
            self.y_velocity = math.max(self.y_velocity - self.friction*dt, 0)
        elseif self.y_velocity < 0 then
            self.y_velocity = math.min(self.y_velocity + self.friction*dt, 0)
        end
    end

    if self.x_velocity ~= 0 or self.y_velocity ~= 0 then
        anim.state = "run"
    else
        anim.state = "idle"
    end

    move:z_update(dt)
end

function move:z_update(dt)
    self.z_velocity = self.z_velocity - self.gravity * dt
    self.z = self.z + self.z_velocity * dt
    if self.z <= 0 then
        self.z = 0
        self.z_velocity = 0
        self.can_jump = true
    end
end

function move:jump()
    if self.can_jump then
        self.z_velocity = self.jump_amount
        self.can_jump = false
    end
end

return move