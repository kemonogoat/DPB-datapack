# Ultimate v148: espera del reintento de la W; al llegar a 0 vuelve a lanzar dke_ebl_w. Ejecutor: jugador con dke.ebqt. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players remove @s dke.ebqt 1
execute if score @s dke.ebqt matches 0 if entity @s[tag=dke.ebq.p] run function dke:qte/play {id:"dke_ebl_w"}
