# Ultimate v99: particulas forzadas solo a jugadores a <=96 bloques (rendimiento). Ejecutor: igual que abajo. Forzar: /function dke:force/cp/all_a o all_t
# v350: impacto del ojo de ender del dragon de Chaos Prison: explosion de 10 HP (5 corazones) de dano tipo explosion. Ejecutor: el ojo
playsound entity.ender_eye.death block @a[predicate=dke:dragon_lair] ~ ~ ~ 2.1 1
playsound entity.dragon_fireball.explode block @a[predicate=dke:dragon_lair] ~ ~ ~ 1.4 1
particle portal ~ ~ ~ 2 2 2 0.1 15 normal
particle explosion ~ ~ ~ 2 2 2 0 5 force @a[distance=..96]
execute as @a[distance=..5,gamemode=!creative,gamemode=!spectator] run damage @s 10.0 minecraft:explosion
kill @s
