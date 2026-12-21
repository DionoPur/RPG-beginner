extends CharacterBody2D
var speed = 30
var player_detection = false
var player = null



func _physics_process(delta):
	if player_detection==true:
		position += (player.position-position)/speed


func _on_detect_body_entered(body: Node2D) -> void:
	player=body
	player_detection=true

func _on_detect_body_exited(body: Node2D) -> void:
	player=null
	player_detection=false
