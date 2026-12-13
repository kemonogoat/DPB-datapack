# v70: dragon de la fase 1 recien aparecido. Invisible, callado, invulnerable y fijo en el centro (phase_pin) hasta que suena el drop de HATE.
scoreboard players add @s dke.holdt 1
execute if score @s dke.holdt matches 1 run function dke:compat/hold_begin
execute if score @s dke.holdt matches 450.. run function dke:compat/hold_release
