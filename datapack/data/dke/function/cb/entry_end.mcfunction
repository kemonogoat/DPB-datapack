# Ultimate v217: fin de la intro; el mod DPB AI pasa a vuelo libre (roam). Ejecutor: global. Forzar: /function dke:force/chimera_blaze
# fin de la entrada: empieza el combate
scoreboard players set $st dke.cb 3
scoreboard players set $mv dke.cb 0
scoreboard players set $t dke.cb 0
scoreboard players set $h dke.cb 140
scoreboard players set $ht dke.cb 50
scoreboard players set $hs dke.cb 6
scoreboard players set $tpt dke.cb 1200
kill @e[type=minecraft:marker,tag=dke.cb.tw]
kill @e[type=minecraft:item_display,tag=dke.cb.ep]
function dke:cb/dr_show
scoreboard players set $pause dke.cb 0
execute if score $cmm dke.cb matches 1 run function dke:cb/mus_theme
function dke:cb/ai {c:"roam"}
