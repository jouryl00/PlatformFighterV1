extends State

@export var jump_velocity: float = -550.0

func enter(_prev):
	# velocity.y negatief zetten (omhoog)
	player.anim.play("jump")
	player.velocity.y = jump_velocity
	player.jumps_left -= 1
	# evt anim: player.get_node("AnimatedSprite2D").play("jump")

func physics_update(delta):
	# In lucht sturen
	player.velocity.x = player.input_dir * player.move_speed

	# Naar Air state zodra we omhoog stoppen
	#if player.velocity.y > 0:
	sm.change(get_node("../Air"))
