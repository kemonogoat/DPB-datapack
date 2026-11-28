# Ultimate v149: el brillo alterna mas rapido: rojo/negro cada 4 ticks (antes 10). Ejecutor: item_display dke.ebq. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave
# Ultimate v148: hacha clavada: brillo que alterna negro/rojo cada 10 ticks; un jugador a 3,5 bloques de la cabeza (C = hacha -3,75 -4,74) empieza el QTE (ebl/q_engage); sin usar desaparece a los 140 ticks. Ejecutor: item_display dke.ebq. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players add @s dke.ebx 1
scoreboard players operation $m dke.ebx = @s dke.ebx
scoreboard players set $20 dke.ebx 8
scoreboard players operation $m dke.ebx %= $20 dke.ebx
execute if score $m dke.ebx matches 0 run data merge entity @s {Glowing:1b,glow_color_override:16711680}
execute if score $m dke.ebx matches 4 run data merge entity @s {Glowing:1b,glow_color_override:1052688}
execute if score $m dke.ebx matches 0 positioned ~-3.75 ~-4.74 ~ run particle minecraft:dust{color:[0.9,0.05,0.05],scale:1.5} ~ ~0.5 ~ 0.6 0.4 0.6 0 8 force @a[distance=..64]
# seguridad: si el jugador se fue o murio, el hacha enlazada se borra a los 30 s
execute if entity @s[tag=dke.ebq.on] if score @s dke.ebx matches 600.. run kill @s
execute if entity @s[tag=dke.ebq.on] run return 0
tag @s add dke.ebq.cur
execute positioned ~-3.75 ~-4.74 ~ as @p[distance=..3.5,gamemode=!spectator,tag=!dke.ebq.p] run function dke:ebl/q_engage
tag @s remove dke.ebq.cur
execute if entity @s[tag=dke.ebq.on] run return 0
execute if score @s dke.ebx matches 140.. positioned ~-3.75 ~-4.74 ~ run particle minecraft:smoke ~ ~1 ~ 0.6 0.8 0.6 0.02 30 force @a[distance=..64]
execute if score @s dke.ebx matches 140.. run kill @s
