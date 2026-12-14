# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v148: se acabo el tiempo de la W: vuelve a empezar a los 3 ticks (ebl/q_wt), sin castigo. Ejecutor: jugador (lo llama el mod). Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
execute unless entity @s[tag=dke.ebq.p] run return 0
scoreboard players set @s dke.ebqt 3
playsound minecraft:block.anvil.land player @s ~ ~ ~ 0.4 0.5
