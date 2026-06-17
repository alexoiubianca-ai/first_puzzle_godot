extends Node2D

@export var pozitie_stanga: Vector2 = Vector2(-1350, 0)
@export var pozitie_dreapta: Vector2 = Vector2(1350, 0)
@export var total_piese : int = 16
var piese_puse : int = 0

@onready var meniu_pauza = $CanvasLayer/MeniuPauza
@onready var muzica_fundal = $MuzicaFundal
@onready var mesaj_final = $Label
@onready var sunet_victorie = $SunetVictorie
@onready var label_cronometru = $LabelCronometru

var timp_scurs : float = 0.0
var puzzle_activ : bool = true
var cronometru_pornit : bool = true # Folosim asta strict pentru numărarea timpului

func _ready():
	if muzica_fundal:
		muzica_fundal.play()
		muzica_fundal.process_mode = Node.PROCESS_MODE_ALWAYS
		
	if meniu_pauza:
		if global.a_fost_apasat_joc_nou == false:
			meniu_pauza.show()
			get_tree().paused = true
		else:
			meniu_pauza.hide()
			get_tree().paused = false
			global.a_fost_apasat_joc_nou = false 
	else:
		print("EROARE: Nu am găsit meniul la calea $CanvasLayer/MeniuPauza")
		
	if mesaj_final:
		mesaj_final.visible = false
		mesaj_final.text = "Ai terminat puzzle-ul, felicitari!"
	
	if label_cronometru:
		label_cronometru.visible = global.cronometru_activat
	
	if not global.cronometru_activat:
		pass
		
	puzzle_activ = true
		
	await get_tree().process_frame
	aranjeaza_piesele()

func aranjeaza_piesele():
	var container = get_node_or_null("piese_rezerva") 
	if not container:
		print("Eroare: Nu am găsit nodul piese_rezerva!")
		return
		
	var piese = container.get_children()
	var offset_y := 120
	var jumatate := piese.size() / 2

	for i in range(piese.size()):
		var piesa = piese[i]
		if i < jumatate:
			piesa.global_position = pozitie_stanga + Vector2(0, i * offset_y)
		else:
			piesa.global_position = pozitie_dreapta + Vector2(0, (i - jumatate) * offset_y)

func piesa_fixata():
	if not puzzle_activ:
		return # Dacă jocul s-a terminat deja, nu mai numărăm
		
	piese_puse += 1
	print("Piese corecte: ", piese_puse, "/", total_piese)
	
	if piese_puse >= total_piese:
		print("Toate piesele au fost puse! Se apelează afiseaza_mesaj_final().")
		afiseaza_mesaj_final()

func _process(delta):
	if global.cronometru_activat and puzzle_activ and not get_tree().paused:
		timp_scurs += delta
		actualizeaza_text_cronometru()

func actualizeaza_text_cronometru():
	var minute := int(timp_scurs / 60)
	var secunde := int(timp_scurs) % 60
	if label_cronometru:
		label_cronometru.text = "%02d:%02d" % [minute, secunde]
	
func afiseaza_mesaj_final():
	puzzle_activ = false
	if muzica_fundal: muzica_fundal.stop()
	
	if mesaj_final:
		mesaj_final.visible = true
		if global.cronometru_activat:
			mesaj_final.text = "Felicitări! Timp final: " + label_cronometru.text
		else:
			mesaj_final.text = "Felicitări! Ai terminat puzzle-ul!"
	
	if sunet_victorie: sunet_victorie.play()
		
	if sunet_victorie:
		sunet_victorie.play()

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		var este_pauza = !get_tree().paused
		get_tree().paused = este_pauza

		if meniu_pauza:
			meniu_pauza.visible = este_pauza
			var btn_continue = meniu_pauza.find_child("continue", true, false)
			if btn_continue:
				btn_continue.show()
