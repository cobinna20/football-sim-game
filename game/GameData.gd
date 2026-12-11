extends Node

var teams = []
var selected_team_index = 0
var budget = 50000000
var day = 1
var season = 1
var morale = 70

func _ready():
	load_teams()

func load_teams():
	var file = File.new()
	if file.file_exists("res://data/teams.json"):
		file.open("res://data/teams.json", File.READ)
		var text = file.get_as_text()
		file.close()
		var parsed = JSON.parse(text)
		if parsed.error == OK:
			teams = parsed.result["teams"]
			if teams.size() > 0:
				selected_team_index = 0
		else:
			print("JSON error in teams.json")
	else:
		print("teams.json not found")

func get_team_names():
	var names = []
	for team in teams:
		names.append(team["name"])
	return names

func get_selected_team():
	if teams.size() == 0:
		return {}
	return teams[selected_team_index]

func select_team(index):
	if index >= 0 and index < teams.size():
		selected_team_index = index

func get_team_rating(team):
	if team.has("players") == false:
		return 0
	var total = 0
	for p in team["players"]:
		total += int(p["rating"])
	if team["players"].size() == 0:
		return 0
	return total / team["players"].size()

func get_all_players():
	var all_players = []
	for team in teams:
		for p in team["players"]:
			var copy = p.duplicate()
			copy["team"] = team["name"]
			all_players.append(copy)
	return all_players

func train_team(amount):
	var team = get_selected_team()
	if team.empty():
		return
	for p in team["players"]:
		p["rating"] = clamp(int(p["rating"]) + amount, 60, 99)
		p["fitness"] = clamp(int(p["fitness"]) - 5, 40, 99)
	morale = clamp(morale + 2, 40, 99)
