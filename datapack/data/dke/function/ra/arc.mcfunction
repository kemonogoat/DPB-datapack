# Ultimate v91 RAIN AMETHYST (Prime, id 29): un punto del circulo y gira $(s) grados (recursivo, cuenta $ri). Ejecutor: global, posicion = centro. Forzar: /function dke:force/rain_amethyst
$particle minecraft:dust{color:[0.75,0.35,1.0],scale:1.6} ^ ^0.2 ^$(r) 0 0 0 0 1 force @a[distance=..160]
scoreboard players remove $ri dke.ra 1
$execute if score $ri dke.ra matches 1.. rotated ~$(s) 0 run function dke:ra/arc {r:$(r),s:$(s)}
