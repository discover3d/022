extends Object
class_name Player

@export var name : String
@export var id : int

func _init(name: String = "", id: int = 0) -> void:
	self.name = name
	self.id = id
