# v34: FURIOUS HYPERCHARGE. Ejecutor: dragon. Fase 1: enderman mutante con glow morado; si no muere en 60 s (1200 ticks) arranca la secuencia (5 ender grid + los 8 ataques en cadena + furious fission + dive final)
execute if score $hca dke.hc matches 1.. run return 0
execute unless entity @a[predicate=dke:dragon_lair,gamemode=!spectator,limit=1] run return 0
scoreboard players set $hca dke.hc 1
scoreboard players set $hcb dke.hc 1
scoreboard players set $hct dke.hc 0
scoreboard players set $hcbz dke.hc 1
team add dke_hc
team modify dke_hc color dark_purple
kill @e[tag=dke.hce]
function dke:hc/pick_t
execute at @a[tag=dke.hct,limit=1] run summon mutantmonsters:mutant_enderman ~ ~ ~ {Tags:["dke.hce"],Glowing:1b,PersistenceRequired:1b}
team join dke_hc @e[tag=dke.hce]
title @a[predicate=dke:dragon_lair] actionbar {"text":"WARNING: FURIOUS HYPERCHARGE INCOMING","color":"light_purple","bold":true}
playsound minecraft:entity.enderman.scream hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.6
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5 0.7
