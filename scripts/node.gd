extends Node

@onready var dash_timer: Timer = $DashTimer

func start_dash(duration: float) -> void:
	dash_timer.wait_time = duration

	var parent = get_parent()
	if parent and parent.has_node("AnimatedSprite2D"):
		var  animatedSprite = parent.get_node("AnimatedSprite2D")
		animatedSprite.animation = "dash"

	dash_timer.start()


func is_dashing() -> bool:
	return !dash_timer.is_stopped()
