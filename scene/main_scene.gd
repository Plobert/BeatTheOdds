extends Node2D
var spincount = 0
var begcount = 0
var upgradecount = 0
var gambleamount = 1
var rngspin
var gambletype = 0
var money = 20
var whatnumber = 0
var balance = 0
var deposit = 0
var withdraw = 0
var maxbal = 150
var minbal = 20
var upgrade = 50
var expectedwins : float = 0.0
var actuealwins = 0
var luck = 0.0
var pace = 8
var payout = 1
var cost = 50
var interestchance = 2
var chancecost = 15.0
var interestamount = 0.2
var amountcost = 20.0
var nocheatamount
func spin():      #main function
	var nocheat = int(whatnumber)
	nocheatamount = float(gambleamount)
	money -= nocheatamount
	spincount += 1
	rngspin = randi_range(0,36)
	print (rngspin)
	$spinny.rotation = 0
	spinny()
	$spin.hide()
	await get_tree().create_timer(int(pace)).timeout
	if gambletype == 1:
		if nocheat > 2 or nocheat < 1:
			$win_lose.text = "you broke smth. Or didnt input a value. \n(we refunded you)"
			fade_label()
			$spin.show()
			money += nocheatamount
			return
		else: expectedwins += float(0.5)
		if rngspin <= (nocheat*18) and rngspin >= ((nocheat*18)-18):
			$win_lose.text = "you just won $" + str((round(((nocheatamount)*(payout))*100))/100) + "!"
			$win_lose.modulate = Color.GREEN
			fade_label()
			money += (nocheatamount*(1+payout))   #(((payout-1)/2)+payout)
			actuealwins += 1
		else:
			$win_lose.text = "you just lost $" + str(round(nocheatamount*100)/100) 
			$win_lose.modulate = Color.RED
			fade_label()
	if gambletype == 2:
		if nocheat > 4 or nocheat < 1:
			$win_lose.text = "you broke smth. or didnt input a value. \n(we refuded you)"
			$spin.show()
			fade_label()
			money += nocheatamount
			return
		else: expectedwins += float(0.25)
		if rngspin <= (nocheat*9) and rngspin >= ((nocheat*9)-9):
			$win_lose.text = "you just won $" + str(nocheatamount*3*(payout)) + "!"
			$win_lose.modulate = Color.GREEN
			fade_label()
			money += (nocheatamount*(1+3*payout))
			actuealwins += 1
		else:
			$win_lose.text = "you just lost $" + str(round(nocheatamount*100)/100)
			$win_lose.modulate = Color.RED
			fade_label()
	if gambletype == 3:
		if nocheat > 36 or nocheat < 1:
			$win_lose.text = "you broke smth. or didnt input a value. \n(we refunded you)"
			$spin.show()
			fade_label()
			money += nocheatamount
			return
		else: expectedwins += float(0.02777777777)
		if rngspin == nocheat:
			money += (nocheatamount*(1+35*payout))
			$win_lose.text = "you just won $" + str(round((nocheatamount*35*payout)*100)/100) + "!"
			$win_lose.modulate = Color.GREEN
			actuealwins += 1
			fade_label()
		else :
			$win_lose.text = "you just lost $" + str(round(nocheatamount*100)/100)
			$win_lose.modulate = Color.RED
			fade_label()
	$spin.show()
	$money.text = "$" + str(round(money*100)/100)
	print (expectedwins)
	tadej()
	_2003lancearmsrtonggoesofroadtododgeacrashinthetourdefrancethenproceedstowinthetourbutitgottakenawayfromhimbecausehewasdopingusingepo()
	_broke()
	interestcalc()
 #do clicky sounds, make the begining intro screen look a bit betterer, 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$money.modulate = Color.BLACK
	_on_gambletype_changer_pressed() # Replace with function body.
	$beg.hide()
	mimax()
	visableupgrade()
	$upgrade.text = "Next Upgrade: $" + str(upgrade)
	$"speed slider".hide()
	$pacereadout.hide()
	$typeshower.frame = 0
	$Boldlabel.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:  #updates a second
	$money.text = "$" + str(round(money*100)/100)
	$realamount.text = "$" + str(round(gambleamount*100)/100)
	$realnumber.text = str(round(whatnumber*100)/100)
	$depositamount.text = str(round(deposit*100)/100)
	$withdrawamount.text = str(round(withdraw*100)/100)
	$balance.text = "$" +str(round(balance*100)/100)
	#$testinglabel.text = str(expectedwins)
func _on_spinbutton_pressed() -> void:
	spin()
	$AudioStreamPlayer.play(0.07)
