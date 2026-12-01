# Ultimate v163: ISLA JARDIN: empieza a cubrir la isla central de pasto (anillo desde el centro hacia afuera y barrido final); sin animales si $first = 0 / ejecutor: servidor / forzar: function dke:isl/green
scoreboard players set $md dke.isl 1
function dke:isl/begin
# zonas de luz: 30 centros al azar; cerca de ellos hay mucho mas glowstone (partes claras y partes oscuras)
execute in minecraft:the_end run kill @e[type=minecraft:marker,tag=dke.isl.lc]
scoreboard players set #i dke.isl 30
function dke:isl/lc_loop
