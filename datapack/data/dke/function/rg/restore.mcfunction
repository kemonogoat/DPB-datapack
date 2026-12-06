# Ultimate v210: REGENERACION DEL TERRENO: devuelve los bloques de la copia en la caja de radio dke.rgid (solo bloques no aire de la copia: clone masked), recortada a la zona copiada; borra el marcador / ejecutor: marcador dke.rgr / forzar: /function dke:force/regen_tnt
execute store result score $x1 dke.rg run data get entity @s Pos[0]
execute store result score $y1 dke.rg run data get entity @s Pos[1]
execute store result score $z1 dke.rg run data get entity @s Pos[2]
scoreboard players operation $x2 dke.rg = $x1 dke.rg
scoreboard players operation $y2 dke.rg = $y1 dke.rg
scoreboard players operation $z2 dke.rg = $z1 dke.rg
scoreboard players operation $x1 dke.rg -= @s dke.rgid
scoreboard players operation $y1 dke.rg -= @s dke.rgid
scoreboard players operation $z1 dke.rg -= @s dke.rgid
scoreboard players operation $x2 dke.rg += @s dke.rgid
scoreboard players operation $y2 dke.rg += @s dke.rgid
scoreboard players operation $z2 dke.rg += @s dke.rgid
scoreboard players set #lo dke.rg -96
scoreboard players set #hi dke.rg 95
scoreboard players set #ylo dke.rg 40
scoreboard players set #yhi dke.rg 127
scoreboard players operation $x1 dke.rg > #lo dke.rg
scoreboard players operation $z1 dke.rg > #lo dke.rg
scoreboard players operation $y1 dke.rg > #ylo dke.rg
scoreboard players operation $x2 dke.rg < #hi dke.rg
scoreboard players operation $z2 dke.rg < #hi dke.rg
scoreboard players operation $y2 dke.rg < #yhi dke.rg
kill @s
execute if score $x1 dke.rg > $x2 dke.rg run return 0
execute if score $y1 dke.rg > $y2 dke.rg run return 0
execute if score $z1 dke.rg > $z2 dke.rg run return 0
execute if score $bk dke.rg matches 0 run return 0
execute store result storage dke:rg r.x1 int 1 run scoreboard players get $x1 dke.rg
execute store result storage dke:rg r.y1 int 1 run scoreboard players get $y1 dke.rg
execute store result storage dke:rg r.z1 int 1 run scoreboard players get $z1 dke.rg
execute store result storage dke:rg r.y2 int 1 run scoreboard players get $y2 dke.rg
execute store result storage dke:rg r.z2 int 1 run scoreboard players get $z2 dke.rg
execute store result storage dke:rg r.sx1 int 1 run scoreboard players add $x1 dke.rg 512
execute store result storage dke:rg r.sx2 int 1 run scoreboard players add $x2 dke.rg 512
function dke:rg/put with storage dke:rg r
