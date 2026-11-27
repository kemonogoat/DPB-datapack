# Ultimate v97: crea el cristal del laser y su marcador de rotacion (mira al jugador mas cercano y hacia abajo). Ejecutor: cristal de la torre. Forzar: /function dke:force/cp/t31
function dke:f1/lc_clean
execute facing 0.0 ~ 0.0 positioned ^ ^ ^5 positioned ~ ~5 ~ run summon minecraft:end_crystal ~ ~ ~ {Tags:["dke.f1lc"],ShowBottom:0b,Invulnerable:1b}
execute at @e[type=minecraft:end_crystal,tag=dke.f1lc,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["dke.f1lr","dke.f1bto"]}
execute as @e[type=minecraft:marker,tag=dke.f1lr,limit=1] at @s facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] feet run tp @s ~ ~ ~ ~ 90
function dke:f1/beam_to
execute at @e[type=minecraft:end_crystal,tag=dke.f1lc,limit=1] run particle minecraft:end_rod ~ ~ ~ 0.4 0.4 0.4 0.15 40 force @a[distance=..128]
playsound minecraft:block.bell.resonate hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 5.6 1.2
