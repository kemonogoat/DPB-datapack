# el dragon murio: se deja de vigilar los bloques y los que quedan se mantienen
scoreboard players set $bqon dke.bq 0
kill @e[type=minecraft:marker,tag=dke.bq]
# v51: limpia lo que dejan las variantes de Crystal Raid al morir el dragon
kill @e[type=minecraft:item_display,tag=dke.cr.mn]
kill @e[type=minecraft:item_display,tag=dke.cr.tr]
kill @e[type=minecraft:item_display,tag=dke.cr.cgr]
kill @e[type=minecraft:marker,tag=dke.cr.cg]
kill @e[type=minecraft:marker,tag=dke.cr.ib]
