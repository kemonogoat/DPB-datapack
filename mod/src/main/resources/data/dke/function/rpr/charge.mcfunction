# DPB mod 1.0.69: parte de REAPER (Prime)
# Ultimate v115: carga del rayo en la boca del dragon (ticks 28..39): particulas que convergen y destello final. Ejecutor: dragon. Forzar: /function dke:force/reaper
execute positioned ~ ~1 ~ facing entity @n[type=minecraft:marker,tag=dke.rpr.lk] feet positioned ^ ^ ^4 run function dke:rpr/charge_p with storage dke:rpr fx
