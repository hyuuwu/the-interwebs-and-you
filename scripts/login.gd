extends Node2D
@onready var user_name: Label = $Label
@onready var user_pass: LineEdit = $LineEdit

func get_os_username() -> String:
	for env_var in ["USERNAME", "USER"]:
		if OS.has_environment(env_var):
			var user := OS.get_environment(env_var)
			if not user.is_empty():
				return user
	return "Player"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	user_name.text = get_os_username()


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass


func _on_help_pressed() -> void:
	$"help label".show()
	await get_tree().create_timer(4).timeout
	$"help label".hide()


func _on_line_edit_text_submitted(new_text: String) -> void:
	if new_text == "sea":
		user_pass.hide()
		$Boot.play()
		await get_tree().create_timer(4.23).timeout
