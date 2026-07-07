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
