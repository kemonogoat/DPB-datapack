# el dragon no puede morir mientras Chimera viva: al llegar al 25 % empieza la pausa (cb/pause_start) y su vida nunca baja de ese 25 %
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run function dke:cb/dragon_hp
