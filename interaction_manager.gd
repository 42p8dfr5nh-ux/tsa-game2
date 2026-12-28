extends Node

@export var can_interact: bool = true
@export var current_interactables: Array[Interactable] = []
@onready var label: Label = $Label

func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	if current_interactables.size() > 0:
		label.global_position = current_interactables[0].global_position + Vector2(0, 16)
		label.show()
		label.text = str(current_interactables)
	else:
		label.hide()
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact", false) and can_interact:
		current_interactables[0].interacted.emit(self)
		pass

func register_interactable(area: Interactable):
	current_interactables.push_back(area)
	current_interactables.sort_custom(func(area1, area2):
		var dist1 = self.global_position.distance_to(area1.global_position)
		var dist2 = self.global_position.distance_to(area2.global_position)
		if dist1 > dist2:
			return area1
		else:
			return area2)
	print(str(area) + " has been registered")
	pass

func unregister_interactable(area: Interactable):
	if current_interactables.size() != 0:
		current_interactables.remove_at(current_interactables.find(area))
		current_interactables.sort_custom(func(area1, area2):
			var dist1 = self.global_position.distance_to(area1.global_position)
			var dist2 = self.global_position.distance_to(area2.global_position)
			if dist1 > dist2:
				return area1
			else:
				return area2)
		print(str(area) + " has been unregistered")
	pass
