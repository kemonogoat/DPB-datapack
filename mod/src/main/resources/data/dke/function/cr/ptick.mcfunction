# DPB mod 1.0.69: parte de CRYSTAL RAID: blazes/breezes de la raid (Set of Fools)
# CRYSTAL RAID del dragon, ahora PASIVO (v260, como omnitrident). Llamado cada tick desde p2/tick. 1 amatista cada 2 s ($crcd, ticks) hacia un jugador al azar. No dispara mientras exista un shulker morado (su ataque dura hasta que acabe o lo destruyan). Si lo destruye el jugador: 10 s de cooldown (cr/sh_die); si acaba solo: vuelve al ritmo normal (cr/st6). Interruptor: $p2cr dke.compat
# v333: nunca durante la secuencia del huevo / dialogo de interludio (dke.seq=1 / $seq): ahi no debe haber amatistas ni blaze/breeze del Crystal Raid
execute if score $seq dke.compat matches 1 run return run function dke:cr/reset
execute if entity @e[type=minecraft:ender_dragon,tag=!trueEnding_mirrordragon,scores={dke.seq=1},limit=1] run return run function dke:cr/reset
execute unless score $crcd dke.cr matches 0.. run scoreboard players set $crcd dke.cr 40
execute unless score $p2cr dke.compat matches 1 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] run return 0
execute if score $st dke.cb matches 1.. run return 0
execute if entity @e[tag=dke.cr.sh,tag=!dke.st,limit=1] run return 0
execute if score $crcd dke.cr matches 1.. run scoreboard players remove $crcd dke.cr 1
# Ultimate v123: MODO TEST: el Crystal Raid solo sale con force/crystal_raid ($crf = 1). Activar: /function dke:test/on
execute if score $test dke.compat matches 1 unless score $crf dke.cr matches 1 if score $crcd dke.cr matches 0 run scoreboard players set $crcd dke.cr 40
execute if score $crcd dke.cr matches 0 run scoreboard players set $crf dke.cr 0
execute if score $crcd dke.cr matches 0 if entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] at @s run function dke:cr/fire
