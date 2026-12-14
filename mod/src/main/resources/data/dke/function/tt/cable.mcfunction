# DPB mod 1.0.69: parte de TOWERTRIDENT (Prime)
# ejecutor: marcador del cable, en el extremo del tridente, ya orientado a la torre. dke.ttf = ticks de vida (140).
scoreboard players remove @s dke.ttf 1
execute if score @s dke.ttf matches 0 run return run function dke:tt/cable_off
scoreboard players operation $pr dke.tt = @s dke.ttf
scoreboard players set $6 dke.tt 6
scoreboard players operation $pr dke.tt %= $6 dke.tt
execute store success score $pr dke.tt if score $pr dke.tt matches 0
scoreboard players operation $zp dke.tt = @s dke.ttf
scoreboard players operation $zp dke.tt %= $2t dke.tt
execute store success score $zp dke.tt if score $zp dke.tt matches 0
execute if score @s dke.ttf matches 60 run function dke:tt/elec_k
# Ultimate v119: fase del pulso que viaja por el cable. Forzar: /function dke:force/towertrident
scoreboard players operation $cp dke.tt = @s dke.ttf
scoreboard players set $12 dke.tt 12
scoreboard players operation $cp dke.tt %= $12 dke.tt
scoreboard players set $n dke.tt 0
execute if score $pr dke.tt matches 1 run function dke:tt/ray
execute unless score $pr dke.tt matches 1 if score $zp dke.tt matches 1 run function dke:tt/ray
