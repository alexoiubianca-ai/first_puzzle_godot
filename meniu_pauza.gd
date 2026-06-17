extends Control
@onready var meniu_principal = $VBoxContainer
@onready var pop_up = $PopupOptions

func _ready() -> void:
	pass
	
func _process(_delta: float) -> void:
	pass
	
func _on_continue_pressed() -> void:
	get_tree().paused = false
	self.hide()

func _on_new_game_pressed() -> void:
	global.a_fost_apasat_joc_nou = true
	get_tree().paused = false
	self.hide()
	get_tree().change_scene_to_file("res://fundal.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_cutimp_pressed() -> void:
	global.cronometru_activat = true
	pop_up.hide()
	if meniu_principal:
		meniu_principal.show()


func _on_faratimp_pressed() -> void:
	global.cronometru_activat = false
	pop_up.hide()
	if meniu_principal:
		meniu_principal.show()


func _on_options_pressed() -> void:
	pop_up.show()
	if meniu_principal:
		meniu_principal.hide()
