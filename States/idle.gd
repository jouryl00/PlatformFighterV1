extends State

func enter(_prev):
	# eventueel anim: player.get_node("AnimatedSprite2D").play("idle")
	pass

func physics_update(delta):
	if Input.is_action_just_pressed("jump"):
		sm.change(get_node("../Jump"))
		return
		
	if player.input_dir == 0:
		player.velocity.x = 0
	else:
		sm.change(get_node("../Run"))
		return

	# lucht in?
	if not player.is_on_floor():
		sm.change(get_node("../Air"))
		
	if Input.is_action_just_pressed("attack"):
		sm.change(get_node("../Tilts"))
		return
