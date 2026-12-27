extends CharacterBody2D

@export var normal_texture: Texture2D
@export var charge_texture: Texture2D

@export var blood_texture: Texture2D
var normalSpeed = 50
@export var speed: float = 100
@export var stop_distance: float = 200.0
@export var damage: int = 25
@export var attack_range: float = 40.0
@export var charge_range: float = 1000
@export var attack_delay: float = 1.0
@export var charge_delay: float = 5.0
@export var health: int = 150
@export var knockback_force: float = 300.0

var charging_direction:Vector2
const chargeSpeed = 400
var cooldown: float = 0.0
var charge_cooldown: float = 0.0
var knockback: Vector2 = Vector2.ZERO
var charging = false
var charging_move = false
var speedMod = 1

const WHALE = preload("uid://deove2smig1md")
const WHALE_CHARGE = preload("uid://bjqcesyny2xig")


func _ready() -> void:
	var playerr = get_tree().get_first_node_in_group("player") as Node2D

	Global.doAbility.connect(doAbilitys)
	var shader = Shader.new()
	shader.code = "shader_type canvas_item; uniform float flash = 0.0; void fragment() { COLOR.rgb = mix(COLOR.rgb, vec3(1.0), flash); }"
	var mat = ShaderMaterial.new()
	mat.shader = shader
	$Sprite2D.material = mat


func _physics_process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		return
	var distance = global_position.distance_to(player.global_position)
	if charging == false:
		var mouse = player.global_position
		$Sprite2D.look_at(mouse)
		$Sprite2D.flip_v = mouse.x < global_position.x

		

		if distance > stop_distance:
			#print(distance, " / ", charge_range)
			velocity = global_position.direction_to(player.global_position) * speed*speedMod * (0.5 if Input.is_action_pressed("place") else 1.0)
		else:
			velocity = Vector2.ZERO

		velocity += knockback
		knockback = knockback.move_toward(Vector2.ZERO, 500.0 * delta)
		move_and_slide()
	if charging_move:
		velocity = charging_direction*chargeSpeed
		move_and_slide()
		
	cooldown -= delta
	charge_cooldown -= delta
	
	if distance <= attack_range and cooldown <= 0.0 and player.has_method("take_damage"):
		player.take_damage(damage)
		cooldown = attack_delay
	
	if distance <= charge_range and charge_cooldown <= 0.0 and charging==false:
		charge()
		charge_cooldown = charge_delay

func take_hit(hit_direction: Vector2,damage, force_multiplier: float = 1.0,) -> void:
	
	health -= damage
	if health <= 0:
		Global.addXp(20)
		spawn_blood()
		queue_free()
		Global.EnemyCount -= 1 
		return
	force_multiplier/=3
	knockback = hit_direction.normalized() * knockback_force * force_multiplier
	$Sprite2D.material.set_shader_parameter("flash", 1.0)
	create_tween().tween_property($Sprite2D.material, "shader_parameter/flash", 0.0, 0.15)


func doAbilitys(ability:Global.Ability):
	if ability == Global.Ability.LIBRA:
		speedMod = 0.5
		$slowTimer.start()

func spawn_blood() -> void:
	var blood = CPUParticles2D.new()
	blood.one_shot = true
	blood.explosiveness = 1.0
	blood.amount = 40
	blood.lifetime = 2.4
	blood.spread = 180.0
	blood.gravity = Vector2.ZERO
	blood.initial_velocity_min = 50.0
	blood.initial_velocity_max = 200.0
	blood.damping_min = 200.0
	blood.damping_max = 300.0
	blood.texture = blood_texture
	blood.scale_amount_min = 0.2
	blood.scale_amount_max = 0.8
	var fade = Gradient.new()
	fade.set_color(0, Color(1, 1, 1, 1))
	fade.set_color(1, Color(1, 1, 1, 0))
	blood.color_ramp = fade
	get_parent().add_child(blood)
	blood.global_position = global_position
	blood.finished.connect(blood.queue_free)
	blood.emitting = true


func hit(playerPosition):
	show()
	var hit_direction = position - playerPosition
	knockback = hit_direction.normalized() * knockback_force
	$Sprite2D.material.set_shader_parameter("flash", 1.0)
	create_tween().tween_property($Sprite2D.material, "shader_parameter/flash", 0.0, 0.15)
	
	return damage


func _on_slow_timer_timeout() -> void:
	speedMod = 1

func charge():
	var player = get_tree().get_first_node_in_group("player") as Node2D
	charging = true
	charging_direction = (player.global_position-global_position).normalized()
	$Sprite2D/ColorRect.visible = true
	$"charging-timer".start()


func _on_chargingtimer_timeout() -> void:
	charging_move = true
	$Sprite2D/ColorRect.visible=false
	$Sprite2D.texture = charge_texture
	$Chargingtimer2.start()
	$Sprite2D.texture = WHALE_CHARGE


func _on_chargingtimer_2_timeout() -> void:
	charging_move = false
	$Sprite2D.texture = normal_texture
	$chargingtimer3.start()
	$Sprite2D.texture = WHALE

func _on_chargingtimer_3_timeout() -> void:
	charging = false
	
