# Ultimate v217: manda una orden al mod DPB AI (vuelo natural de Chimera): roam / hover / off / goto x y z vel / speed m. Ejecutor: cualquiera. Forzar: /function dke:cb/ai {c:"hover"}
# es macro para que el datapack cargue aunque falte el mod (el comando /dpbai no existe sin el)
$execute as @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run dpbai @s $(c)
