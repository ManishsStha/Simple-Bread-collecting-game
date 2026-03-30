extends Node2D

var fruit_count = 0
var player_in_area = false
@onready var food_counter_label: Label = $Player/Camera2D/FoodCounterLabel
@onready var player = $Player #player can be used by many node


@export var level_time: float = 25       # shows level time
var time_left: float          # Remaining time
@onready var timer_label: Label = $Player/Camera2D/TimerLabel  # Label to show countdown
var level_cleared = false                 # Tracks level is cleared


func add_fruit():
	fruit_count += 1
	$FruitSound.play()
	print("Fruit: ", fruit_count)

	# Update counter on screen
	food_counter_label.text = "Fruits: %d/9" % fruit_count

	if fruit_count >= 9:
		level_complete()
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_in_area = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_in_area = false

func _process(delta):

	if not level_cleared:
		time_left -= delta
		if time_left <= 0:
			time_left = 0
			restart_level()  # Timer ran out, restart level
		timer_label.text = "Time: %d" % ceil(time_left)


	if player_in_area and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file("res://scenes/world_1.tscn")


func _ready():
	# Enable floating for the player
	player.floating = true  

	# Initialize counter
	food_counter_label.text = "Fruits: 0/9"


	time_left = level_time
	timer_label.text = "Time: %d" % time_left

		
func level_complete():

	level_cleared = true
	player.set_physics_process(false)  # freeze player

	
	food_counter_label.text = "LEVEL 1 CLEARED"
	await get_tree().create_timer(2.0).timeout
	get_tree().change_scene_to_file("res://scenes/world_1.tscn")


func restart_level():
	print("Time's up! Restarting level...")
	get_tree().reload_current_scene()
