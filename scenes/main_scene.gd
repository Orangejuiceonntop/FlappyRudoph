extends Node


const presents_scene = preload("res://scenes/presents.tscn")
const SPACING = 450.0
const SPAWN_AHEAD = 1500.0

const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_present_x = 900.0
var present_list = []

@onready var player = $player/Player
@onready var borders = $borders


func _process(delta: float) -> void:
	borders.position.x = player.position.x

	while next_present_x < player.position.x + SPAWN_AHEAD:
		spawn_presents(next_present_x)
		next_present_x += SPACING


	if present_list.size() > 0 and present_list[0].position.x < player.position.x - 1000.0:
		present_list.pop_front().queue_free()

func spawn_presents(x: float) -> void:
	var presents = presents_scene.instantiate()
	presents.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	add_child(presents)
	present_list.append(presents)
