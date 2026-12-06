# Ultimate v218: crea Chimera Blaze x3 (escala 6, hitbox incluida), invisible, con el modelo wildfire (mdl_mk) y alas; el mod DPB AI la baja despacio en la intro (goto 0 75.4 0 a 0.041/tick). Ejecutor: global. Forzar: /function dke:force/chimera_blaze
summon minecraft:blaze 0 92 0 {NoAI:1b,NoGravity:1b,Silent:1b,PersistenceRequired:1b,Health:500f,attributes:[{id:"minecraft:generic.max_health",base:500},{id:"minecraft:generic.scale",base:6}],Tags:["dke.cb.boss","dke.cb.sh"]}
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.boss] dke.crph 0
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.boss] dke.cba 0
scoreboard players set $hp dke.cb 5000
# la barra de Chimera reutiliza dke:raid (solo la usa la raid de Set of Fools): ocupa el 2.o puesto, justo debajo de la de Ender Dragon Prime, sin crear barras nuevas que dejen huecos
bossbar set dke:raid name {"text":"CHIMERA BLAZE","color":"red","bold":true}
bossbar set dke:raid color red
bossbar set dke:raid style progress
bossbar set dke:raid max 500
bossbar set dke:raid value 500
effect give @e[type=minecraft:blaze,tag=dke.cb.boss] minecraft:invisibility infinite 0 true
function dke:cb/mdl_mk
function dke:cb/wings_mk
function dke:cb/ai {c:"goto 0 75.4 0 0.041"}
