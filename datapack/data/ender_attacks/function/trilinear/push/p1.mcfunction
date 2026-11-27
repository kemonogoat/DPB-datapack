# ender_attacks:trilinear/push/p1 (as jugador cerca del plano z=+40, at jugador). p = posicion respecto al plano en centibloques
execute store result score #p ender_tri run data get entity @s Pos[2] 100
scoreboard players remove #p ender_tri 4050
# banda dura (<0.6): tp hacia su lado | banda blanda (<1.6): soplo de wind charge (cada 5 ticks)
execute if score #p ender_tri matches 0..59 run tp @s ~ ~ ~0.9
execute if score #p ender_tri matches -59..-1 run tp @s ~ ~ ~-0.9
execute if score #p ender_tri matches 0..159 unless score @s ender_tri_push matches 1.. run function ender_attacks:trilinear/push/burst_pz
execute if score #p ender_tri matches -159..-1 unless score @s ender_tri_push matches 1.. run function ender_attacks:trilinear/push/burst_nz
