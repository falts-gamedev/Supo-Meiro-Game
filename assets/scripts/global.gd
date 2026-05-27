extends Node

var player_current_level: int = 1
var player_lifes: int = 3
var stamina: int = 100:
	set(value):
		stamina = clampi(value, 0,100)
var life: int:
	set(value):
		life = clampi(value, 0,100)

signal player_damaged

var finished_intro: bool = false
