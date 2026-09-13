extends Node

var score := 0
var level_score := 0
var current_level := 1

func reset_level_score():
	score -= level_score
	level_score = 0
