extends Node


const presents_scene = preload("res://scenes/presents.tscn")
const SPACING = 450.0
const SPAWN_AHEAD = 1500.0

const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_present_x = 900.0
var present_list = []

var score = 0
var game_over = false
var can_restart = false

@onready var player = $player/Player
@onready var borders = $borders
@onready var score_label = $UI/ScoreLabel
@onready var message_label = $UI/MessageLabel


func _ready() -> void:
	player.died.connect(_on_player_died)
	
func _process(delta: float) -> void:
	borders.position.x = player.position.x
	
	if player.started and not game_over:
		message_label.hide()

	while next_present_x < player.position.x + SPAWN_AHEAD:
		spawn_presents(next_present_x)
		next_present_x += SPACING


	if present_list.size() > 0 and present_list[0].position.x < player.position.x - 1000.0:
		present_list.pop_front().queue_free()
		
	if can_restart and Input.is_action_just_pressed("jump"):
		get_tree().reload_current_scene()

func spawn_presents(x: float) -> void:
	var presents = presents_scene.instantiate()
	presents.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	add_child(presents)
	presents.scored.connect(_on_scored)
	present_list.append(presents)
	
func _on_scored() -> void:
	score += 1
	score_label.text = str(score)

func _on_player_died() -> void:
	game_over = true
	message_label.text = "oh no, the reindeer are not impressed :(\npress space to try again"
	message_label.show()
	await get_tree().create_timer(0.5).timeout
	can_restart = true
