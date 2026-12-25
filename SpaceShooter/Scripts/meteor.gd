extends Area2D

var speed: int
var min_speed: int = 300
var max_speed: int = 600

var rotation_speed: int
var min_rotation: int = 60
var max_rotation: int = 120

var meteor_color
#@onready var meteors: Node2D = $Meteors
# code above was causing problems, i dont think it needed to exist? will update when needed

var direction_x: float
var direction_y: float
signal collision
var colors: Array[Color] = [Color.RED, Color.BLUE, Color.DARK_GREEN, Color.ORANGE]

func _ready():
	if "Blue" in Global.meteor_type and Global.meteor_type.size() == 1:
		meteor_color = 1
	if "Red" in Global.meteor_type and Global.meteor_type.size() == 1:
		meteor_color = 0
	if "Green" in Global.meteor_type and Global.meteor_type.size() == 1:
		meteor_color = 2
	if "Orange" in Global.meteor_type and Global.meteor_type.size() == 1:
		meteor_color = 3
	if "All" in Global.meteor_type and Global.meteor_type.size() == 1:
		meteor_color = randi_range(0,3)
	
	$Sprite2D.material.set_shader_parameter('outline_color', colors[meteor_color])
	
	# randomizing the texture
	var path: String = "res://SpaceShooter/graphics/meteors/Meteor"+ str(randi_range(1,6)) + ".png"
	$Sprite2D.texture = load(path)
	
	# gets width of screen, then uses a random number generator to make a random location
	var width = (get_viewport().get_visible_rect().size[0] + 25)
	var height = get_viewport().get_visible_rect().size[1]
	var random_x = randi_range(width, width + 75)
	var random_y = randi_range(0, height)
	position = Vector2(random_x, random_y)

	# speed, rotation, and direction
	speed = randi_range(min_speed, max_speed)
	direction_x = randf_range(-2, -0.75)
	rotation_speed = randi_range(min_rotation, max_rotation)
	direction_y = randf_range(-0.75, 0.75)

func _process(delta):
	if position.x < -100:
		queue_free()
	position += Vector2(direction_x, direction_y) * speed * delta
	rotation_degrees += rotation_speed * delta

#when body is entered, send the signal "collision" to level
func _on_body_entered(_body) -> void:
	if Global.can_collide:
		collision.emit()
	_kill(self)

func _on_area_entered(area: Area2D) -> void:
	if area.name == "Shockwave":
		_kill(self)
	if !area.is_in_group("laser"):
		return
	if area.color == Laser.Colors.Red and $Sprite2D.material.get_shader_parameter("outline_color") == Color.RED:
		_kill(area)
	elif area.color == Laser.Colors.Blue and $Sprite2D.material.get_shader_parameter("outline_color") == Color.BLUE:
		_kill(area)
	elif area.color == Laser.Colors.Orange and $Sprite2D.material.get_shader_parameter("outline_color") == Color.ORANGE:
		_kill(area)
	elif area.color == Laser.Colors.Green and $Sprite2D.material.get_shader_parameter("outline_color") == Color.DARK_GREEN:
		_kill(area)

func _kill(area):
	Global.broken_meteors += 1
	area.queue_free()
	$ExplosionSound.play()
	$ExplosionSound.reparent(get_tree().current_scene)
	queue_free()
