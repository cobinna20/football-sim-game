extends Control

onready var info_label = $InfoLabel
onready var wage_label = $WageLabel
onready var income_label = $IncomeLabel
onready var btn_sponsor = $BtnSponsor
onready var btn_pay_wages = $BtnPayWages
onready var btn_stadium = $BtnStadium
onready var result_label = $ResultLabel
onready var btn_back = $BtnBack

var stadium_level = 1

func _ready():
	btn_sponsor.connect("pressed", self, "_on_Sponsor_pressed")
	btn_pay_wages.connect("pressed", self, "_on_PayWages_pressed")
	btn_stadium.connect("pressed", self, "_on_Stadium_pressed")
	btn_back.connect("pressed", self, "_on_Back_pressed")
	update_info()

func get_wage_bill():
	var team = GameData.get_selected_team()
	if team.empty():
		return 0
	var total = 0
	for p in team["players"]:
		total += int(p["wage"])
	return total

func update_info():
	var team = GameData.get_selected_team()
	var team_name = "No Team"
	if team.empty() == false:
		team_name = str(team["name"])
	var wage = get_wage_bill()
	info_label.text = "Team: " + team_name + " | Budget: $" + str(GameData.budget) + " | Morale: " + str(GameData.morale)
	wage_label.text = "Wage Bill: $" + str(wage) + " per week | Stadium Level: " + str(stadium_level)
	income_label.text = "Income: Sponsor $2,000,000 | Match Win $1,000,000 | Season Bonus $10,000,000"

func _on_Sponsor_pressed():
	GameData.budget += 2000000
	GameData.morale = clamp(GameData.morale + 1, 40, 99)
	result_label.text = "SPONSOR PAID: +$2,000,000. Budget is now $" + str(GameData.budget)
	update_info()

func _on_PayWages_pressed():
	var wage = get_wage_bill()
	if GameData.budget < wage:
		result_label.text = "Not enough money to pay wages. You need $" + str(wage) + " but you have $" + str(GameData.budget) + ". Collect Sponsor first."
		return
	GameData.budget -= wage
	GameData.morale = clamp(GameData.morale + 2, 40, 99)
	result_label.text = "WAGES PAID: -$" + str(wage) + ". Budget left: $" + str(GameData.budget) + ". Morale +2."
	update_info()

func _on_Stadium_pressed():
	if GameData.budget < 5000000:
		result_label.text = "Not enough money. Stadium costs $5,000,000 but you have $" + str(GameData.budget)
		return
	GameData.budget -= 5000000
	stadium_level += 1
	GameData.morale = clamp(GameData.morale + 5, 40, 99)
	GameData.budget += 1000000
	result_label.text = "STADIUM UPGRADED: Level " + str(stadium_level) + ". Morale +5. You got $1,000,000 bonus back."
	update_info()

func _on_Back_pressed():
	get_tree().change_scene("res://Main.tscn")
