extends Control

signal confirm_options

func _ready() -> void:
	$VolumeSlider.value_changed.connect(_on_value_changed)
	self.set_volume($VolumeSlider.value)

func set_volume(value:float):
	AudioServer.set_bus_volume_db(0,linear_to_db(value))

func _on_value_changed(value: float):
	self.set_volume(value)

func _on_button_pressed() -> void:
	confirm_options.emit()
	pass # Replace with function body.
