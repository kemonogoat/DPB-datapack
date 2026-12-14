# DPB mod 1.0.42: el wither sale donde cayo el orbe (marcador dke.rbland); sin el, encima del pincho como antes / ejecutor: servidor (raid/bs_sum) / forzar: /dpb skip wave hasta la 7 y matar la oleada
# Ultimate v172: WITHER de la oleada 7: aparece quieto encima del pincho central, invulnerable y sin IA, 500 de vida, glow negro (equipo dke_rbt); se libera al morir el resto de la oleada (bs_free) / ejecutor: servidor (raid/next en la oleada 7) / forzar: function dke:raid/bs_wither
execute unless entity @e[type=minecraft:marker,tag=dke.rbland,limit=1] in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves positioned ~ ~1 ~ run function dke:raid/bs_t_at
execute at @e[type=minecraft:marker,tag=dke.rbland,limit=1] positioned ~ ~1 ~ run function dke:raid/bs_t_at
