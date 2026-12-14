# DPB mod 1.0.69: parte de GOLDEN SPEAR (Prime)
# GOLDEN SPEAR (lanza dorada de particulas flame). USO desde cualquier ataque: /execute as <jugador> run function dke:gsp/spawn
# Aparece sobre el jugador ejecutor (punta a 3,8 sobre sus pies = 2 sobre su cabeza), 1 s de espera, cae al instante y queda clavada (max. 20; al llegar se borra la mas antigua). Se borran todas con: function dke:gsp/clear
# La logica corre sola en dke:gsp/tick (enganchado en p2/tick)
execute store result score $n dke.gsp if entity @e[type=minecraft:marker,tag=dke.gsp.s]
# DPB mod 1.0.28: tambien apaga su lanza de lineas. Ejecutor: el de spawn. Forzar: /dpb attack golden_spear
execute unless score $act dke.ds matches 1 if score $n dke.gsp matches 20.. as @e[type=minecraft:marker,tag=dke.gsp.s,limit=1] at @s run dpbvfx lines spear ~ ~ ~ 8 0 FFB43D 0
execute unless score $act dke.ds matches 1 if score $n dke.gsp matches 20.. run kill @e[type=minecraft:marker,tag=dke.gsp.s,limit=1]
execute positioned ~ ~3.8 ~ run function dke:gsp/new
