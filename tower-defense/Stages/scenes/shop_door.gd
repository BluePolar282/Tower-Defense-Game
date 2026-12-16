extends Area2D

@onready var shop: Control = $"../CanvasLayer/Shop"

func _ready() -> void:
	shop.process_mode = Node.PROCESS_MODE_DISABLED
	shop.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		shop.process_mode = Node.PROCESS_MODE_INHERIT
		shop.visible = true
		
		


func _on_body_exited(body: Node2D) -> void:
	shop.process_mode = Node.PROCESS_MODE_DISABLED
	shop.visible = false
