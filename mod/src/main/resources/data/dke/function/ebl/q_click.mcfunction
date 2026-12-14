# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# Ultimate v150: clic derecho en el hacha clavada: el jugador que hizo clic (on target), si no esta ya en un QTE, lo empieza (ebl/q_engage). Ejecutor: interaction dke.ebq.int (el hacha lleva dke.ebq.cur). Forzar: /function dke:force/ender_blade y clic derecho al hacha
execute on target if entity @s[gamemode=!spectator,tag=!dke.ebq.p] at @s run function dke:ebl/q_engage
data remove entity @s interaction
