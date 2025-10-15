local state = {}
state.id = "Office"

state.door = {
    sprite = {
        tag = "door",
        path = 'resources/images/office/door_open.png',
    },
    open = true,
    timer = 0,
    sounds = {
        a = love.audio.newSource('resources/sounds/door_alarm_loop.ogg', 'stream'),
        c = love.audio.newSource('resources/sounds/door_recharge.ogg', 'stream'),
        open = love.audio.newSource('resources/sounds/door_open.ogg', 'stream'),
        close = love.audio.newSource('resources/sounds/door_close.ogg', 'stream')
    },
    frames = {
        open = "door_open",
        closed = "door"
    }
}

local door = state.door

state.energy = 100
state.hours = 0
state.usage = 0
state.realusage = 0

function state:load()
    sprm:makeLuaSprite("battery",'resources/images/office/battery placeholder.png',0,0)
    sprm:setObjectSize("battery", 0.63, 0.6)
    sprm:makeLuaSprite("bg",'resources/images/office/office',0,0)
    sprm:setObjectSize("bg", 0.63, 0.6)
    sprm:setObjectOrder("bg", -1)
    sprm:makeLuaSprite("outside",'resources/images/office/outside',0,0)
    sprm:setObjectSize("outside", 0.63, 0.6)
    sprm:setObjectOrder("outside", -2)

    local doorSprite = door.sprite
    local doorFrames = door.frames

    sprm:makeLuaSprite(doorSprite.tag,doorSprite.path,0.63, 0.6)
    sprm:setObjectSize(doorSprite.tag, 0.63, 0.6)
    sprm:loadFrame(doorSprite.tag, doorFrames.closed)
    sprm:loadFrame(doorSprite.tag, doorFrames.open)
end

function state:drainEnergy(drain, dt)
    local deDrain = drain * self.dt

    self.energy = self.energy - deDrain
    self.usage = self.usage + deDrain
    self.realusage = self.realusage + drain
end

function state:updateDoor()
    local doorTag = door.sprite.tag
    local doorSounds = door.sounds
    
    if door.open then
        sprm:playFrame(doorTag, "door_open")
        doorSounds.open:stop()
        doorSounds.open:play()
    else
        sprm:playFrame(doorTag, "door")
        doorSounds.close:stop()
        doorSounds.close:play()
    end
end

function state:updateDT(dt)
    self.dt = dt
end

function state:update(dt)
    self:updateDT(dt)
    self.usage = 0
    self.realusage = 0
    self:drainEnergy(0.02 * (1 + (self.door.timer / 50)))

    self.hours = self.hours + 0.01 * dt

    local doorSounds = door.sounds

    if not door.open then
        self:drainEnergy(0.01)
        door.timer = door.timer + 10 * dt
        if door.timer >= 70 then
            if not doorSounds.a:isPlaying() then
                doorSounds.a:play()
            end
        end

        if door.timer >= 165 then
            door.open = true
            door.timer = door.timer + 60
            self:updateDoor()
        end
    else
        if doorSounds.a:isPlaying() then
            doorSounds.a:stop()
        end

        if door.timer >= 165 then
            if not doorSounds.c:isPlaying() then
                doorSounds.c:play()
            end
            self:drainEnergy(0.5)
        else
            if doorSounds.c:isPlaying() then
                doorSounds.c:stop()
            end
        end

        if door.timer <= 0 then
            door.timer = 0
        else
            door.timer = door.timer - 16 * dt
        end
    end
end

local function getHourText(hour)
    if type(hour) ~= "number" then
        hour = tonumber(hour)
    end

    hour = math.floor(hour) + 1

    local hourTexts = {"12 PM","1 AM","2 AM", "3 AM", "4 AM", "5 AM", "6 AM"}
    if hour > #hourTexts then
        return hour .. " AM"
    end
    return hourTexts[hour] or "? AM"
end

function state:draw()
    love.graphics.print("Usage "..self.usage, 0, 80)
    love.graphics.print("Real Usage "..self.realusage, 0, 100)
    love.graphics.print("Door Timer "..door.timer, 0, 50)
    love.graphics.print("Energy left: "..math.floor(self.energy), 0, love.graphics:getHeight()-20)
    love.graphics.print(getHourText(self.hours), 0, love.graphics:getHeight()-40)
end

function state:keypressed(key)
    if key == "space" then
        if door.timer < 165 then
            door.open = not door.open
            self:updateDoor()
        end
    end
end
return state