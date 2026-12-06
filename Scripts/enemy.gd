class_name PlatformEnemy
extends CharacterBody2D

const SPEED := 38.0
const MAX_HEALTH := 2

var direction := 1.0
var health := MAX_HEALTH
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var left_ray: RayCast2D = $LeftRay
@onready var right_ray: RayCast2D = $RightRay


func _ready() -> void:
	sprite.play("live")


func _physics_process(delta: float) -> void:
	var ahead := right_ray if direction > 0.0 else left_ray
	if ahead.is_colliding() or is_on_wall():
		direction = -direction
	sprite.flip_h = direction < 0.0
	velocity.x = SPEED * direction
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()


func take_damage() -> void:
	if health == 0:
		return
	health -= 1
	if health == 0:
		queue_free()
		return
	sprite.modulate = Color(1.0, 0.4, 0.4)
	create_tween().tween_property(sprite, "modulate", Color.WHITE, 0.25)


func _on_contact_body_entered(body: Node2D) -> void:
	if health > 0 and body.has_method("take_damage"):
		body.take_damage()
