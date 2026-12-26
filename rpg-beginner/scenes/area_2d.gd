extends Area2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	change_scenes()


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		global.transition_scenes=true


func _on_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		global.transition_scenes=false
func change_scenes():
	if global.transition_scenes == true:
		if global.current_scene == "obstecale_cource":
			get_tree().change_scene_to_file("res://scenes/cliffside.tscn")
			global.current_scene="cliffside"
