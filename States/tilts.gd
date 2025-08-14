extends State

var attack_type: String = ""  # "jab", "ftilt", "utilt", "dtilt"
var attack_timer:= 0.0

@export var attack_duration := 0.25

func enter(_prev):
	# Bepaal welke tilt we moeten doen op basis van input
	attack_type = _get_tilt_type()
	attack_timer = attack_duration

	# velocity.x = 0 zodat je niet verder loopt tijdens de tilt
	player.velocity.x = 0

	# TODO: animatie starten per attack_type
	# TODO: hitbox spawn per attack_type

func physics_update(delta):
	attack_timer -= delta
	if attack_timer <= 0.0:
		# Klaar met attack → terug naar Idle of Run
		if player.input_dir == 0:
			sm.change(get_node("../Idle"))
		else:
			sm.change(get_node("../Run"))
		return

	# optioneel: lichte drift toestaan bij sommige tilts
	player.velocity.x = 0

func _get_tilt_type() -> String:
	if Input.is_action_pressed("up") and not Input.is_action_pressed("down"):
		return "utilt"
	elif Input.is_action_pressed("down") and not Input.is_action_pressed("up"):
		return "dtilt"
	elif player.input_dir != 0:
		return "ftilt"
	else:
		return "jab"
