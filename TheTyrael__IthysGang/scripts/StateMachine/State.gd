extends Node
class_name State

signal Transition

# On transition to this state
func Enter() -> void:
	pass

# When leaving this state
func Exit() -> void:
	pass

# Every frame while active
func Update(_detal: float) -> void:
	pass

# Every physics tick while active
func Physics_Update(_detal: float) -> void:
	pass
