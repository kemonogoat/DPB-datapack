# DPB mod 1.0.69: parte de SOUL DRILL y FURIOUS DRILL (Prime)
# Ultimate v136: $ph 1 = esfera en vuelo, 4 = los bloques llegan de fuera y forman el taladro (24 ticks). Antes v133: tick de SOUL DRILL. $ph: 1 vuela desde la boca | 2 cae en diagonal (75 grados) | 3 taladra 400 ticks (20 s). Giro por fotogramas ($f +1 en vuelo, +3 al taladrar; $fa horario, $fb antihorario). Propulsor morado en la base. Ejecutor: global (p2/tick). Forzar: /function dke:force/soul_drill
scoreboard players add $t dke.sd 1
execute unless entity @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run return run function dke:sd/stop
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] run return run function dke:sd/stop
execute if score $ph dke.sd matches 1 run function dke:sd/orb_fly
execute if score $ph dke.sd matches 4 run function dke:sd/form
execute if score $ph dke.sd matches 2 run function dke:sd/fall
execute if score $ph dke.sd matches 3 run function dke:sd/drill
# Ultimate v200: $ph 5 = salto de FURIOUS DRILL hacia el jugador (fdr/jump_tick) / ejecutor: global / forzar: /function dke:force/furious_drill
execute if score $ph dke.sd matches 5 run function dke:fdr/jump_tick
execute if score $ph dke.sd matches 5 run scoreboard players add $f dke.sd 2
execute if score $ph dke.sd matches 2 run scoreboard players add $f dke.sd 1
execute if score $ph dke.sd matches 4 run scoreboard players add $f dke.sd 2
execute if score $ph dke.sd matches 3 run scoreboard players add $f dke.sd 3
# Ultimate v135: pulso: gira el doble de rapido. Forzar: /function dke:force/soul_drill
execute if score $ph dke.sd matches 3 if score $pul dke.sd matches 1.. run scoreboard players add $f dke.sd 3
scoreboard players operation $f dke.sd %= $60 dke.sd
scoreboard players operation $fa dke.sd = $f dke.sd
scoreboard players set $fb dke.sd 60
scoreboard players operation $fb dke.sd -= $f dke.sd
scoreboard players operation $fb dke.sd %= $60 dke.sd
execute as @e[type=minecraft:block_display,tag=dke.sd.b] run function dke:sd/bt
execute if score $ph dke.sd matches 4 run function dke:sd/form_push
execute unless score $ph dke.sd matches 1 unless score $ph dke.sd matches 3 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/jet
# Ultimate v136: propulsor solo mientras la base sigue fuera del suelo (los primeros 13 s de taladro). Forzar: /function dke:force/soul_drill
execute if score $ph dke.sd matches 3 if score $t dke.sd matches ..260 at @e[type=minecraft:marker,tag=dke.sd.c,limit=1] rotated as @e[type=minecraft:marker,tag=dke.sd.c,limit=1] run function dke:sd/jet
execute as @e[type=minecraft:block_display,tag=dke.sd.p] at @s run function dke:sd/p_tick
