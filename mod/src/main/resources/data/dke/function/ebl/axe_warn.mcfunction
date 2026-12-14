# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v106: ademas suena fx.ebl.charge (carga del hacha) al dueno. Ejecutor: marcador en C. Forzar: /function dke:force/ender_blade
# Ejecutor: marcador, en C. Warden cargando su sonic boom al aparecer el hacha (solo el dueno). v115
scoreboard players operation $k dke.ebl = @s dke.ebl
execute positioned ~ ~ ~ as @a[tag=dke.ebl.t,gamemode=!spectator] if score @s dke.ebl = $k dke.ebl run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 5.6 1
execute as @a[tag=dke.ebl.t,gamemode=!spectator] if score @s dke.ebl = $k dke.ebl run playsound dke:fx.ebl.charge hostile @s ~ ~ ~ 4 1
