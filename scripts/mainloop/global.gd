extends Node

const LEFT = Vector2i(-1,0)
const RIGHT = Vector2i(1,0)
const UP = Vector2i(0,-1)
const DOWN = Vector2i(0,1)

var playerPos:Vector2

var allPatterns:Dictionary[Array,Ability] = {
	[RIGHT]:Ability.ability1,
	[DOWN,LEFT,UP]:Ability.ability2
}

enum Ability {ability1, ability2,ability3}

signal doAbility(ability)
signal cannot_connect
signal incorrect
signal unlockAbility(ability)
signal upgradeScreen
signal start
signal menu
signal pause
signal unpause

var playerHealth:int = 100

var playerLevel:int = 0

var playerXp:int:
	set(value):
		if value > (playerLevel)*10 + 20:
			playerXp = value - playerLevel*10 - 20
			playerLevel += 1
			upgradeScreen.emit()
		else:
			playerXp = value
