extends AnimationPlayer

@onready var player: Player = %Player

func _ready() -> void:
	play("cutscene")
	player.hide_ui()
	await get_tree().create_timer(10).timeout
	player.show_ui()
