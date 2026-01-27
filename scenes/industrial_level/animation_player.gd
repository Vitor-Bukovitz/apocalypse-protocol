extends AnimationPlayer

@onready var player: Player = %Player
@onready var spawn_timer: Timer = %SpawnTimer

func _ready() -> void:
	play("cutscene")
	player.hide_ui()


func _on_animation_finished(anim_name: String) -> void:
	if anim_name == "cutscene":
		player.show_ui()
		spawn_timer.start()
