class_name Galeria
extends Control

@onready var grid_container: GridContainer = $GridContainer
@onready var hint: Hint = $Hint

func _ready() -> void:
	hint.hide()
	connect_cartdriges_to_hint()
	
func connect_cartdriges_to_hint():
	for i in grid_container.get_children() as Array[Cartucho]:
		i.clicked.connect(hint.show_hint)
