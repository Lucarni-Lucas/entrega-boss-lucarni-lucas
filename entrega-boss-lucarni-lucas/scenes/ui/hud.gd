extends CanvasLayer
class_name Hud

@export var con_tiempo := true
@export var con_plata := true
@export var color_sombra_escudo := Color("74d4ff")

var _segundos := -1
var _vida_actual := 0
var _blindaje := 0

@onready var _tiempo: Label = $Tiempo
@onready var _vida := $Vida
@onready var _numero: Label = $Numero/Texto
@onready var _plata: Control = $Plata
@onready var _texto_plata: Label = $Plata/Fila/Texto
@onready var _combo := $Combo


func _ready() -> void:
	_tiempo.visible = con_tiempo
	_plata.visible = con_plata


func _on_partida_tiempo_cambio(restante: float) -> void:
	var segundos := ceili(restante)
	if segundos == _segundos:
		return
	_segundos = segundos
	@warning_ignore("integer_division")
	_tiempo.text = "%d:%02d" % [segundos / 60, segundos % 60]


func _on_player_vida_cambio(actual: int, maximo: int) -> void:
	_vida.mostrar(actual, maximo)
	_vida_actual = actual
	_mostrar_numero()


func _on_player_escudo_cambio(activo: bool) -> void:
	_vida.mostrar_escudo(activo)
	if activo:
		_numero.add_theme_color_override(&"font_shadow_color", color_sombra_escudo)
	else:
		_numero.remove_theme_color_override(&"font_shadow_color")


func _on_player_blindaje_cambio(actual: int, _maximo: int) -> void:
	_vida.mostrar_blindaje(actual)
	_blindaje = actual
	_mostrar_numero()


func _mostrar_numero() -> void:
	_numero.text = str(_vida_actual + _blindaje)


func _on_player_energia_gp_cambio(actual: float, minima: float, maxima: float) -> void:
	_vida.mostrar_energia(actual / maxima, minima / maxima)


func _on_plata_cambio(cantidad: int) -> void:
	_texto_plata.text = str(cantidad)
	_plata.reset_size.call_deferred()


func resaltar_energia(resaltar: bool) -> void:
	_vida.resaltar_energia = resaltar


func mostrar_combo_de_ejemplo(valor: int) -> void:
	_combo.mostrar_ejemplo(valor)


func resaltar_combo(resaltar: bool) -> void:
	_combo.resaltar(resaltar)


func ocultar_combo() -> void:
	_combo.reiniciar()
