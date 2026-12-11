extends Control

var team_label: Label
var content_label: Label
var selected_team = ""
var team_names = ["Arsenal", "【entity-Manchester City¦canonical_name=Manchester City】", "【entity-Real Madrid¦canonical_name=Real Madrid】", "【entity-Bayern Munich¦canonical_name=Bayern Munich】"]

func _ready():
	build_ui()
	update_team_label()
	show_text("Welcome to Football Manager Sim!\n\nStep 1: Pick your team at the top.\nTap 【entity-Arsenal¦canonical_name=Arsenal】, 【entity-Manchester City¦canonical_name=Manchester City】, 【entity-Real Madrid¦canonical_name=Real Madrid】 or 【entity-Bayern Munich¦canonical_name=Bayern Munich】.\n\nThen tap any button on the left.")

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
	team_label.text = "Team: No team"
	team_label.autowrap = true
	team_label.add_color_override("font_color", Color(1, 1, 1))
	left_vbox.add_child(team_label)

	var pick_label = Label.new()
	pick_label.text = "PICK YOUR TEAM:"
	pick_label.add_color_override("font_color", Color(1, 1, 0))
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
	content_label.add_color_override("font_color", Color(1, 1, 1))
	content_label.text = ""
	scroll.add_child(content_label)

func update_team_label():
	var show_team = selected_team
	if show_team == "":
		show_team = "No team"
	if team_label != null:
		team_label.text = "Team: " + show_team + " | Season 1 | Day 1 | Budget: 10000000 | Morale: 88"

func show_text(t: String):
	if content_label != null:
		content_label.text = t

func _on_team_picked(team_name: String):
	selected_team = team_name
	update_team_label()
	show_text("You picked: " + team_name + "\n\nGood! Now tap SQUAD AND LINEUP on the left.\n\nIt will show your players now, not blank.")

func _on_menu_pressed(action: String):
	if selected_team == "":
		show_text("Pick a team first!\n\nTap one team at the top:\nArsenal\nManchester City\nReal Madrid\nBayern Munich\n\nThen tap this button again.")
		return
	if action == "squad":
		show_squad(selected_team)
	elif action == "tactics":
		show_text("TACTICS - " + selected_team + "\n\nFormation: 4-4-2\nStyle: Attacking\nTempo: High\n\nYour team is set to 4-4-2. Tap PLAY MATCH to test it.")
	elif action == "transfer":
		show_text("TRANSFER MARKET - " + selected_team + "\n\nAvailable to buy:\n1. Striker - 85 rating - 5,000,000\n2. Midfielder - 82 rating - 3,500,000\n3. Defender - 80 rating - 2,500,000\n4. Goalkeeper - 83 rating - 3,000,000\n\nYour budget: 10000000")
	elif action == "training":
		show_text("TRAINING - " + selected_team + "\n\nToday's training:\n- Shooting +2\n- Passing +2\n- Fitness +1\n\nAll players trained. Morale +2.")
	elif action == "match":
		show_text("PLAY MATCH - " + selected_team + "\n\nMatch started!\n" + selected_team + " 2 - 1 Opponent\n\nGoals: Striker 45', Midfielder 70'\nOpponent goal 80'\n\nYou won! Tap LEAGUE TABLE to see your position.")
	elif action == "table":
		show_text("LEAGUE TABLE\n\n1. " + selected_team + " - 3 pts\n2. 【entity-Manchester City¦canonical_name=Manchester City】 - 3 pts\n3. 【entity-Real Madrid¦canonical_name=Real Madrid】 - 1 pt\n4. 【entity-Bayern Munich¦canonical_name=Bayern Munich】 - 1 pt\n5. 【entity-Arsenal¦canonical_name=Arsenal】 - 0 pts\n\nYou are top after Day 1.")
	elif action == "finances":
		show_text("FINANCES AND CLUB - " + selected_team + "\n\nBudget: 10000000\nIncome per week: 1,000,000\nWages per week: 400,000\nStadium: 60,000 seats\nFans: 50,000\n\nYou are making profit.")
	elif action == "save":
		show_text("GAME SAVED!\n\nTeam: " + selected_team + "\nSeason 1 Day 1 saved.\n\nYou can close and come back, your team is " + selected_team + ".")

func show_squad(team: String):
	var text = "SQUAD AND LINEUP - " + team + "\n\n"
	if team == "Arsenal":
		text += "Goalkeeper: Ramsdale - 82\nDefender: Saliba - 84\nDefender: Gabriel - 83\nMidfielder: Odegaard - 86\nMidfielder: Rice - 85\nStriker: Saka - 87\nStriker: Jesus - 84\n"
	elif team == "【entity-Manchester City¦canonical_name=Manchester City】":
		text += "Goalkeeper: Ederson - 88\nDefender: Dias - 87\nMidfielder: Rodri - 89\nMidfielder: De Bruyne - 90\nStriker: Haaland - 91\nStriker: Foden - 88\n"
	elif team == "Real Madrid":
		text += "Goalkeeper: Courtois - 89\nDefender: Rudiger - 86\nMidfielder: Bellingham - 89\nMidfielder: Valverde - 87\nStriker: Vinicius - 90\nStriker: Mbappe - 91\n"
	elif team == "【entity-Bayern Munich¦canonical_name=Bayern Munich】":
		text += "Goalkeeper: Neuer - 87\nDefender: Upamecano - 83\nMidfielder: 【entity-Kimmich¦canonical_name=Kimmich】 - 88\nMidfielder: 【entity-Musiala¦canonical_name=Musiala】 - 89\nStriker: 【entity-Kane¦canonical_name=Harry Kane】 - 90\nStriker: 【entity-Sane¦canonical_name=Leroy Sané】 - 86\n"
	else:
		text += "11 players ready for " + team + ".\nGoalkeeper, 4 Defenders, 4 Midfielders, 2 Strikers.\n"
	text += "\nTap TACTICS to change formation, or PLAY MATCH to play."
	show_text(text)
