extends Control

onready var info_label = $InfoLabel
onready var player_list = $PlayerList
onready var btn_buy = $BtnBuy
onready var btn_back = $BtnBack
onready var result_label = $ResultLabel

var market_players = []
var selected_index = -1

func _ready():
	player_list.connect("item_selected", self, "_on_PlayerList_item_selected")
	btn_buy.connect("pressed", self, "_on_Buy_pressed")
	btn_back.connect("pressed", self, "_on_Back_pressed")
	load_market()

func load_market():
	var my_team = GameData.get_selected_team()
	var my_name = ""
	if my_team.empty() == false:
		my_name = str(my_team["name"])
	info_label.text = "Your Team: " + my_name + " | Budget: $" + str(GameData.budget)
	market_players.clear()
	player_list.clear()
	selected_index = -1
	var all_players = GameData.get_all_players()
	for p in all_players:
		if str(p["team"]) != my_name:
			market_players.append(p)
	for p in market_players:
		var line = str(p["name"]) + " | " + str(p["team"]) + " | " + str(p["pos"]) + " | Rating " + str(p["rating"]) + " | Price $" + str(p["value"])
		player_list.add_item(line)
	result_label.text = "Select a player to buy. " + str(market_players.size()) + " players in market."

func _on_PlayerList_item_selected(index):
	selected_index = index
	if selected_index >= 0 and selected_index < market_players.size():
		var p = market_players[selected_index]
		result_label.text = "Selected: " + str(p["name"]) + " from " + str(p["team"]) + " - Price $" + str(p["value"]) + " - Tap BUY"

func _on_Buy_pressed():
	if selected_index < 0 or selected_index >= market_players.size():
		result_label.text = "Please tap a player first, then tap BUY."
		return
	var p = market_players[selected_index]
	var price = int(p["value"])
	if GameData.budget < price:
		result_label.text = "Not enough money. You need $" + str(price) + " but you have $" + str(GameData.budget)
		return
	var my_team = GameData.get_selected_team()
	if my_team.empty():
		result_label.text = "No team selected."
		return
	# Remove player from old team
	for team in GameData.teams:
		if str(team["name"]) == str(p["team"]):
			for i in range(team["players"].size()):
				if str(team["players"][i]["name"]) == str(p["name"]):
					team["players"].remove(i)
					break
			break
	# Add clean copy to my team
	var new_player = {"name": p["name"], "pos": p["pos"], "rating": p["rating"], "age": p["age"], "wage": p["wage"], "value": p["value"], "fitness": p["fitness"], "morale": 75}
	my_team["players"].append(new_player)
	GameData.budget -= price
	GameData.morale = clamp(GameData.morale + 2, 40, 99)
	result_label.text = "BOUGHT: " + str(p["name"]) + " joins your team. Budget left: $" + str(GameData.budget)
	load_market()

func _on_Back_pressed():
	get_tree().change_scene("res://Main.tscn")
