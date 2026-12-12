# Ultimate v195: quita las llaves de la prision y su marcador / ejecutor: cualquiera / forzar: function dke:p1s/pk_kill
kill @e[type=minecraft:item_display,tag=dke.pk]
kill @e[type=minecraft:marker,tag=dke.pkm]
scoreboard players set $pks dke.p1s 0
scoreboard players set $pkt dke.p1s 0
