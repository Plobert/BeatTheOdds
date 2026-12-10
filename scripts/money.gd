extends Label
@export var money = 50


func _ready() -> void:
	$".".text = "test"
	$".".modulate = Color.GOLDENROD
	$".".text = "$"+ str(money)
	
