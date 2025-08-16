extends State

func enter(_prev):
	player.anim.play("air")
	# anim: player.get_node("AnimatedSprite2D").play("fall")
	pass

func physics_update(delta):
	# simpele air-control: zelfde snelheid in lucht
	player.velocity.x = player.input_dir * player.move_speed
	
	if Input.is_action_just_pressed("jump") and player.jumps_left > 0:
		sm.change(get_node("../Jump"))
		return

	if player.is_on_floor():
		# land → idle of run
		if player.input_dir == 0:
			sm.change(get_node("../Idle"))
		else:
			sm.change(get_node("../Run"))
