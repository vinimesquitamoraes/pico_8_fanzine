@tool
class_name Cartucho
extends NinePatchRect
@onready var capa: TextureRect = %Capa
@onready var nome: Label = %Nome
@onready var description_appear: Control = $"Description Appear"

signal clicked(nome:String,descrição:String,where:Vector2)

@export var nome_jogo	:String:
	set(new_value):
		nome_jogo = new_value
		if not Engine.is_editor_hint(): return
		if not nome:return
		nome.text = new_value
		
@export var capa_texture:Texture2D:
	set(new_value):
		capa_texture = new_value
		if not Engine.is_editor_hint(): return
		if not capa:return
		capa.texture = new_value
			
@export_multiline() var descrição:String

func _ready() -> void:
	nome.text = nome_jogo
	capa.texture = capa_texture

func _on_gui_input(event: InputEvent) -> void:
	if event is not InputEventMouseButton:return
	if not (event.button_index == MOUSE_BUTTON_LEFT and event.pressed):return
	clicked.emit(nome.text, descrição,description_appear.global_position)
