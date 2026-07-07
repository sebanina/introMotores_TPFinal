extends Area2D

signal me_encendieron
var activo = false

func _ready():
	area_entered.connect(_on_area_entered)

func _on_area_entered(area):
	if area.name == "AreaLuz" and not activo:
		activo = true
		$Line2D.default_color = Color.RED 
		emit_signal("me_encendieron")
