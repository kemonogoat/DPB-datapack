# DPB mod 1.0.69: parte de FURIOUS DIVE (Prime)
# v58 ejecutor: dragon cerca del centro cuando un beacon del furious dive vuelve y explota. Guarda su vida (x10) para anular el dano de la explosion ($fdrs = 5 ticks de restauracion) y dispara 3 beacons como el furious virtue (centro hacia el jugador mas cercano y +-30 grados). Con 4 brazos a la vez solo dispara una vez
execute if score $fdrs dke.sq matches 1.. run return run scoreboard players set $fdrs dke.sq 5
execute store result score $fdhp dke.sq run dpbhook dget health 10
scoreboard players set $fdrs dke.sq 5
execute if entity @a[gamemode=!spectator,predicate=dke:dragon_lair,limit=1] positioned over motion_blocking facing entity @p[gamemode=!spectator,predicate=dke:dragon_lair] feet rotated ~ 0 run function dke:vrt/launch_go_f
