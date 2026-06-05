extends CharacterBody2D

const PLAYER_SPEED := 500.0
const AI_SPEED := 420.0

@export var is_player: bool = true

var ball: Node2D = null

func _physics_process(_delta: float) -> void:
	if is_player:
		_player_input()
	else:
		_ai_move()

	position.y = clampf(position.y, 50, 670)
	velocity.x = 0
	move_and_slide()

func _player_input() -> void:
	velocity.y = 0
	if Input.is_key_pressed(KEY_W):
		velocity.y = -PLAYER_SPEED
	if Input.is_key_pressed(KEY_S):
		velocity.y = PLAYER_SPEED

func _ai_move() -> void:
	if ball == null:
		return
	var diff := ball.position.y - position.y
	if abs(diff) > 5:
		velocity.y = sign(diff) * AI_SPEED
	else:
		velocity.y = 0
