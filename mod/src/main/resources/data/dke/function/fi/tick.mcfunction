# DPB mod 1.0.69: parte de ENDER FISSION y FURIOUS FISSION (Prime)
# cada tick mientras $fa>=1. 1 = tp (ya hecho en start) / carga (100 ticks = 5 s; 300 = 15 s en la 3a de FURIOUS FISSION) / $fb = explosion / $fb+8 = fin
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.fi.mark,limit=1] run return run function dke:fi/cancel
# v353: todo se ejecuta en el centro del cubo (marcador), con el dragon como ejecutor
execute as @e[type=minecraft:ender_dragon,tag=dke.fi.mark,limit=1] at @e[type=minecraft:marker,tag=dke.fi.c,limit=1] run function dke:fi/run
scoreboard players add $fa dke.fi 1
execute if score $fa dke.fi >= $fe dke.fi run function dke:fi/done
# Ultimate v1 (fix): orbita del dragon dentro del cubo
# v31: orbita desactivada (fi/orbit ya no se llama)
