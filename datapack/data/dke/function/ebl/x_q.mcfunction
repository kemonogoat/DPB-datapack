# Ultimate v143: lanza al dueno del hacha el QTE de lanzarla (clic izquierdo 0,5 s; puede girar la camara). Ejecutor: hacha dke.ebx. Forzar: /function dke:ebl/x_q como el hacha
scoreboard players operation $k dke.ebl = @s dke.ebl
execute if score $qte dke.compat matches 1 as @a[tag=dke.ebl.t,gamemode=!spectator] if score @s dke.ebl = $k dke.ebl run function dke:qte/play {id:"dke_ebl_t"}
