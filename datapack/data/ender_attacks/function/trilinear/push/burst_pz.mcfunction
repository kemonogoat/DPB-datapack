# ender_attacks:trilinear/push/burst_pz (as jugador) wind charge detras de el, lanzado contra el: la explosion lo empuja lejos de la pared
execute positioned ~ ~0.5 ~-0.7 run summon minecraft:wind_charge ~ ~ ~ {Motion:[0.0,0.0,0.9]}
scoreboard players set @s ender_tri_push 5
