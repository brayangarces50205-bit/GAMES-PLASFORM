extends Area2D

var _collected := false

func _on_body_entered(body: Node2D) -> void:
	if _collected or not body.has_method("collect_coin"):
		return
	_collected = true
	body.collect_coin()
	queue_free()
