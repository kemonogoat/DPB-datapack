# DPB mod 1.0.69: parte de FURIOUS HYPERCHARGE (Prime)
# ejecutor: jugador cercano al marcador. Alineada: |dx|,|dz| <= 1.7; girada: |dx|+|dz| <= 2.4
execute store result score #px ender_grid run data get entity @s Pos[0] 100
execute store result score #pz ender_grid run data get entity @s Pos[2] 100
scoreboard players operation #dx ender_grid = #px ender_grid
scoreboard players operation #dx ender_grid -= #mx ender_grid
execute if score #dx ender_grid matches ..-1 run scoreboard players operation #dx ender_grid *= $m1 dke.hc
scoreboard players operation #dz ender_grid = #pz ender_grid
scoreboard players operation #dz ender_grid -= #mz ender_grid
execute if score #dz ender_grid matches ..-1 run scoreboard players operation #dz ender_grid *= $m1 dke.hc
scoreboard players set #in ender_grid 0
execute if score #variant ender_grid matches 0 if score #dx ender_grid matches ..170 if score #dz ender_grid matches ..170 run scoreboard players set #in ender_grid 1
scoreboard players operation #ds ender_grid = #dx ender_grid
scoreboard players operation #ds ender_grid += #dz ender_grid
execute if score #variant ender_grid matches 1 if score #ds ender_grid matches ..240 run scoreboard players set #in ender_grid 1
execute if score #in ender_grid matches 1 run function dke:hc/spear
