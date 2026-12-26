extends CharacterBody2D
var counter=0

func _physics_process(delta: float) -> void:
	move()
	
func obstcale():
	pass
func move():	
			$AnimatedSprite2D.play("default")
			if position.y>340 and position.y<380:
				if position.x<=-95:
					counter = 0
				if position.x<95 and counter==0:
					$AnimatedSprite2D.flip_h=false
					position.x+=2
				if position.x>94:
					counter=1
				if position.x>-95 and counter==1:
					$AnimatedSprite2D.flip_h=true
					position.x-=2
			if position.y<145 and position.y>140:
				if position.x<=-95:
					counter = 0
				if position.x<95 and counter==0:
					$AnimatedSprite2D.flip_h=false
					position.x+=4
				if position.x>95:
					counter=1
				if position.x>-95 and counter==1:
					$AnimatedSprite2D.flip_h=true
					position.x-=4
			if position.y<0 and position.y>-100:
				if position.x<=-95:
					counter = 0
				if position.x<95 and counter==0:
					$AnimatedSprite2D.flip_h=false
					position.x+=6
				if position.x>95:
					counter=1
				if position.x>-95 and counter==1:
					$AnimatedSprite2D.flip_h=true
					position.x-=6

	


