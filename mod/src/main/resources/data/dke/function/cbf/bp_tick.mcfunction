# Ultimate v220: vara gigante en vuelo: avanza, golpea a jugadores a 2,4 del pecho (cbf/b_hit), se clava al tocar suelo (cbf/b_stick); 90 ticks max / ejecutor: item_display dke.cbf.bp / forzar: /function dke:force/chimera_fire
scoreboard players add @s dke.cbf 1
function dke:cbf/spin
tp @s ^ ^ ^1.4
execute at @s positioned ~ ~-0.9 ~ if entity @a[gamemode=!spectator,distance=..2.4] run return run function dke:cbf/b_hit
execute if score @s dke.cbf matches 2.. at @s unless block ~ ~ ~ #dke:osl_soft run return run function dke:cbf/b_stick
execute if score @s dke.cbf matches 90.. run function dke:cbf/vfx {c:"flash ~ ~ ~ ffa020 4 8"}
execute if score @s dke.cbf matches 90.. run kill @s
