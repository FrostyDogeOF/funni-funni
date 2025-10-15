local function read_config()
  
end

local dir = love.filesystem.getSourceBaseDirectory()

local accessible
if love.filesystem.isFused() then
    -- Why is there so much TwT
    Songs =  love.filesystem.mount(dir, "Songs")
    Images =  love.filesystem.mount(dir, "Images")
    Menus =  love.filesystem.mount(dir, "Images/Menus")
    Shop =  love.filesystem.mount(dir, "Images/Shop")
    Characters =  love.filesystem.mount(dir, "Images/Characters")
    Fonts =  love.filesystem.mount(dir, "Images/Fonts")
    Splash =  love.filesystem.mount(dir, "Images/Splash")
    Hud =  love.filesystem.mount(dir, "Images/Hud")
    UI =  love.filesystem.mount(dir, "Images/UI")
    Tiles =  love.filesystem.mount(dir, "Images/Tiles")
else
    --Sooo Much -w-
    Songs = true
    Images = true
    Menus = true
    Shop = true
    Characters = true
    Fonts = true
    Splash = true
    Hud = true
    UI = true
    Tiles = true
end
--finally done with this :3
if Images then read_config() end
if Songs then read_config() end
if Menus then read_config() end
if Shop then read_config() end
if Fonts then read_config() end
if Splash then read_config() end
if Hud then read_config() end
if UI then read_config() end
if Tiles then read_config() end