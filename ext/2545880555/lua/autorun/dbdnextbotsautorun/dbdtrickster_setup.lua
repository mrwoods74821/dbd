---------------- Sounds --------------

for count = 1, 4, 1 do
sound.Add( {
	name = "trickster_knifehit"..count,
	channel = CHAN_WEAPON,
	volume = 0.1,
	level = 85,
	pitch = {95, 110},
	sound = "dbd/trickster/knifehit"..count..".mp3"
} )

end

for count = 1, 3, 1 do
sound.Add( {
	name = "trickster_knifeimpact"..count,
	channel = CHAN_ITEM,
	volume = 1,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/trickster/knifeimpact"..count..".mp3"
} )

end

