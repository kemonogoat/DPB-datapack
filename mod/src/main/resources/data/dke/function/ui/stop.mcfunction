# DPB mod 1.0.69: parte de UGLY IMPACT (Prime)
# para UGLY IMPACT (sq_reset / force/stop)
function dke:ui/end
# Ultimate v126: tambien quita metralla y grietas. Ejecutor: global (p2/sq_reset, force/stop). Forzar: /function dke:force/ugly_impact
kill @e[type=minecraft:item_display,tag=dke.ui.mini]
# DPB mod 1.0.32: la grieta y la onda ya son VFX del cliente (no hay marcadores que quitar) / ejecutor: global / forzar: /function dke:ui/stop
