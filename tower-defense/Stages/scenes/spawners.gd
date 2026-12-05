extends Node2D

var wave_in_prog = false
var can_update = true
signal wave_updated


func _ready() -> void:
	$"Minion Spawner2".activated.emit()
	wave_updated.connect(update_wave)

func update_wave():
	print(Globals.current_wave)
	if can_update:
		Globals.current_wave += 1
		can_update = false
		await get_tree().create_timer(0.5).timeout
		can_update = true
	
	if Globals.current_wave == 2:
		$"Minion Spawner".activated.emit()
	
	if Globals.current_wave == 3:
		$"Minion Spawner3".activated.emit()
