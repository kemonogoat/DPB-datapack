# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> 2E9BFF, blanco -> FFA62E; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# linea 3D hasta la torre: wax_off (1 por bloque, solo en los ticks de renovacion $pr=1) y dano 2 (dke:cable) cada 10 ticks por jugador
scoreboard players add $n dke.tt 1
# DPB mod 1.0.4: el cable son mini rayos de neon del mod (boltline, un tramo por bloque, se renueva cada 6 ticks) en vez de particulas / forzar: /function dke:force/towertrident
execute if score $pr dke.tt matches 1 run dpbvfx boltline ~ ~ ~ ^ ^ ^1 2e9bff 7
# Ultimate v119: pulsos que viajan por el cable (cada 12 bloques). Forzar: /function dke:force/towertrident
scoreboard players operation $cq dke.tt = $n dke.tt
scoreboard players operation $cq dke.tt %= $12 dke.tt
execute if score $cq dke.tt = $cp dke.tt run function dke:tt/pulse with storage dke:tt fx
execute as @a[gamemode=!spectator,distance=..1.3] unless score @s dke.ttc matches 1.. run function dke:tt/zap
execute if entity @e[type=minecraft:marker,tag=dke.tt.s,distance=..1.3,limit=1] run return 0
execute unless score $n dke.tt matches 220.. positioned ^ ^ ^1 run function dke:tt/ray
