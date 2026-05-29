class_name  Hint
extends MarginContainer
const LETTER_TIME:float = 0.04
const PUNCTUATION_TIME:float = 0.3

@onready var titulo: Label = $Titulo_MarginContainer/Titulo
@onready var description_label: Label = $Conteudo/Desc_MarginContainer/Descrição
@onready var animation_player: AnimationPlayer = %AnimationPlayer

@onready var description:Array[String]

var tween:Tween
var description_index:int = 0

func _ready() -> void:
	description.append("")

func show_hint(which_title_:String,which_description_:String,where_:Vector2):
	if tween: tween.kill()
	description_label.text = ""
	position = where_
	titulo.text = which_title_
	description[0] = which_description_
	animation_player.play("fade_in")
	await animation_player.animation_finished
	say(description[0])

func skip_animation_or_say_next_line():
	if tween and tween.is_running():
		tween.kill()
		description_label.visible_characters = -1
	else:
		say(description[description_index])
		description_index += 1

func say(text:String):
	if tween: tween.kill()
	tween = create_tween()
	
	description_label.text = text
	description_label.visible_characters = 0
	
	var index:= 0
	var last_punct_index:= 0
	var text_length:= description_label.text.length()
	
	for letter in description_label.text:
		index+=1

		# only add a MethodTweener at punctuations or end of string
		if not(letter in [".", "?", "!", ","] or index == text_length): 
			continue
		
		# reveal letters between the last punctuation and the current one
		var duration = (index-last_punct_index) * LETTER_TIME
		tween.tween_method(_reveal_char, last_punct_index, index, duration)
		
		# wait a bit after commas and punctuation
		if letter == ",": tween.tween_interval(PUNCTUATION_TIME/2.0)
		else: tween.tween_interval(PUNCTUATION_TIME)
		
		last_punct_index = index

# method called every frame by the MethodTweener
func _reveal_char(v:int):
	if description_label.visible_characters==v:return
	description_label.visible_characters = v


func _on_close_pressed() -> void:
	animation_player.play("fade_out")
