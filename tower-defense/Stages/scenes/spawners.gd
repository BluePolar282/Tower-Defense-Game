extends Node2D

var wave_in_prog = false
var can_update = true
var wave := false
signal wave_updated

func _process(delta: float) -> void:
	if wave:
		Globals.current_wave += 1
		wave = false

func _ready() -> void:
	$"Minion Spawner2".activated.emit()
	wave_updated.connect(update_wave)

func update_wave():
	print(Globals.current_wave)
	if can_update:
		wave = true
		
		if Globals.current_wave == 2:
			$"Minion Spawner".activated.emit()
	
		if Globals.current_wave == 3:
			$"Minion Spawner3".activated.emit()
