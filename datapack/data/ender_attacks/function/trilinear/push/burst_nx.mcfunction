# ender_attacks:trilinear/push/burst_nx (as jugador) wind charge detras de el, lanzado contra el: la explosion lo empuja lejos de la pared
execute positioned ~0.7 ~0.5 ~ run summon minecraft:wind_charge ~ ~ ~ {Motion:[-0.9,0.0,0.0]}
scoreboard players set @s ender_tri_push 5
