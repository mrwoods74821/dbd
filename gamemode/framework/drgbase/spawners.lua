
-- Registry --

function DrGBase.AddSpawner(ENT)
	local class = string.Replace(ENT.Folder, "entities/", "")
	if ENT.PrintName == nil or ENT.Category == nil then return false end
	if SERVER then resource.AddFile("materials/entities/"..class..".png")
	else language.Add(class, ENT.PrintName) end
	local spawner = {
		Name = ENT.PrintName,
		Class = class,
		Category = ENT.Category
	}
	if ENT.Spawnable ~= false then
		list.Set("NPC", class, spawner)
	end
	DrGBase.Print("Spawner '"..class.."': loaded.")
	return true
end

