extends Control


func _process(delta: float) -> void:
	$MoneyLabel.text = "$" + str(Globals.money)



func _on_leave_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Stages/scenes/stage_0.tscn")
