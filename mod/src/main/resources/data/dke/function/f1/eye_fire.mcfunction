# DPB mod 1.0.51: el disparo pasivo es una TNT animada (lines tnt: gira, parpadea, brillo rojo, estela y humo) en vez del atomo / ejecutor: dragon / forzar: automatico en Chaos Prison (f1/passives)
# v317: ojo de ender del ataque pasivo de 1 s de Chaos Prison. Ejecutor: contexto ya orientado hacia el jugador (facing) y 5 bloques por delante del dragon. Recta fija: NO es teledirigido.
# DPB mod 1.0.33: el proyectil es un item_display VACIO (sin ojo de ender): lo que se ve es el atomo de lineas que dibuja f1/eye_tick (lines atom). Ejecutor: contexto orientado al jugador. Forzar: /dpb attack cp/all_a
summon minecraft:item_display ~ ~ ~ {Tags:["dke.f1eye","dke.f1eyen"],teleport_duration:1}
tp @e[type=minecraft:item_display,tag=dke.f1eyen,limit=1] ~ ~ ~ ~ ~
scoreboard players set @e[type=minecraft:item_display,tag=dke.f1eyen] dke.cooldown 0
execute as @e[type=minecraft:item_display,tag=dke.f1eyen,limit=1] at @s run dpbvfx lines tnt ~ ~ ~ 1 0 FF2A1A 80
tag @e[type=minecraft:item_display,tag=dke.f1eyen] remove dke.f1eyen
playsound minecraft:entity.tnt.primed hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1.2
playsound minecraft:entity.drowned.shoot hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
