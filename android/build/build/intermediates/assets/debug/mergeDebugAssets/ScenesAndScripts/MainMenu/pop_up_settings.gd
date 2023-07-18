extends Control

signal userNameChanged

var activeSetting = preload("res://Ressources/settingsPopUp/Bouton PLAY.svg")
var inactiveSetting = preload("res://Ressources/settingsPopUp/Composant 18 – 21.svg")


# Called when the node enters the scene tree for the first time.
func _ready():
	actualiseConnectionButton()
	displaySettingsButtons()
	$NewNamePOPUP/Panel/InputTexture/TextEdit.text = Profile.getUsername()
	$MainRect/ButtonLanguage/LabelCurrentLanguage.text = Preferences.getLanguage()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func hideSelf():
	self.hide()

func displaySettingsButtons():
	if Preferences.getMusic():
		$MainRect/MusicOff.texture_normal = inactiveSetting
		$MainRect/MusicOn.texture_normal = activeSetting
	else:
		$MainRect/MusicOff.texture_normal = activeSetting
		$MainRect/MusicOn.texture_normal = inactiveSetting
	if Preferences.getSFX():
		$MainRect/SFXOff.texture_normal = inactiveSetting
		$MainRect/SFXOn.texture_normal = activeSetting
	else:
		$MainRect/SFXOff.texture_normal = activeSetting
		$MainRect/SFXOn.texture_normal = inactiveSetting


func _on_music_on_pressed():
	Preferences.setMusic(true)
	displaySettingsButtons()


func _on_music_off_pressed():
	Preferences.setMusic(false)
	displaySettingsButtons()


func _on_sfx_on_pressed():
	Preferences.setSFX(true)
	displaySettingsButtons()


func _on_sfx_off_pressed():
	Preferences.setSFX(false)
	displaySettingsButtons()

func _on_button_name_pressed():
	$NewNamePOPUP.show()

func hideNamePOPUP():
	$NewNamePOPUP.hide()


func _on_text_edit_text_changed():
	if ($NewNamePOPUP/Panel/InputTexture/TextEdit.text.length() > 15):
		$NewNamePOPUP/Panel/Warning.text = "WarnNameSup15Trad"
		$NewNamePOPUP/Panel/Accept.modulate = "888888"
	else:
		$NewNamePOPUP/Panel/Warning.text = ""
		$NewNamePOPUP/Panel/Accept.modulate = "ffffff"


func _on_accept_pressed():
	if $NewNamePOPUP/Panel/Warning.text == "":
		Profile.setUsername($NewNamePOPUP/Panel/InputTexture/TextEdit.text)
		userNameChanged.emit()


func _on_button_language_pressed():
	var strName = Preferences.setNextLanguage()
	$MainRect/ButtonLanguage/LabelCurrentLanguage.text = strName


func _on_play_store_button_pressed():
	if ServiceManager.play_service != null :
		if ServiceManager.play_service.isSignedIn():
			print("Already signed in")
			ServiceManager.play_service.signOut()
		else:
			ServiceManager.play_service.signIn()
		

func actualiseConnectionButton():
	if ServiceManager.play_service != null:
		if ServiceManager.play_service.isSignedIn():
			$MainRect/PlayStoreButton/ConnectStatus.text = "disconnect"
		else:
			$MainRect/PlayStoreButton/ConnectStatus.text = "connect"
	else:
		$MainRect/PlayStoreButton.modulate = "666666"
		$MainRect/PlayStoreButton.disabled = true
