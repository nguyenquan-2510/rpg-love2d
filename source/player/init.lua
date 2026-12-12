local Player = {}
Player.animation = require "source.player.animation"

local anim = Player.animation

function Player:load()
    anim:init()
end

function Player:update(dt)
    anim:update(dt)
end

function Player:draw()
    anim:draw()
end


-- =))
function Player:test()
    print("Everything is not very ok :)")
end

return Player