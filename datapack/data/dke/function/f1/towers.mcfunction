# Ultimate v89: quitados a20-a24 (a23 pasa a Prime como METEOR BURST, dke:mb/*) y t31-t34. Ejecutor: global. Forzar: /function dke:force/cp/a<N> o t<N>
execute if score $big dke.f1 matches 1 run return 0
execute if score $ta dke.f1 matches 1.. run return run function dke:f1/tower_tick
# Ultimate v117: MODO TEST: las torres no eligen ataque (los forzados siguen). Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute if score $test dke.compat matches 1 run return 0
# Ultimate v199: el dragon espera a11/a13 (f1/pick_wait): ninguna torre empieza ataque nuevo hasta que salga
execute if score $wbig dke.f1 matches 1 if score $dke.f1 dke.compat matches 1 run return 0
execute if score $tc dke.f1 matches 1.. run scoreboard players remove $tc dke.f1 1
execute if score $tc dke.f1 matches 1.. run return 0
execute unless entity @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,limit=1] run return 0
# v61: orden aleatorio (bolsa) entre los ataques de torre validos (1,2,3,4,7,8,10,12-23)
function dke:f1/tpick
tag @e[type=minecraft:end_crystal,tag=dke.f1tower] remove dke.f1tower
tag @e[type=minecraft:end_crystal,nbt={ShowBottom:1b},predicate=dke:dragon_lair,sort=random,limit=1] add dke.f1tower
scoreboard players operation $ta dke.f1 = $ti dke.f1
scoreboard players set $tt dke.f1 0
