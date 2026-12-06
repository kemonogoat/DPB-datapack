# Ultimate v210: REGENERACION DEL TERRENO: un trozo de la copia/limpieza ($cell 0..143 -> x,z) o fin del trabajo / ejecutor: servidor / forzar: /function dke:rg/bk_start
execute if score $cell dke.rg matches 144.. run return run function dke:rg/job_end
scoreboard players set #16 dke.rg 16
scoreboard players set #12 dke.rg 12
scoreboard players operation $x dke.rg = $cell dke.rg
scoreboard players operation $x dke.rg %= #12 dke.rg
scoreboard players operation $x dke.rg *= #16 dke.rg
scoreboard players remove $x dke.rg 96
scoreboard players operation $z dke.rg = $cell dke.rg
scoreboard players operation $z dke.rg /= #12 dke.rg
scoreboard players operation $z dke.rg *= #16 dke.rg
scoreboard players remove $z dke.rg 96
execute store result storage dke:rg c.x int 1 run scoreboard players get $x dke.rg
execute store result storage dke:rg c.z int 1 run scoreboard players get $z dke.rg
execute store result storage dke:rg c.x2 int 1 run scoreboard players add $x dke.rg 15
execute store result storage dke:rg c.z2 int 1 run scoreboard players add $z dke.rg 15
execute store result storage dke:rg c.sx2 int 1 run scoreboard players add $x dke.rg 512
execute store result storage dke:rg c.sx int 1 run scoreboard players remove $x dke.rg 15
function dke:rg/cell with storage dke:rg c
