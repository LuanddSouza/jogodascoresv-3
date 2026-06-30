extends Node

# Sinal emitido quando uma tecla de cor é pressionada
signal color_pressed(color: String)

# Mapeamento de teclas → cores
# D=vermelho, F=azul, J=verde, K=amarelo
# Teclas agrupadas em blocos para facilitar para idosos
const KEY_MAP = {
	KEY_Z: "red",
	KEY_X: "blue",
	KEY_C: "green",
	KEY_V: "yellow"
}

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		if KEY_MAP.has(event.keycode):
			var color = KEY_MAP[event.keycode]
			color_pressed.emit(color)
			print("Tecla pressionada: ", color)  # debug
