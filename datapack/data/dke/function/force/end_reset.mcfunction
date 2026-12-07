# Ultimate v222: reinicia el End: borra Chimera Blaze (aunque se quedara sin estado), todos los blazes/breezes de Crystal Raid y sus restos, y reinicia la isla (/end_island reset + isla jardin, quita el dragon) / ejecutor: jugador / forzar: /function dke:force/end_reset
function dke:force/stop
function dke:cb/reset
function dke:cb/clear_ents
function dke:cr/reset
kill @e[tag=dke.cr.sh]
# DPB mod 1.0.2g: tambien borra la basura del suelo (force/clear_junk)
function dke:force/clear_junk
schedule function dke:force/clear_junk_later 40t append
schedule function dke:force/clear_junk_later 200t append
# DPB mod 1.0.2g: el reset vuelve a dejar las perlas aunque el dragon se matara
scoreboard players set $dead dke.si 0
function dke:isl/reset
# DPB mod 1.0.2g: niebla morada del End: solo en la raid y la Chaos Prison (/dpbvfx fog) / ejecutor: servidor / forzar: /dpbvfx fog <0..1> <ticks>
execute in minecraft:the_end run dpbvfx fog 0 40
