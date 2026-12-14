# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# v112 (visual, sin dano): ejecutor = marcador de la espada, en su posicion. Dibuja un rayo de particulas desde el dragon hasta la espada.
scoreboard players set $bl dke.ebl 100
execute at @n[type=minecraft:ender_dragon,tag=dke.ebl.mark] facing entity @s feet run function dke:ebl/beam_step
