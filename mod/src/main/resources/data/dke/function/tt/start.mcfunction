# DPB mod 1.0.69: ATAQUE TOWERTRIDENT | Prime (fase 3) | id 13
# DPB mod 1.0.69: ATAQUE que hace: 3 torres disparan tridentes; de cada tridente clavado sale un cable a su torre que quema 7 s / ejecutor: dragon (solo marca) / forzar: /dpb attack towertrident
# TOWERTRIDENT (v193). Ejecutor: dragon (solo lo marca). 3 torres (al azar) disparan un tridente cada 1 s hacia un jugador; el tridente se clava y de el sale un cable hasta la torre que lo disparo; el cable dura 7 s y quema (2 de dano cada 10 ticks, dke:cable). Fin del ataque cuando se apaga el ultimo cable.
execute if score $ta dke.tt matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
tag @s add trueEnding_inattack
tag @s add dke.tt.mark
kill @e[tag=dke.tt]
scoreboard players set $ta dke.tt 1
scoreboard players set $id dke.tt 0
execute if predicate dke:chance40 run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.8 1.2
# Ultimate v119: colores. Forzar: /function dke:force/towertrident
function dke:tt/colors
