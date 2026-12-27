extends Node

const LEFT = Vector2i(-1,0)
const RIGHT = Vector2i(1,0)
const UP = Vector2i(0,-1)
const DOWN = Vector2i(0,1)

var playerPos:Vector2

var allPatterns:Array[SpecialAbility] = []
var unlockedPatterns:Array[SpecialAbility] = []

var EnemyCount:int

enum Ability {ARIES,TAURUS,GEMINI,CANCER,LEO,VIRGO,LIBRA,SCORPIUS,SAGITTARIUS,CAPRICORNUS,AQUARIUS,PISCES,ORION,EMPTY}


signal doAbility(ability)
signal cannot_connect
signal requestAbility(ability)
signal incorrect
signal unlockAbility(ability)
signal resetHint
signal reset

signal death


signal upgradeScreen
signal finishedUpgrade

signal start

signal menu


var score:int = 0
var highScore:int = 0

var currentlyCorrect = null

var gamePaused:bool:
	set(value):
		gamePaused =value
		get_tree().paused = value
		

var playerHealth:int = 100:
	set(value):
		if value <= 0:
			playerHealth = 0
			death.emit()
			get_tree().paused=true
			
		elif value > playerMaxHealth:
			playerHealth = playerMaxHealth
		else:
			playerHealth = value
var playerMaxHealth:int = 100

var playerLevel:int = 0

#xp for next level increases by 10 each time starting on 10

var playerXp:int:
	set(value):
		if value > (playerLevel)*10 + 10:
			playerXp = value - playerLevel*10 - 10
			playerLevel += 1
			upgradeScreen.emit()
		else:
			playerXp = value

<<<<<<< HEAD
func addXp(xp):
	playerXp += xp
	score += xp

=======
func unlock_orion():
	
	for item in allPatterns:
		if item.name == 'orion':
			unlockAbility.emit(item)
>>>>>>> 9be96c7 (made orion unlocked by default)

func _ready() -> void:
	start.connect(fullReset)
	upgradeScreen.connect(levelUp)
	finishedUpgrade.connect(resume)
	doAbility.connect(do)
	var folder_path = "res://resources"
	var files := ResourceLoader.list_directory(folder_path)
	for file_name in files:
		if file_name.ends_with("/"):
			continue
			
		var full_path := folder_path.path_join(file_name)
		var res := ResourceLoader.load(full_path)
		if res:
			allPatterns.append(res)
			
	print(allPatterns)

	
	
func do(ability):
	print("definatly doing ",ability)
	
func getUpgrades():
	var diff = []
	for abil in allPatterns:
		if not abil in unlockedPatterns:
			diff.append(abil)
	return diff
	
func levelUp():
	get_tree().paused = true

func resume():
	get_tree().paused = false

func fullReset():
	score = 0
	playerHealth = 100
	playerMaxHealth = 100
	playerLevel = 0
	playerXp = 0
	unlock_orion.call_deferred()
