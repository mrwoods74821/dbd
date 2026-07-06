AddCSLuaFile("autorun/client/dbdnb_helpers.lua")

-- Add this file in garrysmod/lua/autorun/load_my_folder.lua
local folderName = "autorun/dbdnextbotsautorun" -- The subfolder inside /lua/ to load
local path = folderName .. "/"

-- Find all files in the folder
local files, dirs = file.Find(path .. "*.lua", "LUA")

for _, filename in ipairs(files) do
    local fullPath = path .. filename

    -- Shared: Send to client and include on server
    if SERVER then
        AddCSLuaFile(fullPath)
        include(fullPath)
        print(">> [Loaded Server/Shared] " .. fullPath)
    end
    
    -- Client: Include on client
    if CLIENT then
        include(fullPath)
        print(">> [Loaded Client] " .. fullPath)
    end
end