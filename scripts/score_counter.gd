extends Node
@onready var score_label: Label = %ScoreLabel

var score = 0

func add_score():
	score += 1
	score_label.text = "Score : " + str(score)
	
	if score_label.text == "Score : 25":
		score_label.text = "Congratulations, you collected all the coins."
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_file("res://scenes/credits.tscn")
