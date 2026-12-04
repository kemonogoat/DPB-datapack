# para UGLY IMPACT (sq_reset / force/stop)
function dke:ui/end
# Ultimate v126: tambien quita metralla y grietas. Ejecutor: global (p2/sq_reset, force/stop). Forzar: /function dke:force/ugly_impact
kill @e[type=minecraft:item_display,tag=dke.ui.mini]
kill @e[type=minecraft:marker,tag=dke.ui.rift]
# Ultimate v127: y la onda rosa. Forzar: /function dke:force/ugly_impact
kill @e[type=minecraft:marker,tag=dke.ui.wave]
