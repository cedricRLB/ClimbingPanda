extends  Node

var filePath = "user://skins.data"

var SkinsDictionary = {
	'ActiveSkin':0,
	'UnlockedSkins':[0],
}

func _ready():
	if !FileAccess.file_exists(filePath):
		writeFile()
	else :
		getFromFile()

func getActiveSkin():
	return SkinsDictionary['ActiveSkin']

func setActiveSkin(value):
	SkinsDictionary['ActiveSkin'] = int(value)
	writeFile()

func getUnlockedSkins():
	return SkinsDictionary['UnlockedSkins']

func addUnlockedSkin(value):
	SkinsDictionary['UnlockedSkins'].push(int(value))
	writeFile()

func writeFile():
	var file = FileAccess.open(filePath, FileAccess.WRITE)
	file.store_var(SkinsDictionary)

func getFromFile():
	var file = FileAccess.open(filePath, FileAccess.READ)
	SkinsDictionary = file.get_var()
