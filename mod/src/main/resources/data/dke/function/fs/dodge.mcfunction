# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# ejecutor: dragon, en su posicion. Dodge (dg/go: 0,5 s a velocidad x6 y sonido) y deja 3 shulkers donde estaba (a los lados y debajo). v285: disparan escalonados, el 1.o a 1 s, el 2.o 0,5 s despues y el 3.o 0,5 s despues (indice $fsi -> dke.crt)
scoreboard players set $fsi dke.fs 0
execute positioned ^9 ^-2 ^ run function dke:fs/sh_spawn
scoreboard players set $fsi dke.fs 1
execute positioned ^-9 ^-2 ^ run function dke:fs/sh_spawn
scoreboard players set $fsi dke.fs 2
execute positioned ^ ^-5 ^ run function dke:fs/sh_spawn
function dke:dg/go
