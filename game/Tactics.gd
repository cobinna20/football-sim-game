extends Control

onready var info_label = $InfoLabel
onready var formation_label = $FormationLabel
onready var btn_formation = $BtnFormation
onready var style_label = $StyleLabel
onready var btn_style = $BtnStyle
onready var mentality_label = $MentalityLabel
onready var btn_mentality = $BtnMentality
onready var result_label = $ResultLabel
onready var btn_back = $BtnBack

var formations = ["4-3-3", "4-4-2", "3-5-2", "4-2-3-1", "5-3-2"]
var styles = ["Balanced", "Possession", "Counter Attack", "High Press", "Long Ball"]
var mentalities = ["Normal", "Attacking", "Defensive", "Very Attacking", "Park the Bus"]

var formation_index = 0
var style_index = 0
var mentality_index = 0

func _ready():
	btn_formation.connect("pressed", self, "_on_Formation_pressed")
	btn_style.connect("pressed", self, "_on_Style_pressed")
	btn_mentality.connect("pressed", self, "_on_Mentality_pressed")
	btn_back.connect("pressed", self, "_on_Back_pressed")
	var team = GameData.get_selected_team()
	if team.empty() == false:
		info_label.text = "Team: " + str(team["name"]) + " | Change your tactics"
	update_labels()

func update_labels():
	formation_label.text = "FORMATION: " + formations[formation_index]
	style_label.text = "STYLE: " + styles[style_index]
	mentality_label.text = "MENTALITY: " + mentalities[mentality_index]

func _on_Formation_pressed():
	formation_index += 1
	if formation_index >= formations.size():
		formation_index = 0
	update_labels()
	result_label.text = "FORMATION CHANGED: Now " + formations[formation_index] + ". Your team will play like this in the next match."

func _on_Style_pressed():
	style_index += 1
	if style_index >= styles.size():
		style_index = 0
	update_labels()
	result_label.text = "STYLE CHANGED: Now " + styles[style_index] + "."

func _on_Mentality_pressed():
	mentality_index += 1
	if mentality_index >= mentalities.size():
		mentality_index = 0
	update_labels()
	result_label.text = "MENTALITY CHANGED: Now " + mentalities[mentality_index] + "."

func _on_Back_pressed():
	get_tree().change_scene("res://Main.tscn")
