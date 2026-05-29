@tool
class_name Cartucho
extends NinePatchRect
@onready var capa: TextureRect = %Capa
@onready var nome: Label = %Nome

@export var nome_jogo	:String:
	set(new_value):
		nome_jogo = new_value
		nome.text = new_value
		
@export var capa_texture:Texture2D:
	set(new_value):
		capa_texture = new_value
		capa.texture = new_value
