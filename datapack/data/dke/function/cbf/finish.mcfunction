# Ultimate v220: fin de FIRE: quita la vara gigante, vuelve a volar libre (roam) y termina la rafaga (cb/at_wait -> at_end) / ejecutor: global / forzar: /function dke:force/chimera_fire
kill @e[type=minecraft:item_display,tag=dke.cbf.or]
kill @e[type=minecraft:marker,tag=dke.cbf.pt]
kill @e[type=minecraft:marker,tag=dke.cb.lk]
scoreboard players set $ph dke.cbf 0
scoreboard players set $lkc dke.cb 1
function dke:cb/ai {c:"roam"}
scoreboard players set @e[type=minecraft:blaze,tag=dke.cb.boss] dke.cba 0
