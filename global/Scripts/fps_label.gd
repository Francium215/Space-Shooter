extends Label

# This is currently being used as a debug option just to catch if any fps drops happen
# FPS should be consistent at 60
# I will probably want to allow this as an optional setting in the future

func _process(_delta: float) -> void:
	text = "FPS: %d" % Engine.get_frames_per_second()
