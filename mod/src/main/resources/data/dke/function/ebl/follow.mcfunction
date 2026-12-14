# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# v112: ejecutor global. Cada espada (marcador C) sigue a SU jugador, a la altura de sus pies, mientras este en el suelo (en el aire se queda donde estaba).
execute as @a[tag=dke.ebl.t,gamemode=!spectator,nbt={OnGround:1b}] at @s run function dke:ebl/follow_one
