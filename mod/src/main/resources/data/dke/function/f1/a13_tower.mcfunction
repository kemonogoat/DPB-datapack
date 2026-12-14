# DPB mod 1.0.69: parte de HYPERCHARGE (CP) (Chaos Prison)
# La torre regenerada (dke.f1hc) repite el abanico de 7 sonic booms (t16) sin descanso mientras dure la hiper carga. $tt solo lo usa esta funcion ($big=1 congela las torres normales)
scoreboard players add $tt dke.f1 1
execute as @e[type=minecraft:end_crystal,tag=dke.f1hc,limit=1] at @s run function dke:f1/t16
execute if score $tt dke.f1 matches 63.. run scoreboard players set $tt dke.f1 0
