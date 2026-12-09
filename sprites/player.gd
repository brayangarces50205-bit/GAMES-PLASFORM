extends CharacterBody2D

signal lives_changed(remaining: int)

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const MAX_LIVES = 3
const INVULNERABILITY = 0.8

var lives := MAX_LIVES
var _invulnerable := 0.0
var _spawn_position: Vector2
var _facing := 1.0

#crear referencias al nodo de la animacion 
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_cast: ShapeCast2D = $AttackCast


func _ready() -> void:
	_spawn_position = global_position




func _physics_process(delta: float) -> void:
	if lives == 0:
		return
	if _invulnerable > 0.0:
		_invulnerable = maxf(_invulnerable - delta, 0.0)
		animated_sprite_2d.modulate.a = 0.55 if _invulnerable > 0.0 else 1.0

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("SALTAR") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$JumpSound.play()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("IZQUIERDA", "DERECHA")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	#controlar donde mira el personaje
	if direction != 0:
		animated_sprite_2d.flip_h = direction < 0 
		_facing = signf(direction)
	
	if not _is_attacking():
		if not is_on_floor():
			animated_sprite_2d.play("jump")
		elif direction != 0:
			animated_sprite_2d.play("Run")
		else:
			animated_sprite_2d.play("idle")


	move_and_slide()
	if Input.is_action_just_pressed("ATACAR") and not _is_attacking():
		_attack()


func _is_attacking() -> bool:
	return animated_sprite_2d.animation == &"attack" and animated_sprite_2d.is_playing()


func _attack() -> void:
	# El golpe se muestra completo antes de volver a correr, saltar o quedar quieto.
	animated_sprite_2d.play(&"attack", 0.5)
	$AttackSound.play()
	attack_cast.target_position.x = 24.0 * _facing
	attack_cast.force_shapecast_update()
	for index in attack_cast.get_collision_count():
		var enemy := attack_cast.get_collider(index) as PlatformEnemy
		if enemy:
			enemy.take_damage()


func take_damage(respawn := false) -> void:
	if lives == 0 or (_invulnerable > 0.0 and not respawn):
		return
	lives -= 1
	_invulnerable = INVULNERABILITY
	$HurtSound.play()
	lives_changed.emit(lives)
	if lives == 0:
		velocity = Vector2.ZERO
		animated_sprite_2d.stop()
	elif respawn:
		call_deferred("_return_to_spawn")


func _return_to_spawn() -> void:
	global_position = _spawn_position
	velocity = Vector2.ZERO
	reset_physics_interpolation()


func collect_coin() -> void:
	$CoinSound.play()
