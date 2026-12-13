# DPB mod 1.0.42: el warden sale donde cayo el orbe (marcador dke.rbland); sin el, encima del pincho como antes / ejecutor: servidor (raid/bs_sum) / forzar: /dpb skip wave hasta la 5 y matar la oleada
# Ultimate v172: WARDEN de la oleada 5: aparece quieto en la punta del pincho central (a la altura del ojo), invulnerable y sin IA, con glow cian oscuro (equipo dke_rbw); se libera al morir el resto de la oleada (bs_free) / ejecutor: servidor (raid/next en la oleada 5) / forzar: function dke:raid/bs_warden
execute unless entity @e[type=minecraft:marker,tag=dke.rbland,limit=1] in minecraft:the_end positioned 0 0 0 positioned over motion_blocking_no_leaves run function dke:raid/bs_w_at
execute at @e[type=minecraft:marker,tag=dke.rbland,limit=1] run function dke:raid/bs_w_at
