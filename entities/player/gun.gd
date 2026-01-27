class_name Gun

extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

func shoot() -> void:
	if not animation_player.is_playing():
		animation_player.play("shoot")
	if not audio_stream_player.playing:
		audio_stream_player.play()
	
