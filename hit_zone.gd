extends Node2D

@onready var zones: Dictionary = {
	"red":    $RedZone,
	"blue":   $BlueZone,
	"green":  $GreenZone,
	"yellow": $YellowZone
}

func try_hit(color: String) -> bool:
	var zone  = zones[color]
	var notas = zone.get_overlapping_areas()

	if notas.is_empty():
		return false

	var melhor = notas[0]
	for nota in notas:
		if nota.position.y > melhor.position.y:
			melhor = nota

	if melhor.color_name == color:
		melhor.queue_free()
		return true

	return false
