extends StaticBody2D
var puertaAbierta = false

func abrir() -> void:
	puertaAbierta = true
	$ColorRect.color = Color(0.658, 0.658, 0.658, 0.3) 
	$CollisionShape2D.set_deferred("disabled", true)
