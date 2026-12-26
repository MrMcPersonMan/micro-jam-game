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
