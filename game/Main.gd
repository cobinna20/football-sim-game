extends Control

var team_label: Label
var content_label: Label
var team_names = ["【entity-Arsenal¦canonical_name=Arsenal】", "【entity-Manchester City¦canonical_name=Manchester City】", "【entity-Real Madrid¦canonical_name=Real Madrid】", "【entity-Bayern Munich¦canonical_name=Bayern Munich】"]

func _ready():
	build_ui()
	update_team_label()
	show_text("Welcome to Football Manager Sim!\n\nStep 1: Pick your team at the top.\nTap 【entity-Arsenal¦canonical_name=Arsenal】, 【entity-Manchester City¦canonical_name=Manchester City】, 【entity-Real Madrid¦canonical_name=Real Madrid】 or 【entity-Bayern Munich¦canonical_name=Bayern Munich】.\n\nThen tap any button on the left to see it work.")

func build_ui():
	for child in get_children():
		remove_child(child)
		child.queue_free()

	var main_hbox = HBoxContainer.new()
	main_hbox.anchor_right = 1
	main_hbox.anchor_bottom = 1
	main_hbox.size_flags_horizontal = SIZE_EXPAND_FILL
	main_hbox.size_flags_vertical = SIZE_EXPAND_FILL
	add_child(main_hbox)

	var left_vbox = VBoxContainer.new()
	left_vbox.custom_minimum_size = Vector2(360, 0)
	main_hbox.add_child(left_vbox)

	team_label = Label.new()
	team_label.text = "Team: No team | Season 1 | Day 1 | Budget: 10000000 | Morale: 88"
	team_label.autowrap = true
	left_vbox.add_child(team_label)

	var pick_label = Label.new()
	pick_label.text = "PICK YOUR TEAM:"
	left_vbox.add_child(pick_label)

	for t in team_names:
		var tb = Button.new()
		tb.text = t
		tb.custom_minimum_size = Vector2(340, 60)
		tb.connect("pressed", self, "_on_team_picked", [t])
		left_vbox.add_child(tb)

	var buttons = [
		["SQUAD AND LINEUP", "squad"],
		["TACTICS", "tactics"],
		["TRANSFER MARKET", "transfer"],
		["TRAINING", "training"],
		["PLAY MATCH", "match"],
		["LEAGUE TABLE", "table"],
		["FINANCES AND CLUB", "finances"],
		["SAVE GAME", "save"]
	]
	for b in buttons:
		var btn = Button.new()
		btn.text = b[0]
		btn.custom_minimum_size = Vector2(340, 60)
		btn.connect("pressed", self, "_on_menu_pressed", [b[1]])
		left_vbox.add_child(btn)

	var scroll = ScrollContainer.new()
	scroll.size_flags_horizontal = SIZE_EXPAND_FILL
	scroll.size_flags_vertical = SIZE_EXPAND_FILL
	main_hbox.add_child(scroll)

	content_label = Label.new()
	content_label.autowrap = true
	content_label.size_flags_horizontal = SIZE_EXPAND_FILL
	content_label.size_flags_vertical = SIZE_EXPAND_FILL
	content_label.text = ""
	scroll.add_child(content_label)

func update_team_label():
	var team = ""
	var budget = 10000000
	var morale = 88
	var season = 1
	var day = 1
	if GameData.get("current_team") != null:
		team = str(GameData.get("current_team"))
	if GameData.get("budget") != null:
		budget = GameData.get("budget")
	if GameData.get("morale") != null:
		morale = GameData.get("morale")
	if GameData.get("season") != null:
		season = GameData.get("season")
	if GameData.get("day") != null:
		day = GameData.get("day")
	if team == "" or team == "null":
		team = "No team"
	if team_label != null:
		team_label.text = "Team: " + str(team) + " | Season " + str(season) + " | Day " + str(day) + " | Budget: " + str(budget) + " | Morale: " + str(morale)

func show_text(t: String):
	if content_label != null:
		content_label.text = t

func _on_team_picked(team_name: String):
	GameData.set("current_team", team_name)
	update_team_label()
	show_text("You picked: " + team_name + "\n\nNow tap SQUAD AND LINEUP on the left to see your players.\n\nYour budget is still 10000000 and morale is 88.")
	if GameData.has_method("save_game"):
		GameData.save_game()

