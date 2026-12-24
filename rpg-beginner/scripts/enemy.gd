extends CharacterBody2D
var speed = 30
var player_detection = false
var player = null
var health = 100
var  player_in_range =false
var can_take_dmg=true
var dmg=20


func _physics_process(delta):
	just_in_case()
	deal_with_dmg()
	if player_detection:
		position += (player.position-position)/speed
		$AnimatedSprite2D.play("forward_hop")
	else:
		$AnimatedSprite2D.play("front_idle")
	update_health()


func _on_detect_body_entered(body: Node2D) -> void:
	player=body
	player_detection=true

func _on_detect_body_exited(body: Node2D) -> void:
	player=null
	player_detection=false
func enemy():
	pass


func _on_enemy_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_range=true

func _on_enemy_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_in_range=false
func deal_with_dmg():
	if player_in_range == true and global.player_current_attack==true: 
		if can_take_dmg == true:
			health-=global.dmg
			print(health)
			$take_dmg_cooldown.start()
			can_take_dmg=false
			if health<=0:
				self.queue_free()	


func _on_take_dmg_cooldown_timeout() -> void:
	can_take_dmg = true
func update_health():
	var healthbar = $e_health
	healthbar.value = health
	if  health >=100:
		healthbar.visible=false
	else:
		healthbar.visible=true
func just_in_case():
	if health <0:
		health=0

