extends StaticBody2D

func abrir() -> void:
	$ColorRect.color = Color(0.658, 0.658, 0.658, 0.3) 
	
	$CollisionShape2D.set_deferred("disabled", true)
	
