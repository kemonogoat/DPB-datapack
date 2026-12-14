# DPB mod 1.0.69: parte de EYE DASH y FURIOUS EYE DASH (Prime; tambien el cofre de Set of Fools)
# DPB mod 1.0.42: datos del ojo hijo: posicion en centesimas, velocidad hacia el marcador dke.edh.tmp, salto 0.5 y nivel $l / ejecutor: ojo nuevo dke.edh.en / forzar: /dpbhook chest eye y dejarse golpear 3 veces
tag @s remove dke.edh.en
execute store result score @s dke.fmx run data get entity @s Pos[0] 100
execute store result score @s dke.fmy run dpbhook dget y 100
execute store result score @s dke.fmz run data get entity @s Pos[2] 100
execute store result score @s dke.fmvx run data get entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] Pos[0] 100
execute store result score @s dke.fmvz run data get entity @e[type=minecraft:marker,tag=dke.edh.tmp,limit=1] Pos[2] 100
scoreboard players operation @s dke.fmvx -= @s dke.fmx
scoreboard players operation @s dke.fmvz -= @s dke.fmz
scoreboard players set @s dke.fmvy 50
scoreboard players set @s dke.edh 0
scoreboard players set @s dke.edht 0
scoreboard players operation @s dke.edhl = $l dke.edh
