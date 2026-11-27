# Ultimate v119: efectos del ghast mina: aura que late cada vez mas rapido (latidos a 120, 180, 220, 250, 270, 285, 295 y cada 3 ticks en la carga), zona de peligro en el suelo durante la carga. Ejecutor: ghast (dke.gm). Forzar: /function dke:force/ghastmine
execute if score @s dke.gm matches 120 run function dke:gm/pulse
execute if score @s dke.gm matches 180 run function dke:gm/pulse
execute if score @s dke.gm matches 220 run function dke:gm/pulse
execute if score @s dke.gm matches 250 run function dke:gm/pulse
execute if score @s dke.gm matches 270 run function dke:gm/pulse
execute if score @s dke.gm matches 285 run function dke:gm/pulse
execute if score @s dke.gm matches 295 run function dke:gm/pulse
execute if score @s dke.gm matches 300 run function dke:gm/pulse
execute if score @s dke.gm matches 303 run function dke:gm/pulse
execute if score @s dke.gm matches 306 run function dke:gm/pulse
execute if score @s dke.gm matches 309 run function dke:gm/pulse
execute if score @s dke.gm matches 312 run function dke:gm/pulse
execute if score @s dke.gm matches 315 run function dke:gm/pulse
execute if score @s dke.gm matches 318 run function dke:gm/pulse
execute if score @s dke.gm matches 321 run function dke:gm/pulse
execute if score @s dke.gm matches 324 run function dke:gm/pulse
execute if score @s dke.gm matches 327 run function dke:gm/pulse
execute if score @s dke.gm matches 330 run function dke:gm/pulse
execute if score @s dke.gm matches 333 run function dke:gm/pulse
execute if score @s dke.gm matches 336 run function dke:gm/pulse
execute if score @s dke.gm matches 339 run function dke:gm/pulse
execute if score @s dke.gm matches 300..339 positioned over motion_blocking run function dke:gm/zone
