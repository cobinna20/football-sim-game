extends Control

var day = 1
var season = 1
var budget = 50000000
var morale = 70

onready var info_label = $InfoLabel
onready var btn_continue = $Scroll/MenuBox/BtnContinue
onready var btn_squad = $Scroll/MenuBox/BtnSquad
onready var btn_tactics = $Scroll/MenuBox/BtnTactics
onready var btn_transfer = $Scroll/MenuBox/BtnTransfer
onready var btn_training = $Scroll/MenuBox/BtnTraining
onready var btn_match = $Scroll/MenuBox/BtnMatch
onready var btn_table = $Scroll/MenuBox/BtnTable
onready var btn_finances = $Scroll/MenuBox/BtnFinances
onready var btn_save = $Scroll/MenuBox/BtnSave

func _ready():
	randomize()
	btn_continue.connect("pressed", self, "_on_Continue_pressed")
	btn_squad.connect("pressed", self, "_on_Squad_pressed")
	btn_tactics.connect("pressed", self, "_on_Tactics_pressed")
	btn_transfer.connect("pressed", self, "_on_Transfer_pressed")
	btn_training.connect("pressed", self, "_on_Training_pressed")
	btn_match.connect("pressed", self, "_on_Match_pressed")
	btn_table.connect("pressed", self, "_on_Table_pressed")
	btn_finances.connect("pressed", self, "_on_Finances_pressed")
	btn_save.connect("pressed", self, "_on_Save_pressed")
	update_info()

func update_info():
	info_label.text = "Season " + str(season) + " | Day " + str(day) + " | Budget: $" + str(budget) + " | Morale: " + str(morale)

func _on_Continue_pressed():
	day += 1
	if day > 365:
		day = 1
		season += 1
		budget += 10000000
	morale = clamp(morale + randi() % 5 - 2, 40, 99)
	update_info()

func _on_Squad_pressed():
	info_label.text = "SQUAD: Squad screen comes in File 4. Morale is " + str(morale)

func _on_Tactics_pressed():
	info_label.text = "TACTICS: You use 4-3-3, Attacking, High Press. Change it in File 5."

func _on_Transfer_pressed():
	info_label.text = "TRANSFER: Market opens in File 6. Budget is $" + str(budget)

func _on_Training_pressed():
	morale = clamp(morale + 3, 40, 99)
	info_label.text = "TRAINING DONE: Morale +3. Now morale is " + str(morale)
	update_info()

func _on_Match_pressed():
	info_label.text = "MATCH: Match sim comes in File 7. Get ready."

func _on_Table_pressed():
	info_label.text = "TABLE: League table comes in File 8. Season " + str(season) + ", Day " + str(day)

func _on_Finances_pressed():
	info_label.text = "FINANCES: Budget is $" + str(budget) + ". Morale is " + str(morale)

func _on_Save_pressed():
	var data = {"day": day, "season": season, "budget": budget, "morale": morale}
	var file = File.new()
	file.open("user://save.json", File.WRITE)
	file.store_string(to_json(data))
	file.close()
	info_label.text = "GAME SAVED: Season " + str(season) + ", Day " + str(day)
