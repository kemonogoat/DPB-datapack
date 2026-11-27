# ender_attacks:trilinear/surf/heal (as marcador) si falta alguna superficie y hay un jugador a <70 bloques (chunks cargados), se vuelve a crear. Sin duplicados: solo si NO existe ninguna con ese tag
execute unless entity @a[distance=..70] run return 0
execute unless entity @e[type=minecraft:item_display,tag=tl_w0] run function ender_attacks:trilinear/surf/spawn_w0
execute unless entity @e[type=minecraft:item_display,tag=tl_w1] run function ender_attacks:trilinear/surf/spawn_w1
execute unless entity @e[type=minecraft:item_display,tag=tl_w2] run function ender_attacks:trilinear/surf/spawn_w2
execute unless entity @e[type=minecraft:item_display,tag=tl_w3] run function ender_attacks:trilinear/surf/spawn_w3
execute unless entity @e[type=minecraft:item_display,tag=tl_c0] run function ender_attacks:trilinear/surf/spawn_c0
