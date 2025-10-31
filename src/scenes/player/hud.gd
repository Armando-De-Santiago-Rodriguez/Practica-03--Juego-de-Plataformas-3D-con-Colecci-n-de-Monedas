extends Control

@onready var coin_label: Label = $CoinLabel

func _ready():
	# Conectamos la función update_coins a la señal global
	GameManager.coins_updated.connect(update_coins)
	# Actualizamos el valor inicial al empezar
	update_coins(GameManager.current_coins)

func update_coins(count: int):
	coin_label.text = "Gorros: %s" % count
