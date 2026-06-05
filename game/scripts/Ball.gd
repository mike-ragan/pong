extends CharacterBody2D

signal scored(side)

const INITIAL_SPEED := 400.0
const MAX_SPEED := 700.0
const SPEED_INCREMENT := 25.0

func _ready() -> void:
	reset()

func reset() -> void:
	position = Vector2(640, 360)
	var angle := randf_range(-PI / 4.0, PI / 4.0)
	if randi() % 2 == 0:
		angle += PI
	velocity = Vector2(cos(angle), sin(angle)) * INITIAL_SPEED

func _physics_process(delta: float) -> void:
	if position.x < -50:
		emit_signal("scored", "ai")
		return
	if position.x > 1330:
		emit_signal("scored", "player")
		return

	var collision := move_and_collide(velocity * delta)
	if collision:
		var normal := collision.get_normal()
		if abs(normal.x) > 0.5:
			# Hit a paddle — add spin based on where the ball hit
			var collider := collision.get_collider()
			var hit_offset := (position.y - collider.position.y) / 50.0
			velocity = velocity.bounce(normal)
			velocity.y += hit_offset * 120.0
			var new_speed := minf(velocity.length() + SPEED_INCREMENT, MAX_SPEED)
			velocity = velocity.normalized() * new_speed
		else:
			velocity = velocity.bounce(normal)
