extends Control
 
var item = null
var minhacoleção: Array = []
var texto = ""
var pulalinha = "
"


func reloadlabel():
	texto = ""
	for i in range(len(minhacoleção)):
		texto = texto + minhacoleção[i] + pulalinha
	$VBoxContainer3/Label.text = texto
	$VBoxContainer/Label.text = "Você tem " + str(len(minhacoleção)) + " emojis "
 
func _on_button_pressed() -> void:
	minhacoleção.append($VBoxContainer2/LineEdit.text)
	reloadlabel()


func _on_button_2_pressed() -> void:
	minhacoleção = []
	reloadlabel()
