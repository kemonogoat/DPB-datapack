# El huevo toco la bedrock (marcador dke.seqpos en el huevo): mata endermen/zombies/mutantes del lair (sin chat) y empieza el dialogo.
execute as @e[type=minecraft:marker,tag=dke.seqpos,limit=1] run function dke:compat/seq_clear_mobs
scoreboard players set $seqst dke.compat 1
scoreboard players set $qt dke.compat 0
# v70: aprende cuanto tarda el huevo en caer (para colocar la intermission)
execute if score $sqf dke.compat matches 100..700 run scoreboard players operation $tpre dke.compat = $sqf dke.compat
