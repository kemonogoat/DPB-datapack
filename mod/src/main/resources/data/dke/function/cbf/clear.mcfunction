# Ultimate v220: corta FIRE y borra todas sus entidades (pausa, fin o limpieza de Chimera) / ejecutor: global / forzar: /function dke:force/chimera_fire
kill @e[tag=dke.cbf.e,type=!minecraft:player]
scoreboard players set $ph dke.cbf 0
scoreboard players set $lkc dke.cb 1
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.boss] dke.cba 0