func tadej():    #checks whether gambleamount is not less than our money
	if gambleamount > money:
		gambleamount = money
	if gambleamount < 0:
		gambleamount = 0

func _on_line_edit_text_amount_changed(new_text: String) -> void: #this one
	gambleamount = int(new_text) 
	tadej()

func _on_whatnumber_text_changed(new_text: String) -> void:   #this one
	whatnumber = int(new_text)
	if gambletype == 1:
		if whatnumber <1: 
			whatnumber = 1
		if whatnumber > 2:
			whatnumber = 2
	if gambletype == 2:
		if whatnumber <1: 
			whatnumber = 1
		if whatnumber > 4:
			whatnumber = 4
	if gambletype == 3:
		if whatnumber <1: 
			whatnumber = 1
		if whatnumber > 36:
			whatnumber = 36

func _on_gambletype_changer_pressed() -> void:
	$AudioStreamPlayer.play(0.07)
	gambletype += 1 # Replace with function body.
	if gambletype > 3 :
		gambletype = 1
	print (gambletype)
	if gambletype == 1:
		$gambletypereadout.text = " what half? (1-2)"
		$typeshower.frame = 0
	if gambletype == 2:
		$gambletypereadout.text = "What Quarter? (1-4)"
		$typeshower.frame = 1
	if gambletype == 3:
		$gambletypereadout.text = "What Number? (1-36)"
		$typeshower.frame = 2

func depositt ():
	if deposit > (int(maxbal) - int(balance)):
		deposit = (int(maxbal) - int(balance))
	if deposit > money:
		deposit = money
	balance += deposit
	money -= deposit 
	tadej()

func withdraww ():
	if withdraw > (int(minbal)+int(balance)):
		withdraw = (int(minbal)+int(balance))
	balance -= withdraw
	money += withdraw
	tadej()

func mimax():
	$maximum.text = "Max: $" + str(round(maxbal*100)/100)
	$minimum.text = "Min: -$" + str(round(minbal*100)/100)
func _on_deposit_text_changed(new_text: String) -> void:
	deposit = int(new_text)
	if deposit > (int(maxbal) - int(balance)):
		deposit = (int(maxbal) - int(balance))
	if deposit > money:
		deposit = money
func _on_withdraw_text_changed(new_text: String) -> void:
	withdraw = int(new_text)
	if withdraw > (int(minbal)+int(balance)):    #if 23 > (-20 + 32) 
		withdraw = (int(minbal)+int(balance))

func _on_depositbutton_pressed() -> void:
	depositt()
	$AudioStreamPlayer.play(0.07)
func _on_withdrawbutton_pressed() -> void:
	withdraww()
	$AudioStreamPlayer.play(0.07)
func _broke():
	if int(money) == (0) and int(balance) == int(0 - minbal):
		$beg.show()

func _on_beg_pressed() -> void:	
	money += 1
	begcount += 1
	$beg.hide()
	$AudioStreamPlayer.play(0.07)

func _on_upgrade_pressed() -> void:
	if money >= upgrade:
		upgradecount += 1
		maxbal *= 1.25
		minbal += 50
		money -= upgrade
		upgrade *= 1.2
	$upgrade.text = "Next Upgrade: $" + str(round(upgrade*100)/100)
	$AudioStreamPlayer.play(0.07)
	tadej()
	mimax()

func roullete_sound(spin_duration: float, final_rotation: float):
	var pocket_angle = 360.0/37.0
	var total_clicks = roundi(final_rotation/pocket_angle)
	var start_time = Time.get_ticks_msec()/1000.0
	
	for i in range(1, total_clicks +1):
		var progress = float(i) / total_clicks
		var eased =  -log(1.0 - progress*(1.0 - pow(2.0, -10.0)))/(13.0*log(2.0))                                                         #    (1.0 - pow(2.0, -10.0 * progress))/(1.0 - pow(2.0, -10.0))
		var click_time = spin_duration * eased
		var elapsed = (Time.get_ticks_msec()/1000.0)-start_time
		var delay = click_time - elapsed
		
		if delay > 0.0:
			await get_tree().create_timer(delay).timeout
			
		if (Time.get_ticks_msec()/1000.0) - start_time  >= spin_duration:
			break
		$AudioStreamPlayer.play(0.07)
		
func  spinny():
	#$spinny.rotation += (float(deg_to_rad((360.0 / 101.0)*(rngspin))))
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_trans(Tween.TRANS_EXPO)
	tween.tween_property($spinny, "rotation_degrees", float(((360.0 / 37.0)*(rngspin))+1440), int(pace))
	roullete_sound(pace, float(((360.0/37.0)*rngspin)+1440))
