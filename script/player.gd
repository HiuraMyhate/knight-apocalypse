extends CharacterBody2D
const SPEED = 350.0
const JUMP_VELOCITY = -700.0
var is_attacking = false
@onready var player_ui: AnimatedSprite2D = $AnimatedSprite2D
func _physics_process(delta: float) -> void:
	# Gravity
	if !is_on_floor():
		velocity += get_gravity() * delta
	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() and not is_attacking:
		velocity.y = JUMP_VELOCITY
	# Attack
	if Input.is_action_just_pressed("attack") and not is_attacking:
		is_attacking = true
		velocity.x = 0
		player_ui.play("attack")
	# Movement
	if not is_attacking:
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			player_ui.flip_h = direction < 0
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
	# Animation
	if not is_attacking:
		if !is_on_floor():
			player_ui.play("jump")
		elif abs(velocity.x) > 10:
			player_ui.play("walk")
		else:
			player_ui.play("idle")
	move_and_slide()
func _on_animated_sprite_2d_animation_finished():
	print("Signal animation_finished terpanggil, animasi: ", player_ui.animation, " | is_attacking sebelum: ", is_attacking)
	if player_ui.animation == "attack":
		is_attacking = false
	print("is_attacking sesudah: ", is_attacking)
