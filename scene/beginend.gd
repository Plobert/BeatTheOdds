extends Sprite2D
var timeseconds = 0
var timeminutes = 0
var timehours = 0
var won: bool = false
@onready var money = get_parent()
@onready var time = $"../Timer"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass
	$"../begin end".text = "Welcome to BeatTheOdds! \n Your goal is to get $2000 by gambling in the least amount of time possible. \n The roullete wheel has 3 modes: halves, quarters, and numbers. \n halves: 1-18, 19-36. 1:1 payout \n quarters: 1-9. 10-18, 19-27, 28-36. payout 1:3  \n numbers: bet on an individual number. payout 1:35\nThe Bank can store your money. \nYou can upgrade the bank to increase the max you can go into debt, and the max balance. \n Interest: There is a chance for the money in the bank to multiply every spin. \nInterest will only by available when gambling at least 10% of your total wealth.\n\nHint: if you run out of money, remember you can go into debt."



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if money.money >= 2000 and won == false:
		won = true
		$"../begin end".show()
		$"../begin end".text = "You Beat the game!!  \n It took you:\n" + str(time.timehours) + " hours \n" + str(time.timeminutes) + " minutes \n" + str(time.timeseconds) + " seconds \n" + "You spun the wheel " + str(money.spincount) + " times.\n" + "You had to beg for money " + str(money.begcount) + " times \n" +"you were expected to win " + str(round(money.expectedwins*100)/100) + " times\nYou actually won " + str(money.actuealwins) + "times.\nyou had a luck factor of " + str(round(money.luck*100)/100) + ". (50 is expected result, higher is luckier)\n\n"
		show()
		


func _on_button_pressed() -> void:
	hide()
	$"../begin end".hide()
	$"../AudioStreamPlayer".play(0.07)
