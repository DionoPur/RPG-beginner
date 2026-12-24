extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if global.game_first_loadin == true:
		$player.position.x = global.player_start_cliffside_posx
		$player.position.y = global.player_start_cliffside_posy
	else:
		$player.position.x = global.player_exit_cliffside_posx
		$player.position.y = global.player_exit_cliffside_posy



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	change_scene()



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		global.transition_scenes=true
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		global.transition_scenes=false
func change_scene():
	if global.transition_scenes==true:
		if global.current_scene =="world":
			get_tree().change_scene_to_file("res://scenes/cliffside.tscn")
			global.current_scene="cliffside"
			global.game_first_loadin = false
			global.finish_changing_scenes()
