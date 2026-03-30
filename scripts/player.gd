extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -250.0

@onready var sprite = $AnimatedSprite2D

var floating = false
var last_direction = 1  # 1 = right, -1 = left

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	var vertical := 0
	if floating:
		vertical = Input.get_axis("ui_up", "ui_down")

	# Track last horizontal direction
	if direction != 0:
		last_direction = 1 if direction > 0 else -1

	# --- Movement ---
	if floating:
		velocity = Vector2(direction * SPEED, vertical * SPEED)
	else:
		if not is_on_floor():
			velocity += get_gravity() * delta
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
		if direction != 0:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	# --- Flip sprite for movement ---
	if direction != 0:
		sprite.flip_h = direction < 0

	# --- Play animations ---
	if floating:
		if vertical < 0:
			sprite.play("back")
		elif direction != 0 or vertical > 0:
			sprite.play("run")
		else:
			sprite.play("idle")
	else:
		if direction != 0 and is_on_floor():
			sprite.play("run")
		elif is_on_floor():
			sprite.play("idle")

	move_and_slide()
