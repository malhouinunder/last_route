extends Node2D

@onready var water_stream = $WaterStream
@onready var water_details = $WaterDetails
@onready var water_details2 = $WaterDetails2
@onready var animation_player = $AnimationPlayer

var fountain_active = true


func stop_fountain():
	fountain_active = false

	animation_player.stop()
	water_stream.visible = false
	water_details.visible = false
	water_details2.visible = false


func toggle_fountain():
	fountain_active = not fountain_active

	if fountain_active:
		water_stream.visible = true
		water_details.visible = true
		water_details2.visible = true
		animation_player.play("FountainFlow")
	else:
		stop_fountain()
