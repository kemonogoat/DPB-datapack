# v317: ojo de ender del ataque pasivo de 1 s de Chaos Prison. Ejecutor: contexto ya orientado hacia el jugador (facing) y 5 bloques por delante del dragon. Recta fija: NO es teledirigido.
summon minecraft:item_display ~ ~ ~ {Tags:["dke.f1eye","dke.f1eyen"],Glowing:1b,item:{id:"minecraft:ender_eye",count:1},brightness:{block:15,sky:15},glow_color_override:50287,teleport_duration:1,billboard:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[2f,2f,2f],right_rotation:[0f,0f,0f,1f]}}
tp @e[type=minecraft:item_display,tag=dke.f1eyen,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=dke.f1eyen] dke.cooldown 0
tag @e[type=minecraft:item_display,tag=dke.f1eyen] remove dke.f1eyen
playsound minecraft:entity.drowned.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
