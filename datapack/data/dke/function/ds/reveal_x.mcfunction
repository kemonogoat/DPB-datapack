# marca tambien las torres que no estan en el recorrido (columna blanca)
tag @e[type=minecraft:marker,tag=dke.ds.ex] add dke.ds.cx
execute as @e[type=minecraft:marker,tag=dke.ds.ex] at @s run playsound minecraft:block.beacon.activate hostile @a[distance=..250] ~ ~ ~ 4.2 1.0
execute as @e[type=minecraft:marker,tag=dke.ds.ex] at @s run particle end_rod ~ ~ ~ 1 1 1 0.3 40 force @a[distance=..250]
