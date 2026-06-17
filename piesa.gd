extends Area2D

var dragging = false
var offset = Vector2.ZERO
var is_locked = false
@onready var sunet_fixare = $SunetFixare

@export var target_position : Vector2 
@export var snap_threshold : float = 200.0

func _ready():
	input_pickable = true

func _process(_delta):
	if dragging:
		global_position = get_global_mouse_position() - offset

func _input_event(_viewport, event, _shape_idx):
	if is_locked: return 
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = true
			offset = get_global_mouse_position() - global_position
			z_index = 100
			get_viewport().set_input_as_handled()
			print("CLICK DETECTAT PE: ", name)

func _unhandled_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if not event.pressed and dragging:
			dragging = false
			z_index = 1
			check_for_snap()
func check_for_snap():
	var distance = global_position.distance_to(target_position)
	
	if distance <= snap_threshold:
		global_position = target_position
		is_locked = true
		play_snap_sound()
		get_parent().get_parent().piesa_fixata()
func play_snap_sound():
	if sunet_fixare:
		sunet_fixare.play()
