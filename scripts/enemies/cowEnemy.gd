extends CharacterBody2D
var playerr

@export var blood_texture: Texture2D
@export var speed: float = 100.0
var normalSpeed = 100.0
@export var stop_distance: float = 0.0
@export var damage: int = 10
@export var attack_range: float = 40.0
@export var attack_delay: float = 1.0
@export var health: int = 30
@export var knockback_force: float = 300.0

var cooldown: float = 0.0
var knockback: Vector2 = Vector2.ZERO

func _ready() -> void:
	var shader = Shader.new()
	shader.code = "shader_type canvas_item; uniform float flash = 0.0; void fragment() { COLOR.rgb = mix(COLOR.rgb, vec3(1.0), flash); }"
	var mat = ShaderMaterial.new()
	mat.shader = shader
	$Sprite2D.material = mat
	playerr = get_tree().get_first_node_in_group("player")
	playerr.libraSig.connect(libra)
	playerr.libraEndSig.connect(LibraEnd)

func _physics_process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		return
	
	var mouse = player.global_position
	$Sprite2D.look_at(mouse)
	$Sprite2D.flip_v = mouse.x < global_position.x

	var distance = global_position.distance_to(player.global_position)

	if distance > stop_distance:
		velocity = global_position.direction_to(player.global_position) * speed
	else:
		velocity = Vector2.ZERO

	velocity += knockback
	knockback = knockback.move_toward(Vector2.ZERO, 1500.0 * delta)
	move_and_slide()

	cooldown -= delta
	if distance <= attack_range and cooldown <= 0.0 and player.has_method("take_damage"):
		player.take_damage(damage)
		cooldown = attack_delay

func take_hit(hit_direction: Vector2, hitDamage) -> void:
	health -= hitDamage
	if health <= 0:
		queue_free()
	if health <= 0:
		spawn_blood()
		queue_free()
		Global.playerXp += 1
		return

	knockback = hit_direction.normalized() * knockback_force
	$Sprite2D.material.set_shader_parameter("flash", 1.0)
	create_tween().tween_property($Sprite2D.material, "shader_parameter/flash", 0.0, 0.15)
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
	var hit_direction = position - playerPosition
	knockback = hit_direction.normalized() * knockback_force
	$Sprite2D.material.set_shader_parameter("flash", 1.0)
	create_tween().tween_property($Sprite2D.material, "shader_parameter/flash", 0.0, 0.15)
	
	return 5


func libra() -> void:
	speed /= 2

func LibraEnd():
	if speed < normalSpeed:
		
		speed *= 2
