extends Control

onready var info_label = $InfoLabel
onready var match_log = $MatchLog
onready var btn_play = $BtnPlay
onready var btn_quick = $BtnQuick
onready var result_label = $ResultLabel
onready var btn_back = $BtnBack

var opponent_team = {}

func _ready():
	randomize()
	btn_play.connect("pressed", self, "_on_Play_pressed")
	btn_quick.connect("pressed", self, "_on_Quick_pressed")
	btn_back.connect("pressed", self, "_on_Back_pressed")
	pick_opponent()
	update_info()

func pick_opponent():
	var my_team = GameData.get_selected_team()
	if GameData.teams.size() < 2:
		opponent_team = {}
		return
	var next_index = GameData.selected_team_index + 1
	if next_index >= GameData.teams.size():
		next_index = 0
	opponent_team = GameData.teams[next_index]

func update_info():
	var my_team = GameData.get_selected_team()
	if my_team.empty() or opponent_team.empty():
		info_label.text = "No opponent found. Need 2 teams."
		return
	info_label.text = str(my_team["name"]) + " vs " + str(opponent_team["name"]) + " | Day " + str(GameData.day)
	result_label.text = "Tap PLAY MATCH or QUICK SIM"

func get_scorer(team):
	var candidates = []
	for p in team["players"]:
		if str(p["pos"]) == "FW" or str(p["pos"]) == "MF":
			candidates.append(p)
	if candidates.size() == 0:
		candidates = team["players"]
	return candidates[randi() % candidates.size()]

func simulate_goals(my_rating, opp_rating):
	var diff = my_rating - opp_rating
	var my_goals = 1 + randi() % 2
	var opp_goals = 1 + randi() % 2
	if diff >= 5:
		my_goals += 1
	elif diff <= -5:
		opp_goals += 1
	if diff >= 10:
		my_goals += 1
	elif diff <= -10:
		opp_goals += 1
	my_goals = clamp(my_goals + randi() % 2 - 1, 0, 5)
	opp_goals = clamp(opp_goals + randi() % 2 - 1, 0, 5)
	return [my_goals, opp_goals]

func finish_match(my_goals, opp_goals):
	var my_team = GameData.get_selected_team()
	if my_goals > opp_goals:
		GameData.budget += 1000000
		GameData.morale = clamp(GameData.morale + 5, 40, 99)
		result_label.text = "FULL TIME: WIN! " + str(my_team["name"]) + " " + str(my_goals) + " - " + str(opp_goals) + " " + str(opponent_team["name"]) + " | +$1,000,000 | Morale +5"
	elif my_goals == opp_goals:
		GameData.budget += 500000
		GameData.morale = clamp(GameData.morale + 1, 40, 99)
		result_label.text = "FULL TIME: DRAW! " + str(my_team["name"]) + " " + str(my_goals) + " - " + str(opp_goals) + " " + str(opponent_team["name"]) + " | +$500,000"
	else:
		GameData.morale = clamp(GameData.morale - 3, 40, 99)
		result_label.text = "FULL TIME: LOSS! " + str(my_team["name"]) + " " + str(my_goals) + " - " + str(opp_goals) + " " + str(opponent_team["name"]) + " | Morale -3"
	for p in my_team["players"]:
		p["fitness"] = clamp(int(p["fitness"]) - 8, 30, 99)
	GameData.day += 1
	update_info()

func _on_Play_pressed():
	var my_team = GameData.get_selected_team()
	if my_team.empty() or opponent_team.empty():
		result_label.text = "No opponent found."
		return
	match_log.clear()
	var my_rating = GameData.get_team_rating(my_team)
	var opp_rating = GameData.get_team_rating(opponent_team)
	var scores = simulate_goals(my_rating, opp_rating)
	var my_goals = scores[0]
	var opp_goals = scores[1]
	match_log.add_item("KICKOFF: " + str(my_team["name"]) + " vs " + str(opponent_team["name"]))
	match_log.add_item("Minute 12: Both teams are pressing.")
	var minutes = [23, 35, 55, 68, 80]
	var goals_left_my = my_goals
	var goals_left_opp = opp_goals
	for m in minutes:
		if goals_left_my > 0 and randi() % 2 == 0:
			var scorer = get_scorer(my_team)
			match_log.add_item("Minute " + str(m) + ": GOAL! " + str(scorer["name"]) + " scores for " + str(my_team["name"]))
			goals_left_my -= 1
		elif goals_left_opp > 0 and randi() % 2 == 0:
			var scorer = get_scorer(opponent_team)
			match_log.add_item("Minute " + str(m) + ": GOAL! " + str(scorer["name"]) + " scores for " + str(opponent_team["name"]))
			goals_left_opp -= 1
		else:
			match_log.add_item("Minute " + str(m) + ": No goal. Game is tight.")
	if goals_left_my > 0:
		for i in range(goals_left_my):
			var scorer = get_scorer(my_team)
			match_log.add_item("Minute 88: GOAL! " + str(scorer["name"]) + " scores for " + str(my_team["name"]))
	if goals_left_opp > 0:
		for i in range(goals_left_opp):
			var scorer = get_scorer(opponent_team)
			match_log.add_item("Minute 88: GOAL! " + str(scorer["name"]) + " scores for " + str(opponent_team["name"]))
	match_log.add_item("Minute 90: Full time whistle.")
	finish_match(my_goals, opp_goals)

func _on_Quick_pressed():
	var my_team = GameData.get_selected_team()
	if my_team.empty() or opponent_team.empty():
		result_label.text = "No opponent found."
		return
	match_log.clear()
	var my_rating = GameData.get_team_rating(my_team)
	var opp_rating = GameData.get_team_rating(opponent_team)
	var scores = simulate_goals(my_rating, opp_rating)
	match_log.add_item("QUICK SIM: " + str(my_team["name"]) + " " + str(scores[0]) + " - " + str(scores[1]) + " " + str(opponent_team["name"]))
	finish_match(scores[0], scores[1])

func _on_Back_pressed():
	get_tree().change_scene("res://Main.tscn")
