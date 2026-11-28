# Ultimate v148: el jugador empieza el QTE del hacha: enlace por dke.ebqi, inmune (resistencia 5, oculta) hasta fallar o terminar, y QTE de pulsar W (dke_ebl_w). Ejecutor: jugador cerca del hacha (el hacha lleva dke.ebq.cur). Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players add $qn dke.ebqi 1
scoreboard players operation @s dke.ebqi = $qn dke.ebqi
scoreboard players operation @e[type=minecraft:item_display,tag=dke.ebq.cur] dke.ebqi = $qn dke.ebqi
tag @e[type=minecraft:item_display,tag=dke.ebq.cur] add dke.ebq.on
tag @s add dke.ebq.p
tag @s remove dke.ebq.b
effect give @s minecraft:resistance infinite 4 true
playsound minecraft:block.anvil.use player @s ~ ~ ~ 1 0.6
execute if score $qte dke.compat matches 1 run function dke:qte/play {id:"dke_ebl_w"}
execute unless score $qte dke.compat matches 1 run function dke:ebl/q_w_ok
