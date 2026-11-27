execute store result storage dke:cb a.yaw int 1 run random value 0..359
execute store result storage dke:cb a.r int 1 run random value 20..38
data modify storage dke:cb a.tag set value "tgt"
function dke:cb/rp with storage dke:cb a
tag @e[type=minecraft:marker,tag=dke.cb.mk] remove dke.cb.mk
