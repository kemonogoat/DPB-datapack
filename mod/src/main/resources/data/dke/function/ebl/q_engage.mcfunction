# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.31: QTE propio del mod (/dpbqte) en vez de qte_engine; W 12 veces en 60 ticks (3 s), quieto mientras dura (freeze). Ejecutor: el de siempre. Forzar: /function dke:force/ender_blade
# Ultimate v151: empieza la cuenta de 4 s (dke.ebqw 80) para sacar el hacha; si se acaba, castigo (ebl/q_pen). Ejecutor: jugador. Forzar: /function dke:force/ender_blade y clic derecho al hacha
# Ultimate v150: el jugador toma el id del hacha (ya lo tiene desde que aparece) y se borran el texto y la interaccion. Ejecutor: jugador que hizo clic derecho (el hacha lleva dke.ebq.cur). Forzar: /function dke:force/ender_blade y clic derecho al hacha
# Ultimate v148: el jugador empieza el QTE del hacha: enlace por dke.ebqi, inmune (resistencia 5, oculta) hasta fallar o terminar, y QTE de pulsar W (dke_ebl_w). Ejecutor: jugador cerca del hacha (el hacha lleva dke.ebq.cur). Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players set @s dke.ebqw 80
scoreboard players operation @s dke.ebqi = @e[type=minecraft:item_display,tag=dke.ebq.cur,limit=1] dke.ebqi
scoreboard players operation $k dke.ebx = @s dke.ebqi
execute as @e[tag=dke.ebq.txt] if score @s dke.ebqi = $k dke.ebx run kill @s
execute as @e[tag=dke.ebq.int] if score @s dke.ebqi = $k dke.ebx run kill @s
tag @e[type=minecraft:item_display,tag=dke.ebq.cur] add dke.ebq.on
tag @s add dke.ebq.p
tag @s remove dke.ebq.b
effect give @s minecraft:resistance infinite 4 true
playsound minecraft:block.anvil.use player @s ~ ~ ~ 1 0.6
execute if score $qte dke.compat matches 1 run dpbqte play @s mash w 60 12 dke:ebl/q_w_ok dke:ebl/q_w_retry freeze
execute unless score $qte dke.compat matches 1 run function dke:ebl/q_w_ok
