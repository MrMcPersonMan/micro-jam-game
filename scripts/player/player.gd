extends CharacterBody2D

class_name Player

@export var normal_texture: Texture2D
@export var firing_texture: Texture2D
const WAVE = preload("uid://b162o1t8nvqfu")
const VIRGO = preload("uid://h870l6iir1bu")

@export var ghost_texture: Texture2D
var ghost_cooldown: float = 0.0

var pew = preload("res://scenes/player/shot.tscn")
@onready var pos: Marker2D = $gun/pos
var cooldown = true
const LEO_SYMBOL = preload("uid://dfm2d8dc38pnq")
const ARIES_SYMBOL = preload("res://assets/images/ramUpdated.png")
const PISCES_SYMBOL = preload("uid://b20cnbkhiy4m")
const LIBRA_SYMBOL = preload("uid://b4gkdm0w8l0hb")


signal libraSig
signal libraEndSig
signal piscesSig


var speedMult = 1
var acceleration = 8.0
var maxSpeed = 700
var minSpeed = 5
const friction = 20
var damageMult = 1
var resistanceMult = 1
var PlayerInput : Vector2
var velocityy:Vector2 = Vector2.ZERO


func _ready() -> void:
	Global.doAbility.connect(doAbilitys)


	
func _physics_process(delta: float) -> void:
	acceleration = 8.0*speedMult
	maxSpeed = 600*speedMult
	minSpeed = 5*speedMult
	
	var mouse = get_global_mouse_position()
	$Sprite2D.look_at(mouse)
	$Sprite2D.flip_v = mouse.x < global_position.x
	PlayerInput = get_input()
	velocityy.x += PlayerInput.x * acceleration 
	velocityy.y += PlayerInput.y * acceleration 
	
	
	
	velocityy.x -= (velocityy.x/friction)
	velocityy.y -= (velocityy.y/friction)
	
	if velocityy.x > maxSpeed:
		velocityy.x = maxSpeed
	elif velocityy.x < -maxSpeed:
		velocityy.x = -maxSpeed
	
	if velocityy.y > maxSpeed:
		velocityy.y = maxSpeed
	elif velocityy.y < -maxSpeed:
		velocityy.y= -maxSpeed
	
	if velocityy.x < minSpeed and velocityy.x > 0:
		velocityy.x = 0
	elif velocityy.x > -minSpeed and velocityy.x < 0:
		velocityy.x = 0
	
	if velocityy.y < minSpeed and velocityy.y > 0:
		velocityy.y = 0
	elif velocityy.y > -minSpeed and velocityy.y< 0:
		velocityy.y = 0 
	
	velocity = velocityy * (0.5 if Input.is_action_pressed("place") else 1.0)
	move_and_slide()
	Global.playerPos = position
	
	ghost_cooldown -= delta
	if velocityy != Vector2.ZERO and ghost_cooldown <= 0.0:
		spawn_ghost()
		ghost_cooldown = 0.05

func show_firing() -> void:
	
	$Sprite2D.texture = firing_texture
	await get_tree().create_timer(0.1).timeout
	$Sprite2D.texture = normal_texture
	
	
func _process(delta: float) -> void:
	if Input.is_action_pressed("shoot"):
		if cooldown == true and not Input.is_action_pressed("place"):
			shoot()
	if Input.is_action_just_pressed("orion"):
		orion()
func get_input():
	var input: Vector2
	input.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	input.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	return input.normalized()

func shoot():
	var shot = pew.instantiate()
	shot.direction = (get_global_mouse_position()-global_position).normalized()
	shot.global_position = pos.global_position
	shot.damage = 10*damageMult
	$"..".add_child(shot)
	$cooldown.start()
	cooldown = false
	show_firing()
	$GunSound.play()



func _on_cooldown_timeout() -> void:
	cooldown = true


func _on_hurtbox_body_entered(body: Node2D) -> void:
	print("damaged by: ",body)
	Global.playerHealth -= body.hit(position)
	
func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.has_method("hit"):
		Global.playerHealth -= area.hit(position)
	
func abilitySymbol(path):
	$"../symbol".texture = path
	$"../symbol".position = global_position
	$"../symbol".shown = true
	$"../symbol".show()
	$"../symbol/dissapearance".start()
	
func libra():
	abilitySymbol(LIBRA_SYMBOL)
	libraSig.emit()	
	
func leo():
	abilitySymbol(LEO_SYMBOL)
	speedMult *= 2
	damageMult *= 2
	resistanceMult *= 2
	$leoTimer.start()
	modulate = "ff0000"
	
	
@export var ram_scene: PackedScene


func orion():
	#needs abilioty symbol
	var shockwave = WAVE.instantiate()
	shockwave.position = global_position
	$"..".add_child(shockwave)
	pass
	
func aries():
	abilitySymbol(ARIES_SYMBOL)

	var ram = ram_scene.instantiate()
	ram.direction = (get_global_mouse_position() - global_position).normalized()
	ram.global_position = global_position
	$"..".add_child(ram)
	
func virgo():
	abilitySymbol(VIRGO)
	Global.playerHealth += 20
	
func pisces():
	abilitySymbol(PISCES_SYMBOL)
	piscesSig.emit()
	$piscesTimer.start()

func doAbilitys(ability:Global.Ability):
	if ability == Global.Ability.ARIES:
		aries()
		$Aries.play()
	elif ability == Global.Ability.LEO:
		leo()
		$Leo.play()
	elif ability == Global.Ability.VIRGO:
		virgo()
		$Virgo.play()
	elif ability == Global.Ability.PISCES:
		pisces()
		$Picies.play()
	elif ability == Global.Ability.LIBRA:
		libra()
		$Libra.play()
	elif ability == Global.Ability.ORION:
		orion()

	
	
func spawn_ghost() -> void:
	var ghost = Sprite2D.new()
	ghost.texture = ghost_texture
	get_parent().add_child(ghost)
	get_parent().move_child(ghost, get_index())
	ghost.z_index = z_index
	ghost.global_position = $Sprite2D.global_position
	ghost.scale = $Sprite2D.global_scale * 0.8

	var tween = ghost.create_tween()
	tween.tween_property(ghost, "modulate:a", 0.0, 0.5)
	tween.tween_callback(ghost.queue_free)

	
	


func _on_leo_timer_timeout() -> void:
	speedMult /= 2
	damageMult /= 2
	resistanceMult /= 2
	modulate = "ffffff"
	
	


func _on_pisces_timer_timeout() -> void:
	piscesSig.emit()
