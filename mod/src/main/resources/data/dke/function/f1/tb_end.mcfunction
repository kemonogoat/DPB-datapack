kill @e[type=minecraft:item_display,tag=dke.f1tb]
kill @e[type=minecraft:arrow,tag=dke.f1tbarr]
# DPB mod 1.0.35: quita las flechas del mod (TowerFx) / ejecutor: servidor / forzar: /dpb attack cp/stop
dpbhook tower clear
tag @a remove dke.f1xt
function dke:f1/tower_end
