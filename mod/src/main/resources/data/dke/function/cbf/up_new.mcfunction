# Ultimate v220: fireshot vertical: bola de fuego con estela y orbe de luz (mod), sube 1,5 bloques/tick / ejecutor: marcador dke.cbf.um / forzar: /function dke:force/chimera_fire
summon minecraft:item_display ~ ~0.3 ~ {Tags:["dke.cbf.e","dke.cbf.up","dke.cbf.un"],item:{id:"minecraft:fire_charge",count:1},billboard:"center",teleport_duration:1,brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.2f,1.2f,1.2f]}}
execute as @e[type=minecraft:item_display,tag=dke.cbf.un] run function dke:cbf/vfx {c:"trail @s ffa030 0.8 9 1.4"}
tag @e[type=minecraft:item_display,tag=dke.cbf.un] remove dke.cbf.un
function dke:cbf/vfx {c:"flash ~ ~0.3 ~ ffb040 2.5 6"}
playsound minecraft:entity.blaze.shoot hostile @a[distance=..64] ~ ~ ~ 1.5 1.2
