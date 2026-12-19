extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var game_manager: Node = $"../../GameManager"


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var jumps_left: int = 2
@export var can_move: bool = true

func handle_jumping():
	if is_on_floor():
		jumps_left = 2
	
	if Input.is_action_just_pressed("jump"):
		if jumps_left == 2:
			#audio stuff goes here
			velocity.y = JUMP_VELOCITY
		elif jumps_left == 1:
			#audio stuff goes here
			animated_sprite_2d.animation = "DoubleJump"
			velocity.y = JUMP_VELOCITY
		jumps_left -= 1

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		if not can_move:
			move_and_slide()
	if not can_move:
		animated_sprite_2d.animation = "Idle"
		return
	
	if Input.is_action_just_pressed("change_player"):
		game_manager.change_player()
	
	handle_jumping()
	var direction = Input.get_axis("left", "right")
	
	if direction > 0:
		animated_sprite_2d.scale.x = 1
	elif direction < 0:
		animated_sprite_2d.scale.x = -1
	
	if is_on_floor():
		if direction == 0:
			animated_sprite_2d.animation = "Idle"
		else:
			animated_sprite_2d.animation = "Run"
	elif jumps_left >= 1:
		animated_sprite_2d.animation = "Jump"
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
