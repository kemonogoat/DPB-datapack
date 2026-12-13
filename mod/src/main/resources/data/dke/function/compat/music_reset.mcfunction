# Nueva pelea / carga: se para todo lo de la pelea (el ambiente welcome se gestiona solo; Ultimate v162)
stopsound @a * dke:music.inter
stopsound @a * dke:music.trial_intro
stopsound @a * dke:music.trial_fase
scoreboard players reset @a dke.mf
scoreboard players set $im dke.compat 0
scoreboard players set $it dke.compat 0
scoreboard players set $mst dke.compat 0
scoreboard players set $ist dke.compat 0
scoreboard players set $ff dke.compat 0
scoreboard players set $seen dke.compat 0
scoreboard players set $mdone dke.compat 0
scoreboard players set $mfz dke.compat 0
scoreboard players set $mdz dke.compat 0
scoreboard players set $mz dke.compat 0
function dke:p1s/reset
