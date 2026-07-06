---------------- Sounds --------------

for count = 1, 5, 1 do
sound.Add( {
	name = "cannibal_chainsaw"..count,
	channel = CHAN_WEAPON,
	volume = 0.8,
	level = 90,
	pitch = 100,
	sound = "dbd/cannibal/chainsaw"..count..".mp3"
} )
end

