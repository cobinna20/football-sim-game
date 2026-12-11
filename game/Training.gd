extends Control

onready var info_label = $InfoLabel
onready var btn_fitness = $BtnFitness
onready var btn_shooting = $BtnShooting
onready var btn_defending = $BtnDefending
onready var btn_rest = $BtnRest
onready var result_label = $ResultLabel
onready var btn_back = $BtnBack

func _ready():
	btn_fitness.connect("pressed", self, "_on_Fitness_pressed")
	btn_shooting.connect("pressed", self, "_on_Shooting_pressed")
	btn_defending.connect("pressed", self, "_on_Defending_pressed")
	btn_rest.connect("pressed", self, "_on_Rest_pressed")
	btn_back.connect("pressed", self, "_on_Back_pressed")
	update_info()

func get_avg_fitness(team):
	var total = 0
	for p in team["players"]:
		total += int(p["fitness"])
	if team["players"].size() == 0:
		return 0
	return total / team["players"].size()

func update_info():
	var team = GameData.get_selected_team()
	if team.empty():
		info_label.text = "No team found."
		return
	var rating = GameData.get_team_rating(team)
	var avg_fit = get_avg_fitness(team)
	info_label.text = "Team: " + str(team["name"]) + " | Rating: " + str(rating) + " | Avg Fitness: " + str(avg_fit) + " | Morale: " + str(GameData.morale)

func _on_Fitness_pressed():
	var team = GameData.get_selected_team()
	if team.empty():
		return
	for p in team["players"]:
		p["fitness"] = clamp(int(p["fitness"]) + 10, 30, 99)
		p["morale"] = clamp(int(p["morale"]) + 1, 40, 99)
	GameData.morale = clamp(GameData.morale + 1, 40, 99)
	result_label.text = "FITNESS DONE: Fitness +10 for all players. Morale +1."
	update_info()

func _on_Shooting_pressed():
	var team = GameData.get_selected_team()
	if team.empty():
		return
	for p in team["players"]:
		if str(p["pos"]) == "FW" or str(p["pos"]) == "MF":
			p["rating"] = clamp(int(p["rating"]) + 1, 50, 99)
		p["fitness"] = clamp(int(p["fitness"]) - 5, 30, 99)
	GameData.morale = clamp(GameData.morale + 2, 40, 99)
	result_label.text = "SHOOTING DONE: Forwards and Midfielders +1 Rating. Fitness -5."
	update_info()

func _on_Defending_pressed():
	var team = GameData.get_selected_team()
	if team.empty():
		return
	for p in team["players"]:
		if str(p["pos"]) == "DF" or str(p["pos"]) == "GK":
			p["rating"] = clamp(int(p["rating"]) + 1, 50, 99)
		p["fitness"] = clamp(int(p["fitness"]) - 5, 30, 99)
	GameData.morale = clamp(GameData.morale + 2, 40, 99)
	result_label.text = "DEFENDING DONE: Defenders and Keepers +1 Rating. Fitness -5."
	update_info()

func _on_Rest_pressed():
	var team = GameData.get_selected_team()
	if team.empty():
		return
	for p in team["players"]:
		p["fitness"] = clamp(int(p["fitness"]) + 15, 30, 99)
		p["morale"] = clamp(int(p["morale"]) + 2, 40, 99)
	GameData.morale = clamp(GameData.morale + 3, 40, 99)
	result_label.text = "REST DONE: Fitness +15 for all players. Morale +3."
	update_info()

func _on_Back_pressed():
	get_tree().change_scene("res://Main.tscn")
