extends  Node

var filePath = "user://preferences.data"

var PreferencesDictionary = {
	'music':true,
	'sfx':true,
	'language':"",
}

var LanguageList = {"en_US":{'name':'ENGLISH'},"fr_FR":{'name':'FRANCAIS'}}

func _ready():
	if !FileAccess.file_exists(filePath):
		var lang = OS.get_locale()
		if lang != "en_US" && lang != "fr_FR":
			lang = "en_US"
		PreferencesDictionary['language'] = lang
		writeFile()
	else :
		getFromFile()
	TranslationServer.set_locale(PreferencesDictionary["language"])

func getMusic():
	return PreferencesDictionary['music']

func setMusic(value):
	PreferencesDictionary['music'] = bool(value)
	writeFile()

func getSFX():
	return PreferencesDictionary['sfx']

func setSFX(value):
	PreferencesDictionary['sfx'] = bool(value)
	writeFile()

func getLanguage():
	return LanguageList[PreferencesDictionary['language']]['name']

func setNextLanguage():
	var currentKey = str(PreferencesDictionary['language'])
	var current = LanguageList.keys().find(currentKey,0)
	var size = LanguageList.size()
	var next = current + 1
	if next > size-1:
		next = 0
	var nextLangKey = LanguageList.keys()[next]
	var iLang = LanguageList[nextLangKey]
	PreferencesDictionary['language'] = str(nextLangKey)
	TranslationServer.set_locale(str(nextLangKey))
	writeFile()
	return LanguageList[PreferencesDictionary['language']]['name']

func writeFile():
	var file = FileAccess.open(filePath, FileAccess.WRITE)
	file.store_var(PreferencesDictionary)

func getFromFile():
	var file = FileAccess.open(filePath, FileAccess.READ)
	PreferencesDictionary = file.get_var()
