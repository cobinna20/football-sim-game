extends Control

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
	var team = GameData.get_selected_team()
	var team_name = "No Team"
	if team.empty() == false:
		team_name = str(team["name"])
	info_label.text = "Team: " + team_name + " | Season " + str(GameData.season) + " | Day " + str(GameData.day) + " | Budget: $" + str(GameData.budget) + " | Morale: " + str(GameData.morale)

func _on_Continue_pressed():
	GameData.day += 1
	if GameData.day > 365:
		GameData.day = 1
		GameData.season += 1
		GameData.budget += 10000000
	GameData.morale = clamp(GameData.morale + randi() % 5 - 2, 40, 99)
	update_info()

func _on_Squad_pressed():
	get_tree().change_scene("res://Squad.tscn")

func _on_Tactics_pressed():
	info_label.text = "TACTICS: Tactics screen comes in next file. Team is " + str(GameData.get_selected_team()["name"])

func _on_Transfer_pressed():
	info_label.text = "TRANSFER: Transfer screen comes in next file. Budget is $" + str(GameData.budget)

func _on_Training_pressed():
	GameData.train_team(1)
	info_label.text = "TRAINING DONE: Rating +1, Fitness -5. Morale is now " + str(GameData.morale)
	update_info()

func _on_Match_pressed():
	info_label.text = "MATCH: Match sim comes in next file. Get ready."

func _on_Table_pressed():
	info_label.text = "TABLE: League table comes in next file. Season " + str(GameData.season) + ", Day " + str(GameData.day)

func _on_Finances_pressed():
	info_label.text = "FINANCES: Budget is $" + str(GameData.budget) + ". Morale is " + str(GameData.morale)

func _on_Save_pressed():
	var data = {"day": GameData.day, "season": GameData.season, "budget": GameData.budget, "morale": GameData.morale, "team": GameData.selected_team_index}
	var file = File.new()
	file.open("user://save.json", File.WRITE)
	file.store_string(to_json(data))
	file.close()
	info_label.text = "GAME SAVED: Season " + str(GameData.season) + ", Day " + str(GameData.day)
