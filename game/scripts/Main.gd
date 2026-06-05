extends Node2D

const WIN_SCORE := 5

var player_score := 0
var ai_score := 0
var game_over := false

@onready var ball: CharacterBody2D = $Ball
@onready var ai_paddle: CharacterBody2D = $AIPaddle
@onready var player_score_label: Label = $UI/PlayerScore
@onready var ai_score_label: Label = $UI/AIScore
@onready var win_label: Label = $UI/WinLabel
@onready var restart_label: Label = $UI/RestartLabel

func _ready() -> void:
	ball.scored.connect(_on_ball_scored)
	ai_paddle.ball = ball

func _on_ball_scored(side: String) -> void:
	if side == "player":
		player_score += 1
		player_score_label.text = str(player_score)
	else:
		ai_score += 1
		ai_score_label.text = str(ai_score)

	if player_score >= WIN_SCORE or ai_score >= WIN_SCORE:
		_end_game()
	else:
		ball.reset()

func _end_game() -> void:
	game_over = true
	ball.set_physics_process(false)
	win_label.text = "You Win!" if player_score >= WIN_SCORE else "AI Wins!"
	win_label.visible = true
	restart_label.visible = true

func _input(event: InputEvent) -> void:
	if game_over and event.is_action_pressed("ui_accept"):
		_restart()

func _restart() -> void:
	game_over = false
	player_score = 0
	ai_score = 0
	player_score_label.text = "0"
	ai_score_label.text = "0"
	win_label.visible = false
	restart_label.visible = false
	ball.set_physics_process(true)
	ball.reset()
