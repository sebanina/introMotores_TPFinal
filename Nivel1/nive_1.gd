extends Node2D

var lados_completados = 0
var total_lados_nivel = 15
func _ready():
	for nodo in get_tree().get_nodes_in_group("lados_puzzle"):
		nodo.connect("me_encendieron", _on_lado_encendido)

func _on_lado_encendido():
	lados_completados += 1
	if lados_completados == total_lados_nivel:
			$Puerta.abrir()
			await get_tree().create_timer(5.0).timeout
			get_tree().change_scene_to_file("res://Nivel2/nivel_2.tscn")
