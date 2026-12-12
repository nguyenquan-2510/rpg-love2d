love.window.setMode(1280, 720, {fullscreen=false, resizable=false})
love.window.setTitle("RPG v1")
love.graphics.setDefaultFilter("nearest", "nearest")

local STI = require "sti"
local Player = require "source.player"

local DEBUGMODE = false

function love.load()

    MAP = STI("map/lua/1.lua", {"box2d"})
    WORLD = love.physics.newWorld(0, 0, true)
    WORLD:setCallbacks(begin_contact, end_contact, pre_solve)

    MAP:box2d_init(WORLD)
    Player:load(WORLD)
end

function love.update(dt)
    Player:update(dt)
    WORLD:update(dt)
    Player:sync()
end

function love.draw()
    -- Scale to 
    love.graphics.push()
    love.graphics.scale(2.5, 2.5)
    MAP:draw(0, 0, 2.5, 2.5)

    -- Debug mode
    if DEBUGMODE then
        love.graphics.setColor(1, 0, 0, 1)
        MAP:box2d_draw()
        love.graphics.setColor(1, 1, 1, 1)
    end

    Player:draw(DEBUGMODE)
    love.graphics.pop()
end


function love.keypressed(key)
    if key == "z" then
        DEBUGMODE = not DEBUGMODE
    end
    Player:jump(key)
end

function begin_contact(a, b, contact)
    Player:begin_contact(a, b, contact)
end

function end_contact(a, b, contact)
    Player:end_contact(a, b, contact)
end

function pre_solve(a, b, contact)
    Player:pre_solve(a, b, contact)
end