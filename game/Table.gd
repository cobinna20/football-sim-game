extends Control

onready var info_label = $InfoLabel
onready var table_list = $TableList
onready var result_label = $ResultLabel
onready var btn_back = $BtnBack

func _ready():
	btn_back.connect("pressed", self, "_on_Back_pressed")
	build_table()

func sort_by_points(a, b):
	if a["points"] > b["points"]:
		return true
	return false

func build_table():
	info_label.text = "Season " + str(GameData.season) + " | Day " + str(GameData.day) + " | Points are from rating and morale"
	table_list.clear()
	var rows = []
	for team in GameData.teams:
		var rating = GameData.get_team_rating(team)
		var team_morale = 70
		if str(team["name"]) == str(GameData.get_selected_team()["name"]):
			team_morale = GameData.morale
		var points = int((rating - 60) * 2 + team_morale / 5 + GameData.day / 10)
		if points < 0:
			points = 0
		rows.append({"name": str(team["name"]), "league": str(team["league"]), "rating": rating, "points": points})
	rows.sort_custom(self, "sort_by_points")
	var pos = 1
	for r in rows:
		var mark = ""
		if r["name"] == str(GameData.get_selected_team()["name"]):
			mark = " * YOUR TEAM"
		var line = str(pos) + ". " + r["name"] + " | " + r["league"] + " | Rating " + str(r["rating"]) + " | Points " + str(r["points"]) + mark
		table_list.add_item(line)
		pos += 1
	if rows.size() > 0:
		result_label.text = "Top team: " + rows[0]["name"] + " with " + str(rows[0]["points"]) + " points."

func _on_Back_pressed():
	get_tree().change_scene("res://Main.tscn")
