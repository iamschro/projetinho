extends CanvasLayer

# Notifies `Main` node that the button has been pressed
signal start_game

func _ready():
	self.hide_game_ui()
	
	$OptionsMenu.hide()

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()	

func show_game_over():
	show_message("Game Over")
	# Wait until the MessageTimer has counted down.
	await $MessageTimer.timeout

	# Make a one-shot timer and wait for it to finish.
	await get_tree().create_timer(1.0).timeout
	
	self.show_menu_ui()
	self.hide_game_ui()

func update_score(score):
	$ScoreLabel.text = str(score)

func hide_menu_ui():
	$OptionsMenu.hide()
	
	$StartButton.hide()
	$ConfigButton.hide()
	$MascotMenu.hide()
	
	$Titulo.hide()
	

func show_menu_ui():
	#Exibe a interface do menu (start/config)
	$Titulo.show()
	$StartButton.show()
	$ConfigButton.show()
	$MascotMenu.show()

func hide_game_ui():
	#Esconde a interface do jogo (placar)
	$ScoreLabel.hide()

func show_game_ui():
	$ScoreLabel.show()

func _on_start_button_pressed():
	self.hide_menu_ui()
	self.show_game_ui()
	
	start_game.emit()

func _on_message_timer_timeout():
	$Message.hide()
	pass

func _on_config_button_pressed() -> void:
	$OptionsMenu.show()
	$MascotMenu.hide()

func _on_options_menu_confirm_options() -> void:
	$OptionsMenu.hide()
	$MascotMenu.show()
	
	pass # Replace with function body.