func _2003lancearmsrtonggoesofroadtododgeacrashinthetourdefrancethenproceedstowinthetourbutitgottakenawayfromhimbecausehewasdopingusingepo():    #updates luck
	luck = (50 + (50*((float(actuealwins)-float(expectedwins))/float(spincount))))
	print (luck)

func _on_speed_slider_value_changed(value: float) -> void:
	print (value)
	pace = float(8/float(value))
	$pacereadout.text = "Current game speed is: " + str(value)


func _on_speed_unlock_pressed() -> void:
	if money >= 50:
		money -= 50
		$"speed slider".show()
		$"speed unlock".hide()
		$pacereadout.show()
		$Boldlabel.show()
	tadej()
	_broke()
	$AudioStreamPlayer.play(0.07)
var fade_tween: Tween
func fade_label():
	if fade_tween and fade_tween.is_running():
		fade_tween.kill()
	
	$win_lose.modulate.a = 1.0
	
	fade_tween = create_tween()
	fade_tween.tween_interval(5.0)
	fade_tween.tween_property($win_lose, "modulate:a", 0.0, 2.0)

var fade_tween2: Tween
func fade_label2():
	if fade_tween2 and fade_tween2.is_running():
		fade_tween2.kill()
	
	$interest.modulate.a = 1.0
	
	fade_tween2 = create_tween()
	fade_tween2.tween_interval(5.0)
	fade_tween2.tween_property($interest, "modulate:a", 0.0, 2.0)
func _on_testing_button_pressed() -> void:
	money += 20# Replace with function body.


func _on_increaseodds_pressed() -> void:
	if money >= int(cost):
		money -= cost
		payout *= 1.1
		cost *= 1.2
		$increaseodds. text = "Upgrade Payout! \nIncreases the amount you win by 10%! \n For the low cost of $" + str(round(cost*100)/100) +"\nCurrent multiplier is " + str(round(payout*100)/100)
	tadej()
	_broke()
	$AudioStreamPlayer.play(0.07)


func _on_MAX_pressed() -> void:
	gambleamount = money
	$AudioStreamPlayer.play(0.07)
	
	


func _on_upgrade_amount_pressed() -> void:
	$AudioStreamPlayer.play(0.07)
	if money>= amountcost:
		money -= amountcost
		interestamount += 0.1
		amountcost *= 1.25
		$"upgrade amount".text = "Upgrade Interest amount!\nincreases by 0.1 X\nCurrently " + str(float(interestamount)) + "X balance\nCost: $" + str(round(amountcost*100)/100)
		tadej()
		_broke()
		


func _on_upgrade_chance_pressed() -> void:
	$AudioStreamPlayer.play(0.07)
	if money >= chancecost:
		money -= chancecost
		interestchance += 2
		chancecost *= 1.2
		$"upgrade chance".text = "Upgrade Interest chance!\nChance + 2%\nCurrent Chance is " + str(interestchance) + "%\nCost: $" + str(round(chancecost*100)/100) 
		_broke()
		tadej()
 
func interestcalc():
	var rand
	var beforebalance
	beforebalance = balance
	$interest.text = ""
	if balance >= 0 and nocheatamount >= ((money+balance)*0.1):
		rand = int(randi_range(0,100))
		if rand <= int(interestchance):
			balance += (float(beforebalance)*interestamount)
			if beforebalance+((float(beforebalance)*interestamount)) > maxbal:
				balance = maxbal
				$interest.text = "You earned $" + str(round((maxbal-beforebalance)*100)/100) + " in interest."
				fade_label2()
			else:
				$interest.text = "You earned $" + str(round(float(beforebalance)*interestamount*100)/100) + " in interest."
				fade_label2()
	$balance.text = str(round(balance*100)/100)

var visabel:bool = true
func _on_upgrade_toggle_pressed() -> void:
	visableupgrade()
	$AudioStreamPlayer.play(0.07)

func visableupgrade():
	if visabel == true:
		visabel = false
		$"upgrade amount".hide()
		$"upgrade chance".hide()
		$increaseodds.hide()
		$upgradebackground.hide()
	else:
		visabel = true
		$"upgrade amount".show()
		$"upgrade chance".show()
		$increaseodds.show()
		$upgradebackground.show()


func _on_add_10_pressed() -> void:
	var bal = balance
	var mon = money
	$AudioStreamPlayer.play(0.07)
	gambleamount = (0.1*(bal + mon))
	if (bal + mon)<0:
		gambleamount = (0.1*money)
	if (0.1*(bal+mon)) > mon:
		balance -= ((0.1*(bal + mon))-mon)
		money += ((0.1*(bal + mon))-mon)
	if  gambleamount > money:
		gambleamount = money
