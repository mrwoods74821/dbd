DrGBase = DrGBase or {}
DrGBase.Icon = "drgbase/icon16.png"

-- Print --

function DrGBase.Print(msg, options)
	options = options or {}
	if SERVER and options.chat then
		net.Start("DrGBaseChatPrint")
		net.WriteString(msg)
		net.WriteBool(options.title ~= nil)
		if options.title ~= nil then
			net.WriteColor(options.title)
		end
		net.WriteBool(options.color ~= nil)
		if options.color ~= nil then
			net.WriteColor(options.color)
		end
		if IsValid(options.player) then
			net.Send(options.player)
		else net.Broadcast() end
	else
		local title = DrGBase.CLR_GREEN
		if options.title then title = options.title
		elseif SERVER or options._server then
			title = DrGBase.CLR_CYAN
		elseif CLIENT then title = DrGBase.CLR_ORANGE end
		local color = options.color or DrGBase.CLR_WHITE
		if options.chat and CLIENT then
			chat.AddText(title, "[DrGBase] ", color, msg)
		else MsgC(title, "[DrGBase] ", color, msg, "\n") end
	end
end
function DrGBase.Info(msg, options)
	options = options or {}
	options.title = DrGBase.CLR_GREEN
	return DrGBase.Print(msg, options)
end
function DrGBase.Error(msg, options)
	options = options or {}
	options.color = DrGBase.CLR_RED
	return DrGBase.Print(msg, options)
end
function DrGBase.ErrorInfo(msg, options)
	options = options or {}
	options.title = DrGBase.CLR_GREEN
	options.color = DrGBase.CLR_RED
	return DrGBase.Print(msg, options)
end
if CLIENT then
	net.Receive("DrGBaseChatPrint", function()
		local msg = net.ReadString()
		local options = {_server = true, chat = true}
		if net.ReadBool() then
			options.title = net.ReadColor()
		end
		if net.ReadBool() then
			options.color = net.ReadColor()
		end
		DrGBase.Print(msg, options)
	end)
end

-- Manage files --

local function ResolveEmbeddedPath(fileName)
	local prefix = "framework/drgbase/"
	if string.StartWith(fileName, prefix) then
		return string.sub(fileName, #prefix + 1)
	end
	return fileName
end

local function IncludeFile(fileName)
	DrGBase.Print("Include file '"..fileName.."'.")
	return include(ResolveEmbeddedPath(fileName))
end
function DrGBase.IncludeFile(fileName)
	local explode = string.Explode("[/\\]", fileName, true)
	local last = explode[#explode]
	if string.StartWith(last, "sv_") then
		if SERVER then return IncludeFile(fileName) end
	elseif string.StartWith(last, "cl_") then
		if CLIENT then return IncludeFile(fileName) end
	else
		AddCSLuaFile(ResolveEmbeddedPath(fileName))
		return IncludeFile(fileName)
	end
end
function DrGBase.IncludeFiles(fileNames)
	local tbl = {}
	for i, fileName in ipairs(fileNames) do
		tbl[fileName] = DrGBase.IncludeFile(fileName)
	end
	return tbl
end
function DrGBase.IncludeFolder(folder)
	DrGBase.Print("Include folder '"..folder.."'.")
	local tbl = {}
	for i, fileName in ipairs(file.Find(folder.."/*.lua", "LUA")) do
		tbl[folder.."/"..fileName] = DrGBase.IncludeFile(folder.."/"..fileName)
	end
	return tbl
end
function DrGBase.RecursiveInclude(folder)
	local tbl = DrGBase.IncludeFolder(folder)
	local files, folders = file.Find(folder.."/*", "LUA")
	for i, folderName in ipairs(folders) do
		table.Merge(tbl, DrGBase.RecursiveInclude(folder.."/"..folderName))
	end
	return tbl
end

-- Embedded gamemode bootstrap.
local function IncludeRelativeFolder(folder, files)
    for _, fileName in ipairs(files) do
        local path = folder == "" and fileName or folder .. "/" .. fileName
        DrGBase.IncludeFile(path)
    end
end

-- Paths are relative to this bootstrap file. Prefixing them with
-- framework/drgbase makes Garry's Mod resolve the directory twice.
IncludeRelativeFolder("", {
    "colors.lua",
    "dpanels.lua",
    "entity_helpers.lua",
    "enumerations.lua",
    "misc.lua",
    "nextbots.lua",
    "nodegraph.lua",
    "particles.lua",
    "possession.lua",
    "resources.lua",
    "spawners.lua",
    "spawnmenu.lua",
    "weapons.lua",
    "wrappers.lua",
})
IncludeRelativeFolder("meta", {
    "entity.lua",
    "npc.lua",
    "phys.lua",
    "player.lua",
    "vector.lua",
})
IncludeRelativeFolder("modules", {
    "coroutine.lua",
    "debugoverlay.lua",
    "math.lua",
    "navmesh.lua",
    "net.lua",
    "render.lua",
    "string.lua",
    "table.lua",
    "timer.lua",
    "util.lua",
})

if SERVER then
    util.AddNetworkString("DrGBaseChatPrint")
else
    hook.Add("Initialize", "DBD_DrGBaseReady", function()
        DrGBase.Info("Embedded runtime ready.")
    end)
end
