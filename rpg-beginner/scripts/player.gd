extends CharacterBody2D
var enemy_in_range=false
var enemy_attack_cooldown=true
var health = 100
var player_lives = true


const speed = 100
var current_direction = "none"
func _ready():
	$AnimatedSprite2D.play("front_idle")

func _physics_process(delta):
	player_movement(delta)
	enemy_attack()
	if health<=0:
		player_lives=false
		health=0
		self.queue_free()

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
			anim.play("side_idle")
	elif direction=="left":
		anim.flip_h=true
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			anim.play("side_idle")
	elif direction=="down":
		anim.flip_h=true
		if movement == 1:
			anim.play("front_walk")
		elif movement == 0:
			anim.play("front_idle")
	elif direction=="up":
		anim.flip_h=true
		if movement == 1:
			anim.play("back_walk")
		elif movement == 0:
			anim.play("back_idle")
func _on_player_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_range=false
func _on_player_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("enemy"):
		enemy_in_range=true
func enemy_attack():
	if enemy_in_range and enemy_attack_cooldown==true:
		health-=20
		enemy_attack_cooldown=false
		$attack_cooldown.start()
func player():
	pass

func _on_attack_cooldown_timeout() -> void:
	enemy_attack_cooldown=true
