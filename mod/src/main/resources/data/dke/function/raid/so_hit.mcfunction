# Ultimate v172: la particula del pincho llega al inicio del rayo: suelta el rayo que la esperaba (sp_go) y desaparece / ejecutor: marcador dke.rso, en el destino / forzar: automatico (so_mv)
execute as @e[type=minecraft:marker,tag=dke.rsw,distance=..3,sort=nearest,limit=1] at @s run function dke:raid/sp_go
kill @s
