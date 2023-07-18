extends  Node

var filePath = "user://profile.data"

var ProfileDictionary = {
	'username':'PandaPlayer',
	'xp':0,
	'bestScore':0,
}

func _ready():
	if !FileAccess.file_exists(filePath):
		writeFile()
	else :
		getFromFile()

func getUsername():
	return str(ProfileDictionary['username'])

func setUsername(value):
	ProfileDictionary['username'] = str(value)
	writeFile()

func getXp():
	return ProfileDictionary['xp']

func setXp(value):
	ProfileDictionary['xp'] = value.to_string()
	writeFile()

func getBestScore():
	return ProfileDictionary['bestScore']

func setBestScore(value):
	ProfileDictionary['bestScore'] = int(value)
	writeFile()

func writeFile():
	var file = FileAccess.open(filePath, FileAccess.WRITE)
	file.store_var(ProfileDictionary)

func getFromFile():
	var file = FileAccess.open(filePath, FileAccess.READ)
	ProfileDictionary = file.get_var()
