# tornado:seat/remount   (as seat, at seat)
# Vuelve a montar al dueno del asiento si se bajo (por ejemplo al agacharse).
# Solo si esta cerca: un jugador que murio y reaparecio lejos no se vuelve a montar.
tag @s add tornado_cur
execute as @a[tag=tornado_caught,distance=..11] if score @s tornado_id = @e[type=minecraft:armor_stand,tag=tornado_cur,limit=1] tornado_id run ride @s mount @e[type=minecraft:armor_stand,tag=tornado_cur,limit=1]
tag @s remove tornado_cur
