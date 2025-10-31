# coin.gd
extends Area3D

# Referencias a los nodos que necesitamos manipular
@onready var sound_player: AudioStreamPlayer3D = $AudioStreamPlayer3D
@onready var mesh: MeshInstance3D = $hat # Asegúrate de que tu malla se llame así
@onready var collision: CollisionShape3D = $CollisionShape3D # Y tu colisión también

func _on_body_entered(body):
	if body.is_in_group("player"):
		# 1. Desactivamos la colisión para no poder agarrarla de nuevo.
		# Usamos "set_deferred" porque es más seguro dentro de un proceso de físicas.
		collision.set_deferred("disabled", true)
		
		# 2. Ocultamos la malla para que parezca que desapareció.
		mesh.hide()
		
		# 3. Aumentamos el contador de monedas.
		GameManager.current_coins += 1
		
		# 4. Reproducimos el sonido.
		sound_player.play()
		
		# 5. CONECTAMOS la señal "finished" del sonido a la función queue_free.
		# Esto significa: "Cuando termines de reproducirte, destrúyete".
		sound_player.finished.connect(queue_free)
