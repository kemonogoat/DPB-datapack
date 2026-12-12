# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v91 RAIN AMETHYST (Prime, id 29): un punto del circulo y gira $(s) grados (recursivo, cuenta $ri). Ejecutor: global, posicion = centro. Forzar: /function dke:force/rain_amethyst
$dpbvfx puff glow ^ ^0.2 ^$(r) 0 0 0 0 1 1.6 [0.75,0.35,1.0]
scoreboard players remove $ri dke.ra 1
$execute if score $ri dke.ra matches 1.. rotated ~$(s) 0 run function dke:ra/arc {r:$(r),s:$(s)}
