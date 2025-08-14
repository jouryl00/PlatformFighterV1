extends Node
class_name State

var player: CharacterBody2D
var sm     # StateMachine

func enter(_prev: State) -> void: pass
func exit(_next: State) -> void: pass
func physics_update(_delta: float) -> void: pass
