extends  Node

var filePath = "user://balance.data"

var ProfileDictionary = {
	'coins':0,
	'gems':0,
}

func _ready():
	if !FileAccess.file_exists(filePath):
		writeFile()
	else :
		getFromFile()

func getCoins():
	return ProfileDictionary['coins']

func setCoins(value):
	ProfileDictionary['coins'] = int(value)
	writeFile()

func addCoins(value):
	ProfileDictionary['coins'] += int(value)
	writeFile()

func getGems():
	return ProfileDictionary['gems']

func setGems(value):
	ProfileDictionary['gems'] = int(value)
	writeFile()

func writeFile():
	var file = FileAccess.open(filePath, FileAccess.WRITE)
	file.store_var(ProfileDictionary)

func getFromFile():
	var file = FileAccess.open(filePath, FileAccess.READ)
	ProfileDictionary = file.get_var()