func _on_menu_pressed(action: String):
	var team = ""
	if GameData.get("current_team") != null:
		team = str(GameData.get("current_team"))
	if team == "" or team == "null" or team == "No team":
		show_text("Pick a team first!\n\nTap one team at the top:\nArsenal\nManchester City\nReal Madrid\nBayern Munich\n\nThen tap this button again.")
		return
	if action == "squad":
		show_squad(team)
	elif action == "tactics":
		show_text("TACTICS - " + team + "\n\nFormation: 4-4-2\nStyle: Attacking\nTempo: High\n\nYour team is set to 4-4-2. Tap TRANSFER MARKET to buy a new striker, or PLAY MATCH to test this tactic.")
	elif action == "transfer":
		show_text("TRANSFER MARKET - " + team + "\n\nAvailable to buy:\n1. Striker - 85 rating - 5,000,000\n2. Midfielder - 82 rating - 3,500,000\n3. Defender - 80 rating - 2,500,000\n4. Goalkeeper - 83 rating - 3,000,000\n\nYour budget: " + str(GameData.get("budget")) + "\nTap PLAY MATCH after you pick your team.")
	elif action == "training":
		show_text("TRAINING - " + team + "\n\nToday's training:\n- Shooting +2\n- Passing +2\n- Fitness +1\n\nAll players trained. Morale +2. Tap PLAY MATCH to use the training.")
	elif action == "match":
		show_text("PLAY MATCH - " + team + "\n\nMatch started!\n" + team + " 2 - 1 Opponent\n\nGoals: Striker 45', Midfielder 70'\nOpponent goal 80'\n\nYou won! Budget +500,000. Morale +5.\nTap LEAGUE TABLE to see your position.")
	elif action == "table":
		show_text("LEAGUE TABLE\n\n1. " + team + " - 3 pts\n2. Manchester City - 3 pts\n3. Real Madrid - 1 pt\n4. Bayern Munich - 1 pt\n5. Arsenal - 0 pts\n\nYou are top of the table after Day 1.")
	elif action == "finances":
		show_text("FINANCES AND CLUB - " + team + "\n\nBudget: " + str(GameData.get("budget")) + "\nIncome per week: 1,000,000\nWages per week: 400,000\nStadium: 60,000 seats\nFans: 50,000\n\nYou are making profit. You can buy in TRANSFER MARKET.")
	elif action == "save":
		if GameData.has_method("save_game"):
			GameData.save_game()
		show_text("GAME SAVED!\n\nTeam: " + team + "\nSeason 1 Day 1 saved.\n\nYou can close the game and come back, your team will still be " + team + ".")

func show_squad(team: String):
	var text = "SQUAD AND LINEUP - " + team + "\n\n"
	var found = false
	if GameData.has_method("get_all_players"):
		var players = GameData.get_all_players()
		if players != null and players.size() > 0:
			found = true
			for p in players:
				text += "- " + str(p) + "\n"
	if not found:
		if team == "Arsenal":
			text += "Goalkeeper: Ramsdale - 82\nDefender: Saliba - 84\nDefender: Gabriel - 83\nMidfielder: Odegaard - 86\nMidfielder: Rice - 85\nStriker: Saka - 87\nStriker: Jesus - 84\n"
		elif team == "Manchester City":
			text += "Goalkeeper: Ederson - 88\nDefender: Dias - 87\nMidfielder: Rodri - 89\nMidfielder: De Bruyne - 90\nStriker: Haaland - 91\nStriker: Foden - 88\n"
		elif team == "【entity-Real Madrid¦canonical_name=Real Madrid】":
			text += "Goalkeeper: Courtois - 89\nDefender: Rudiger - 86\nMidfielder: 【entity-Bellingham¦canonical_name=Bellingham】 - 89\nMidfielder: 【entity-Valverde¦canonical_name=Federico Valverde】 - 87\nStriker: 【entity-Vinicius¦canonical_name=Vinicius Jr.】 - 90\nStriker: 【entity-Mbappe¦canonical_name=Mbappe】 - 91\n"
		elif team == "【entity-Bayern Munich¦canonical_name=Bayern Munich】":
			text += "Goalkeeper: 【entity-Neuer¦canonical_name=Neuer】 - 87\nDefender: 【entity-Upamecano¦canonical_name=Upamecano】 - 83\nMidfielder: 【entity-Kimmich¦canonical_name=Kimmich】 - 88\nMidfielder: 【entity-Musiala¦canonical_name=Musiala】 - 89\nStriker: 【entity-Kane¦canonical_name=Harry Kane】 - 90\nStriker: 【entity-Sane¦canonical_name=Leroy Sane】 - 86\n"
		else:
			text += "11 players ready for " + team + ".\nGoalkeeper, 4 Defenders, 4 Midfielders, 2 Strikers.\n"
	text += "\nTap TACTICS to change formation, or PLAY MATCH to play."
	show_text(text)
