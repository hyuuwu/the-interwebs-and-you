extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.67).timeout
	$ColorRect.hide()
	$Splash.show()
	await get_tree().create_timer(2).timeout
	$AnimatedSprite2D.show()
	$AnimatedSprite2D.play("default")
	await $AnimatedSprite2D.animation_finished
	get_tree().change_scene_to_file("res://scenes/login.tscn")
