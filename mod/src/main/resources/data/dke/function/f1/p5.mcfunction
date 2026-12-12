scoreboard players set $p5 dke.f1 0
tag @p[gamemode=!spectator,predicate=dke:dragon_lair] add dke.f1t
# v317: antes bola de fuego ultra (shoot_ultra); ahora 1 ojo de ender recto (no teledirigido)
execute positioned ~ ~1 ~ facing entity @a[tag=dke.f1t,limit=1] feet positioned ^ ^ ^5 run function dke:f1/eye_fire
function dke:f1/untag
