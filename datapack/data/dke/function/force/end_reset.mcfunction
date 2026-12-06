# Ultimate v222: reinicia el End: borra Chimera Blaze (aunque se quedara sin estado), todos los blazes/breezes de Crystal Raid y sus restos, y reinicia la isla (/end_island reset + isla jardin, quita el dragon) / ejecutor: jugador / forzar: /function dke:force/end_reset
function dke:force/stop
function dke:cb/reset
function dke:cb/clear_ents
function dke:cr/reset
kill @e[tag=dke.cr.sh]
function dke:isl/reset
