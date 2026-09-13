extends CharacterBody2D

const SPEED = 250.0
const JUMP_VELOCITY = -350.0
var cant_move = true
@export var menu_mode := false
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _process(delta):
	if Input.is_action_just_pressed("Restart"):
		GameData.reset_level_score()
		get_tree().reload_current_scene()
		Engine.time_scale = 1.0

func _physics_process(delta: float) -> void:
	if menu_mode:
		animated_sprite.play("idle")
		return

	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("move_left", "move_right")

	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")

	if cant_move:
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
