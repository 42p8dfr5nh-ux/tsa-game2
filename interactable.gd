extends Node
class_name Interactable
@onready var interaction_manager: Node = $"../../Player/InteractionManager"

@export var interact_name := ""
@export var can_lock = false
@onready var area_2d: Area2D = $Area2D

signal interacted(interactor)
signal interacted_finished(action)

func _ready() -> void:
	interacted.connect(interaction)
	


func interaction(_interactor):
	pass


func interaction_done(action):
	interacted_finished.emit(self, action)
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	print("area entered")
	if body is player:
		print("body = player")
		interaction_manager.register_interactable(self)
		pass
	pass # Replace with function body.


func _on_area_2d_body_exited(body: Node2D) -> void:
	print("area exited")
	print(body)
	if body is player:
		print("body = player")
		interaction_manager.unregister_interactable(self)
	pass # Replace with function body.
