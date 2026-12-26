extends CharacterBody2D
var player_in_range = false
var health = 200
var dmg=50
var can_take_dmg=true
var dmg_cooldown = 0.0

func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_range=true



func _physics_process(delta: float) -> void:
	deal_with_dmg()
	if dmg_cooldown > 0:
		dmg_cooldown -= delta
	else:
		can_take_dmg = true
	just_in_case()
	update_health()

func _on_area_2d_2_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_range=false
func boss():
	pass
func deal_with_dmg():
	if player_in_range == true and global.player_current_attack==true: 
		if can_take_dmg == true:
			health-=global.dmg
			can_take_dmg=false
			dmg_cooldown = 0.5
			if health<=0:
				get_tree().change_scene_to_file("res://scenes/victory_screen.tscn")	

func update_health():
	var healthbar = $b_healthbar
	healthbar.value = health
	if  health >=100:
		healthbar.visible=false
	else:
		healthbar.visible=true
func just_in_case():
	if health <0:
		health=0
