# DPB mod 1.0.69: parte de FURIOUS SHOT (Prime)
# DPB mod 1.0.33: colores complementarios (morado -> FF2E4D, blanco -> 2EFFD9; kit/tools/gen_colors.py). Ejecutor: el de siempre. Forzar: el ataque de esta carpeta
# crea un shulker de FURIOUS SHOT en la posicion de contexto (invulnerable, glow amarillo como el de fuego)
summon minecraft:shulker ~ ~ ~ {NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,Glowing:1b,Color:10b,Peek:100b,AttachFace:0b,PersistenceRequired:1b,Health:1000f,attributes:[{id:"minecraft:generic.max_health",base:1000}],Tags:["dke.fs.sh","dke.fs.new"]}
# v287/v288: variante del ataque entero ($fsv, tirada 50 % en fs/start; todos los shulkers del ataque son de la misma variante): 0 fuego (glow amarillo, 1 disparo de 20) / 1 hielo (glow azul claro, rafaga de 3 balas de 4)
scoreboard players operation @e[type=minecraft:shulker,tag=dke.fs.new] dke.crv = $fsv dke.fs
team join dke_cr_fire @e[type=minecraft:shulker,tag=dke.fs.new,scores={dke.crv=0}]
team join dke_cr_fire @e[type=minecraft:shulker,tag=dke.fs.new,scores={dke.crv=3}]
team join dke_cr_ice @e[type=minecraft:shulker,tag=dke.fs.new,scores={dke.crv=4}]
data modify entity @e[type=minecraft:shulker,tag=dke.fs.new,scores={dke.crv=4},limit=1] Color set value 3b
team join dke_cr_ice @e[type=minecraft:shulker,tag=dke.fs.new,scores={dke.crv=1}]
data modify entity @e[type=minecraft:shulker,tag=dke.fs.new,scores={dke.crv=1},limit=1] Color set value 3b
scoreboard players set @e[type=minecraft:shulker,tag=dke.fs.new] dke.crw 0
scoreboard players operation @e[type=minecraft:shulker,tag=dke.fs.new] dke.crt = $fsi dke.fs
tag @e[type=minecraft:shulker,tag=dke.fs.new] remove dke.fs.new

# DPB mod 1.0: FURIOUS SHOT sin particulas vanilla: solo los efectos del mod (destello al aparecer; el disparo es el rayo de cr/ray) / ejecutor: shulker / forzar: /function dke:force/furious_shot
function dke:dv/c {c:"flash ~ ~0.5 ~ ff2e4d 1.6 8"}
