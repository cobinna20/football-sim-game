extends Control

onready var team_label = $TeamLabel
onready var player_list = $PlayerList
onready var btn_next_team = $BtnNextTeam
onready var btn_train = $BtnTrain
onready var btn_back = $BtnBack

func _ready():
	btn_next_team.connect("pressed", self, "_on_NextTeam_pressed")
	btn_train.connect("pressed", self, "_on_Train_pressed")
	btn_back.connect("pressed", self, "_on_Back_pressed")
	show_team()

func show_team():
	var team = GameData.get_selected_team()
	if team.empty():
		team_label.text = "No team found. Check teams.json"
		return
	var rating = GameData.get_team_rating(team)
	team_label.text = "Team: " + str(team["name"]) + " | " + str(team["league"]) + " | Rating: " + str(rating)
	player_list.clear()
	for p in team["players"]:
		var line = str(p["name"]) + " | " + str(p["pos"]) + " | Rating " + str(p["rating"]) + " | Fitness " + str(p["fitness"]) + " | Morale " + str(p["morale"])
		player_list.add_item(line)

func _on_NextTeam_pressed():
	var next = GameData.selected_team_index + 1
	if next >= GameData.teams.size():
		next = 0
	GameData.select_team(next)
	show_team()

func _on_Train_pressed():
	GameData.train_team(1)
	show_team()
	team_label.text += " | TRAINED +1"

func _on_Back_pressed():
	get_tree().change_scene("res://Main.tscn")
