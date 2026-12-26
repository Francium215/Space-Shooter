extends Area2D

var speed: int
var min_speed: int = 300
var max_speed: int = 600

var rotation_speed: int
var min_rotation: int = 60
var max_rotation: int = 120

var meteor_color

var direction_x: float
var direction_y: float
signal collision
var colors: Array[Color] = [Color.RED, Color.BLUE, Color.DARK_GREEN, Color.DARK_GOLDENROD, Color.TRANSPARENT]

func _ready():
	handle_colors()
	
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


func handle_colors():
	var temp_color_solo = randi_range(1, 2)
	var temp_color_duo = randi_range(1, 3)
	if "Transparent" in Global.meteor_type and Global.meteor_type.size() == 1:
		meteor_color = 4
	if "Red" in Global.meteor_type and Global.meteor_type.size() == 1:
		if temp_color_solo == 1:
			meteor_color = 0
		elif temp_color_solo == 2:
			meteor_color = 4
	elif "Blue" in Global.meteor_type and Global.meteor_type.size() == 1:
		if temp_color_solo == 1:
			meteor_color = 1
		elif temp_color_solo == 2:
			meteor_color = 4
	elif "Green" in Global.meteor_type and Global.meteor_type.size() == 1:
		if temp_color_solo == 1:
			meteor_color = 2
		elif temp_color_solo == 2:
			meteor_color = 4
	elif "Orange" in Global.meteor_type and Global.meteor_type.size() == 1:
		if temp_color_solo == 1:
			meteor_color = 3
		elif temp_color_solo == 2:
			meteor_color = 4
	elif "All" in Global.meteor_type and Global.meteor_type.size() == 1:
		if temp_color_solo == 1:
			meteor_color = randi_range(0,4)
	elif "Red" in Global.meteor_type and "Green" in Global.meteor_type and Global.meteor_type.size() == 2:
		if temp_color_duo == 1:
			meteor_color = 0
		elif temp_color_duo == 2:
			meteor_color = 2
		elif temp_color_duo == 3:
			meteor_color = 4
	elif "Green" in Global.meteor_type and "Blue" in Global.meteor_type and Global.meteor_type.size() == 2:
		if temp_color_duo == 1:
			meteor_color = 1
		elif temp_color_duo == 2:
			meteor_color = 2
		elif temp_color_duo == 3:
			meteor_color = 4
	elif "Blue" in Global.meteor_type and "Orange" in Global.meteor_type and Global.meteor_type.size() == 2:
		if temp_color_duo == 1:
			meteor_color = 1
		elif temp_color_duo == 2:
			meteor_color = 3
		elif temp_color_duo == 3:
			meteor_color = 4
	elif "Orange" in Global.meteor_type and "Green" in Global.meteor_type and Global.meteor_type.size() == 2:
		if temp_color_duo == 1:
			meteor_color = 2
		elif temp_color_duo == 2:
			meteor_color = 3
		elif temp_color_duo == 3:
			meteor_color = 4
	elif "Red" in Global.meteor_type and "Blue" in Global.meteor_type and Global.meteor_type.size() == 2:
		if temp_color_duo == 1:
			meteor_color = 0
		elif temp_color_duo == 2:
			meteor_color = 1
		elif temp_color_duo == 3:
			meteor_color = 4
	elif "Red" in Global.meteor_type and "Orange" in Global.meteor_type and Global.meteor_type.size() == 2:
		if temp_color_duo == 1:
			meteor_color = 0
		elif temp_color_duo == 2:
			meteor_color = 3
		elif temp_color_duo == 3:
			meteor_color = 4


func _on_body_entered(_body) -> void:
	if Global.can_collide:
		collision.emit()
	queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.name == "Shockwave":
		_kill(self)
	if !area.is_in_group("laser"):
		return
	if $Sprite2D.material.get_shader_parameter("outline_color") == Color.TRANSPARENT:
		_kill(area)
	if area.color == Laser.Colors.Red and $Sprite2D.material.get_shader_parameter("outline_color") == Color.RED:
		_kill(area)
	elif area.color == Laser.Colors.Blue and $Sprite2D.material.get_shader_parameter("outline_color") == Color.BLUE:
		_kill(area)
	elif area.color == Laser.Colors.Orange and $Sprite2D.material.get_shader_parameter("outline_color") == Color.DARK_GOLDENROD:
		_kill(area)
	elif area.color == Laser.Colors.Green and $Sprite2D.material.get_shader_parameter("outline_color") == Color.DARK_GREEN:
		_kill(area)

func _kill(area):
	Global.broken_meteors += 1
	area.queue_free()
	$ExplosionSound.play()
	$ExplosionSound.reparent(get_tree().current_scene)
	queue_free()
