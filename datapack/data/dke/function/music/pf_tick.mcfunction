# v363: la intro/silencio NO empieza hasta que el clip de fade (3 s) ha terminado ($pfw cuenta ticks desde que el ultimo jugador entro en el fade; antes se llamaba a pf_done en el mismo tick y la intro se montaba encima del fade)
scoreboard players add $pmt dke.compat 1
execute as @a[predicate=dke:music_zone,tag=!dke.pfd] run function dke:music/pf_player
execute unless entity @a[predicate=dke:music_zone,tag=!dke.pfd,limit=1] run scoreboard players add $pfw dke.compat 1
execute if score $pfw dke.compat matches 62.. run function dke:music/pf_done
execute if score $pmt dke.compat matches 160.. run function dke:music/pf_done
