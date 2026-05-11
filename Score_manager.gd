extends Node

var score: int = 0

signal score_changed(new_score)

func add_points(amount: int):
	score += amount
	emit_signal("score_changed", score)

func reset_score():
	score = 0
	emit_signal("score_changed", score)
