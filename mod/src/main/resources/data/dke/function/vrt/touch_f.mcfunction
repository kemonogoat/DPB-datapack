# DPB mod 1.0.69: parte de VIRTUE V/H y FURIOUS VIRTUE (Prime)
# Contacto con el laser hacia adelante (1 bloque por paso, radio 2 (v90)). Ejecutor: marcador de la figura. El jugador tocado recibe una explosion de creeper cargado (espera propia de 1 s en su score dke.vrt).
scoreboard players add $n dke.vrt 1
execute as @a[distance=..2,gamemode=!spectator] unless score @s dke.vrt matches 1.. at @s run function dke:vrt/boom
execute if score $n dke.vrt matches ..80 positioned ^ ^ ^1 run function dke:vrt/touch_f
