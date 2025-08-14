extends State

func enter(_prev):
	# anim: player.get_node("AnimatedSprite2D").play("run")
	pass

func physics_update(delta):
	if Input.is_action_just_pressed("jump"):
		sm.change(get_node("../Jump"))
		return
		
	player.velocity.x = player.input_dir * player.move_speed

	if player.input_dir == 0:
		sm.change(get_node("../Idle"))
		return

	if not player.is_on_floor():
		sm.change(get_node("../Air"))
	
	if Input.is_action_just_pressed("attack"):
		sm.change(get_node("../Tilts"))
		return
