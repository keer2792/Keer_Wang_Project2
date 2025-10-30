extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Panel/Label.text = word
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



@export_multiline var word = ""

func _on_area_2d_area_entered(area: Area2D) -> void:
	$AudioStreamPlayer.play()
	$Panel.show()


func _on_area_2d_area_exited(area: Area2D) -> void:
	$Panel.hide()
