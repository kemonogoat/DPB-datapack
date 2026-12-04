# Ultimate v198: a24 HUEVO DE CREEPER: lanza un huevo de creeper al jugador; al caer sale un creeper (no explota: Fuse 32767, ExplosionRadius 0) que le tira 5 TNT encendidas (f1/x5t_fire: TNT dke.fxt, explosion falsa sin romper bloques) y luego desaparece / ejecutor: dragon / forzar: /function dke:force/cp/a24
execute if score $t dke.f1 matches 1 run scoreboard players set $cr dke.f1 0
execute if score $t dke.f1 matches 1 run function dke:cpn/eg_throw
execute as @e[type=minecraft:snowball,tag=dke.cpneg,limit=1] at @s run function dke:cpn/eg_fly
execute if score $t dke.f1 matches 2.. if score $cr dke.f1 matches 0 unless entity @e[type=minecraft:snowball,tag=dke.cpneg,limit=1] as @e[type=minecraft:marker,tag=dke.cpnem,limit=1] at @s run function dke:cpn/eg_land
execute if score $cr dke.f1 matches 1 run function dke:cpn/cr_tick
execute if score $t dke.f1 matches 2.. if score $cr dke.f1 matches 0 unless entity @e[type=minecraft:marker,tag=dke.cpnem,limit=1] run function dke:f1/atk_end
execute if score $t dke.f1 matches 600.. run function dke:f1/atk_end
