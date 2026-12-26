extends CharacterBody2D
var enemy_in_range=false
var enemy_attack_cooldown=true
var health = 100
var player_lives = true
var attack_in_prog=false
const speed = 100
var dmg =20
var current_direction = "none"
var obstcale_in_range=false
func _ready():
	$AnimatedSprite2D.play("front_idle")
func _physics_process(delta):
	current_camera()
	attack()
	player_movement(delta)
	enemy_attack()
	obstcale_dmg()
	update_health()
	if health<=0:
		player_lives=false
		health=0
		$AnimatedSprite2D.play("death")
		await get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file("res://scenes/dead.tscn")

func player_movement(delta):
	if Input.is_action_pressed("ui_right"):
		current_direction =	"right"
		play_anim(1)
		velocity.x=speed
		velocity.y=0
	elif Input.is_action_pressed("ui_up"):
		current_direction= "up"
		play_anim(1)
		velocity.x=0
		velocity.y=-speed
	elif Input.is_action_pressed("ui_down"):
		current_direction = "down"
		play_anim(1)
		velocity.x=0	
		velocity.y=speed
	elif Input.is_action_pressed("ui_left"):
		current_direction ="left"
		play_anim(1)
		velocity.x=-speed
		velocity.y=0
	else:
		play_anim(0)	
		velocity.x=0
		velocity.y=0
	move_and_slide()
func play_anim(movement):
	var direction=current_direction
	var anim =$AnimatedSprite2D
	if direction=="right":
		anim.flip_h=false
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			if  attack_in_prog==false:
				anim.play("side_idle")
	elif direction=="left":
		anim.flip_h=true
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			if  attack_in_prog==false:
				anim.play("side_idle")
	elif direction=="down":
		anim.flip_h=true
		if movement == 1:
			anim.play("front_walk")
		elif movement == 0:
			if  attack_in_prog==false:
				anim.play("front_idle")
	elif direction=="up":
		anim.flip_h=true
		if movement == 1:
			anim.play("back_walk")
		elif movement == 0:
			if  attack_in_prog==false:
				anim.play("back_idle")
func _on_player_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_range=true
	if body.has_method("obstcale"):
		obstcale_in_range=true
		await get_tree().create_timer(3).timeout 
func _on_player_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_range=false
	if body.has_method("obstcale"):
		obstcale_in_range=false
func enemy_attack():
	if enemy_in_range and enemy_attack_cooldown==true:
		health-=20
		enemy_attack_cooldown=false
		$attack_cooldown.start()
func obstcale_dmg():
	if obstcale_in_range:
		print("OBSTACLE DAMAGE!")
		health -= 10
		print("Health: ", health)
func player():
	pass

func _on_attack_cooldown_timeout() -> void:
	enemy_attack_cooldown=true
func attack():
	var dir =current_direction
	if Input.is_action_just_pressed("attack"):
		global.player_current_attack = true
		attack_in_prog = true
		if dir == "right":
			$AnimatedSprite2D.flip_h=false
			$AnimatedSprite2D.play("side_attack")
			$deal_attack_timer.start()
		elif dir == "left":
			$AnimatedSprite2D.flip_h=true
			$AnimatedSprite2D.play("side_attack")
			$deal_attack_timer.start()
		if dir == "down":
			$AnimatedSprite2D.play("front_attack")
			$deal_attack_timer.start()
		if dir == "up":
			$AnimatedSprite2D.play("back_attack")
			$deal_attack_timer.start()
func _on_deal_attack_timer_timeout() -> void:
	$deal_attack_timer.stop()
	global.player_current_attack=false
	attack_in_prog=false	
func current_camera():
	if global.current_scene=="world":
		$Camerachar.enabled=true
		$cliffside_cam.enabled=false
	elif global.current_scene=="cliffside":
		$Camerachar.enabled=false
		$cliffside_cam.enabled=true

func update_health():
	var healthbar = $healthbar
	healthbar.value = health
	if  health >=100:
		healthbar.visible=false
	else:
		healthbar.visible=true

func _on_regen_timeout() -> void:
	if health<100:
		health+=20
		if health >100:
			health=100
		if health==0:
			health=0





func _on_upgrade_body_entered(body: Node2D) -> void:
	dmg=30
	
