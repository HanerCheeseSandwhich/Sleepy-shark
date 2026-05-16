extends Node2D



func _on_area_2d_area_entered(area: Area2D) -> void:
	for Area in $Area2D.get_overlapping_areas():
		var body = area.get_parent()
		if (body.name == "Player"):
			$Player.respawn()
