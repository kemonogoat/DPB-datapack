# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# elige torre al azar (los 10 pilares de la isla) y un jugador al azar; la torre dispara. Ejecutor: global.
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @a remove dke.tt.pt
tag @r[predicate=dke:dragon_lair,gamemode=!spectator] add dke.tt.pt
# Ultimate v119: si tt/pre ya eligio torre (y la cargo) se usa esa. Forzar: /function dke:force/towertrident
execute unless score $pp dke.tt matches 1 store result score $pi dke.tt run random value 0..9
scoreboard players set $pp dke.tt 0
scoreboard players add $id dke.tt 1
execute if score $pi dke.tt matches 0 positioned 42 320 0 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 1 positioned 34 320 25 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 2 positioned 13 320 40 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 3 positioned -13 320 40 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 4 positioned -34 320 25 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 5 positioned -42 320 0 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 6 positioned -34 320 -25 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 7 positioned -13 320 -40 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 8 positioned 13 320 -40 positioned over motion_blocking run function dke:tt/spawn
execute if score $pi dke.tt matches 9 positioned 34 320 -25 positioned over motion_blocking run function dke:tt/spawn
