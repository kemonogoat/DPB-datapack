# fin de la rafaga: vuelve el glow naranja de descanso y 1 s de pausa antes de la siguiente
function dke:cb/glow_cd
scoreboard players set $aph dke.cb 2
scoreboard players set $aw dke.cb 0
kill @e[type=minecraft:marker,tag=dke.cb.lk]
