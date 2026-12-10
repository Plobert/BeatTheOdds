extends Timer
var timeseconds = 0
var timeminutes = 0
var timehours = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timeout() -> void:
	timeseconds += 1
	if timeseconds >= 60:
		timeminutes += 1
		timeseconds -= 60
	if timeminutes >= 60:
		timeminutes -= 60
		timehours += 1
