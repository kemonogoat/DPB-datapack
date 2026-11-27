# Fase 1 (cada 5 ticks): cuando se destruyen TODOS los cristales, se quita la invulnerabilidad. No vuelve aunque se regeneren.
execute positioned 0 65 0 store result score #cr dke.compat if entity @e[type=minecraft:end_crystal,distance=..160,nbt={ShowBottom:1b}]
execute if score #cr dke.compat matches 1.. run scoreboard players set #seen dke.compat 1
execute if score #cr dke.compat matches 1.. run scoreboard players set #cz dke.compat 0
execute if score #seen dke.compat matches 1 if score #cr dke.compat matches 0 run scoreboard players add #cz dke.compat 1
execute if score #cz dke.compat matches 2.. run function dke:compat/shield_off
