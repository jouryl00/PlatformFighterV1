extends Node

var player: CharacterBody2D
var current: State

func init(p: CharacterBody2D):
	player = p
	# referenties injecteren
	for c in get_children():
		if c is State:
			c.player = player
			c.sm = self
	# eerste State-kind = start (Idle)
	for c in get_children():
		if c is State:
			current = c
			break
	if current: current.enter(null)

func change(next: State):
	if next == null or next == current: return
	var prev := current
	current.exit(next)
	current = next
	current.enter(prev)

func tick(delta: float):
	if current:
		current.physics_update(delta)
