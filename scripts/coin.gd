extends Area2D

@onready var score_counter: Node = %ScoreCounter
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body):
	score_counter.add_score()
	animation_player.play("pickup")
