# DPB mod 1.0.24: particulas vanilla cambiadas por VFX del mod (dpbvfx shape/puff, mismos puntos, dispersion y cantidad). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# Ultimate v192: macro a,b,c (angulos de los 3 brazos), col (color "r,g,b"): remolino horizontal alrededor de una llave (radio 1,8 y 1,1, un poco por debajo y por encima) / ejecutor: llave dke.cpk (key_fx) / forzar: automatico
$execute rotated $(a) 0 run dpbvfx puff glow ^ ^-0.8 ^1.8 0 0 0 0 1 1.6 [$(col)]
$execute rotated $(b) 0 run dpbvfx puff glow ^ ^-0.8 ^1.8 0 0 0 0 1 1.6 [$(col)]
$execute rotated $(c) 0 run dpbvfx puff glow ^ ^-0.8 ^1.8 0 0 0 0 1 1.6 [$(col)]
$execute rotated $(a) 0 run dpbvfx puff glow ^ ^0.6 ^-1.1 0 0 0 0 1 1.0 [1.0,1.0,1.0]
$execute rotated $(b) 0 run dpbvfx puff glow ^ ^0.6 ^-1.1 0 0 0 0 1 1.0 [1.0,1.0,1.0]
$execute rotated $(c) 0 run dpbvfx puff glow ^ ^0.6 ^-1.1 0 0 0 0 1 1.0 [1.0,1.0,1.0]
$execute rotated $(a) 0 run dpbvfx puff portal ^ ^ ^1.4 0 0 0 0.3 2 1 B040FF
$execute rotated $(b) 0 run dpbvfx puff portal ^ ^ ^1.4 0 0 0 0.02 1 1 C060FF
