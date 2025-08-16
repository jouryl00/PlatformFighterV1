# res://player/states/PreJump.gd
extends State

@export var jump_velocity: float = -550.0

var _conn_id := 0
var _facing_lock := 1

func enter(_prev):
	# facing lock (optioneel, zodat je niet omdraait tijdens prep)
	_facing_lock = player.facing
	player.anim.flip_h = (_facing_lock == 1)
	player.anim.play("jump")
		
		# 1x wachten op einde van animatie
	if not player.anim.animation_finished.is_connected(_on_anim_finished):
		player.anim.animation_finished.connect(_on_anim_finished)



func physics_update(delta):
	# zwaartekracht blijft via Player.gd lopen; hier geen extra logica nodig.
	# Als je van de rand loopt vóór de anim klaar is → blijf gewoon in deze state
	# tot anim eindigt; je liftoff komt dan alsnog netjes op anim-einde.

	pass

func exit(_next):
	# netjes opruimen
	if player.anim.animation_finished.is_connected(_on_anim_finished):
		player.anim.animation_finished.disconnect(_on_anim_finished)

func _on_anim_finished():
	# Animatie klaar → echte sprong
	player.velocity.y = jump_velocity
	sm.change(get_node("../Air"))
