local anim = {}

anim.interval = 0.1

anim.default_state = "idle"
---@type "idle" | "run" By default, the state is set to idle
anim.state = anim.default_state

anim.default_direction = "down"
---@type "down"|"up"|"left"|"right" The default direction is set to down
anim.direction = anim.default_direction

anim.raw_image = {}

anim.idle = {}
anim.idle.left = {}
anim.idle.right = {}
anim.idle.up = {}
anim.idle.down = {}

anim.run = {}
anim.run.left = {}
anim.run.right = {}
anim.run.up = {}
anim.run.down = {}

-- Initialize animation frames
function anim:init()
    -- Used for initializing animation
    local anim_direction = {"left", "right", "up", "down"}
    local img_dir = "assets/character/"

    -- Loading resources
    for i = 1, 4, 1 do
        local direction = anim_direction[i]
        local idle_raw = love.graphics.newImage(img_dir .. "idle_" .. direction .. ".png")
        local run_raw = love.graphics.newImage(img_dir .. "run_" .. direction .. ".png")
        anim.raw_image["idle_" .. direction] = idle_raw
        anim.raw_image["run_" .. direction] = run_raw
    end

    -- Generating frames
    anim.quad_size = 16
    local counter = 0
    local quad_x = counter * anim.quad_size
    local quad_y = 0

    for i, dir in ipairs(anim_direction) do
        counter = 0
        quad_x = 0

        for j = 1, 6, 1 do
            local idle_frame = love.graphics.newQuad(quad_x, quad_y, anim.quad_size, anim.quad_size, anim.raw_image["idle_" .. dir])
            local run_frame = love.graphics.newQuad(quad_x, quad_y, anim.quad_size, anim.quad_size, anim.raw_image["run_" .. dir])

            anim.idle[dir][j] = idle_frame
            anim.run[dir][j] = run_frame

            counter = counter + 1
            quad_x = counter * anim.quad_size
        end
    end

    anim.current_raw_image = anim.raw_image[anim.state .. "_" .. anim.direction]
    anim.current_frame_id = 1
    anim.current_frame = anim[anim.state][anim.direction][anim.current_frame_id]
end

-- Animating sprite
function anim:animate()
    self.current_frame_id = self.current_frame_id + 1

    if self.current_frame_id > 6 then
        self.current_frame_id = 1
    end
end


local time = 0
function anim:update(dt)
    time = time + dt
    if time > anim.interval then
        time = time - anim.interval
        self:animate()
    end
end

-- Draw the animated sprite centered on the player's position
---@param x number
---@param y number
function anim:draw(x, y)
    self.current_raw_image = self.raw_image[self.state .. "_" .. self.direction]
    self.current_frame = self[self.state][self.direction][self.current_frame_id]
    love.graphics.draw(self.current_raw_image, self.current_frame, x, y, 0, 1, 1, self.quad_size / 2, self.quad_size / 2)
end

return anim