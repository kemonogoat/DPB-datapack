# Ultimate v98: antes de subir el laser se toma la ultima posicion del jugador mas cercano y la direccion queda fija. Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t31
execute as @e[type=minecraft:marker,tag=dke.f1lr,limit=1] at @s facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] feet run tp @s ~ ~ ~ ~ 90
# Ultimate v97: sonidos del disparo (los mismos que el laser del dragon). Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t31
playsound minecraft:entity.evoker.prepare_summon hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.5
playsound minecraft:entity.enderman.stare hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.5
playsound minecraft:ambient.basalt_deltas.mood hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.8
playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 0.5
