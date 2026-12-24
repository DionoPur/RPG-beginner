extends Node2D
var chi=0




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	change_scenes()



func _on_exit_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		global.transition_scenes=true



func _on_exit_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		global.transition_scenes=false
func change_scenes():
	if global.transition_scenes == true:
		if global.current_scene == "cliffside":
			get_tree().change_scene_to_file("res://scenes/world.tscn")
			global.current_scene="world"
			global.finish_changing_scenes()





	



func _on_upgrade_body_entered(body: Node2D) -> void:
	if body.has_method("player") and chi==0:
		global.dmg=30
		chi+=1
		