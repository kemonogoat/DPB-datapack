# Ultimate v192: macro a,b,c (angulos de los 3 brazos), col (color "r,g,b"): remolino horizontal alrededor de una llave (radio 1,8 y 1,1, un poco por debajo y por encima) / ejecutor: llave dke.cpk (key_fx) / forzar: automatico
$execute rotated $(a) 0 run particle minecraft:dust{color:[$(col)],scale:1.6} ^ ^-0.8 ^1.8 0 0 0 0 1 force @a[distance=..200]
$execute rotated $(b) 0 run particle minecraft:dust{color:[$(col)],scale:1.6} ^ ^-0.8 ^1.8 0 0 0 0 1 force @a[distance=..200]
$execute rotated $(c) 0 run particle minecraft:dust{color:[$(col)],scale:1.6} ^ ^-0.8 ^1.8 0 0 0 0 1 force @a[distance=..200]
$execute rotated $(a) 0 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.0} ^ ^0.6 ^-1.1 0 0 0 0 1 force @a[distance=..200]
$execute rotated $(b) 0 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.0} ^ ^0.6 ^-1.1 0 0 0 0 1 force @a[distance=..200]
$execute rotated $(c) 0 run particle minecraft:dust{color:[1.0,1.0,1.0],scale:1.0} ^ ^0.6 ^-1.1 0 0 0 0 1 force @a[distance=..200]
$execute rotated $(a) 0 run particle minecraft:portal ^ ^ ^1.4 0 0 0 0.3 2 force @a[distance=..200]
$execute rotated $(b) 0 run particle minecraft:reverse_portal ^ ^ ^1.4 0 0 0 0.02 1 force @a[distance=..200]
