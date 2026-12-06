# Juego de plataformas en Godot

Abre `project.godot` con Godot 4.7.2 y ejecuta la escena principal con F5. Usa **A/D** o las flechas para moverte, **Espacio** para saltar y **X** para atacar de cerca en la dirección que miras.

- **Audio.** El salto y las monedas reproducen sus propios efectos. La música empieza con el primer control de juego y se repite en bucle.
- **Vidas.** Empiezas con tres. El contacto con el enemigo o una caída resta una vida. Una caída te devuelve al inicio si quedan vidas. Al llegar a cero, se reinicia el nivel.
- **Combate.** El ataque comprueba un área corta frente al jugador con `ShapeCast2D`. El enemigo desaparece al recibir dos golpes.
- **Patrullaje.** Dos `RayCast2D` apuntan a izquierda y derecha. El enemigo cambia de sentido cuando el rayo que apunta hacia delante detecta un obstáculo sólido.
- **Shader.** `Scripts/coin_glow.gdshader` usa el tiempo para variar el color de los píxeles visibles de las monedas, conservando su transparencia. El ejemplo se escribió con ayuda de IA.

Para desplegar en Vercel usa el perfil **Web**, guarda la exportación como `WEB/index.html` y publica la carpeta `WEB`.
