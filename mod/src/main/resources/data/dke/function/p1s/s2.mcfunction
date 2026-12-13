# DPB mod 1.0.42: el ojo late y lleva aura de orbe (p1s/eye_pulse) / ejecutor: servidor (p1s/tick) / forzar: automatico (etapa 2)
# Ultimate v160: etapa 2: el ojo de ender espera en el centro hasta que un jugador lo golpea (interaccion dke.p1ei) o le dispara (shulker dke.p1eh: vida o advancement) -> eye_go. Si falta, se vuelve a crear / ejecutor: servidor (p1s/tick) / forzar: function dke:p1s/eye_go
execute if entity @e[type=minecraft:interaction,tag=dke.p1ei,nbt={attack:{}},limit=1] run return run function dke:p1s/eye_go
execute if entity @e[type=minecraft:shulker,tag=dke.p1eh,nbt=!{Health:1000.0f},limit=1] run return run function dke:p1s/eye_go
execute as @e[type=minecraft:shulker,tag=dke.p1eh] run data modify entity @s Health set value 1000.0f
execute unless entity @e[type=minecraft:item_display,tag=dke.p1star,limit=1] run function dke:p1s/eye_spawn
execute unless entity @e[type=minecraft:shulker,tag=dke.p1eh,limit=1] run function dke:p1s/eye_spawn
scoreboard players add $p1q dke.compat 1
execute as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run function dke:p1s/eye_pulse {k:0.5,s:1.6}
# DPB mod 1.0.34: aura VFX del ojo mientras espera el golpe (sin particulas vanilla) / ejecutor: servidor / forzar: /dpb skip raid
execute if score 10tick trueEnding_clock matches 1 as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run dpbvfx lines eye ~ ~ ~ 1.2 0 9e1cf2 14
execute if score 20tick trueEnding_clock matches 1 as @e[type=minecraft:item_display,tag=dke.p1star,limit=1] at @s run playsound minecraft:block.respawn_anchor.ambient hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2 0.6 0.2
