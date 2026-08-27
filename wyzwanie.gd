extends Node2D

@onready var video_player: VideoStreamPlayer = $VideoStreamPlayer

# Preload your video streams (adjust paths to your actual files)
var video_1 = preload("res://videos/animation-loose-high-prec.ogv")
var video_2 = preload("res://videos/animation-loose-high-speed.ogv")
var video_3 = preload("res://videos/animation-win-higher-prec.ogv")
var video_4 = preload("res://videos/animation-win-higher-speed.ogv")

var loose_flag

# Example variable that determines which video to play
var selected_video: int = 2

func _ready() -> void:
	loose_flag = false
	play_selected_video(selected_video)

func play_selected_video(index: int) -> void:
	#train_globals.szybkosc = 18
	if train_globals.szybkosc + train_globals.precyzja>40:
		if train_globals.szybkosc>=train_globals.precyzja:
			video_player.stream = video_4
			video_player.play()
		else:
			video_player.stream = video_3
			video_player.play()
	else:
		train_globals.challange_mode = true
		if train_globals.szybkosc>=train_globals.precyzja:
			video_player.stream = video_2
			video_player.play()
		else:
			video_player.stream = video_1
			video_player.play()




func _on_video_stream_player_finished():
		if train_globals.challange_mode:
			get_tree().change_scene_to_file("res://sekcja trening/quiz.tscn")
		else: 
			get_tree().change_scene_to_file("res://end_of_demo.tscn")
