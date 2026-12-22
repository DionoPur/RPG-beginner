extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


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
			global.finish_changing_scenes()
