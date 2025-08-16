extends CharacterBody2D

@export var move_speed: float = 220.0
@export var gravity: float = 1900.0
@export var max_fall_speed: float = 2000.0
@export var jump_velocity: float = 500

var jumps_left: int = 2
@export var max_jumps: int = 2


var input_dir := 0.0
var facing := 1

@onready var sm := $StateMachine
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	sm.init(self)

func _physics_process(delta: float) -> void:
	

	input_dir = int(Input.is_action_pressed("move_right")) - int(Input.is_action_pressed("move_left"))
	$dirlabel.text = str(input_dir)
	
	if input_dir != 0:
		facing = sign(input_dir)
		_apply_flip()

	if is_on_floor():
		jumps_left = max_jumps

	if not is_on_floor():
		velocity.y = min(velocity.y + gravity * delta, max_fall_speed)
	else:
		if velocity.y > 0:
			velocity.y = 0
			
	sm.tick(delta)  
	move_and_slide()
	$statelabel.text = sm.current.name


func _apply_flip() -> void:
	anim.flip_h = (facing == 1)
