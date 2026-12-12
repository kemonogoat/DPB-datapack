
scoreboard players set @n[type=ender_dragon,tag=trueEnding_dragon_particlechecked] trueEnding_bosstime 5000
# v10: al aparecer por primera vez el aviso de 'todos los cristales destruidos', termina el escudo/bloqueo de vida de la Fase 1.
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1,dke.shield=1}] run function dke:compat/shield_off
