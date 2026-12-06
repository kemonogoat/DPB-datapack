# Ultimate v217: elige velocidad al azar y se la pasa al mod DPB AI (ai_spd). Ejecutor: global. Forzar: /function dke:cb/vs_pick
scoreboard players set $vsw dke.cb 0
execute store result score $vr dke.cb run random value 0..3
execute if score $vr dke.cb matches 0 run scoreboard players set $vm dke.cb 50
execute if score $vr dke.cb matches 1 run scoreboard players set $vm dke.cb 200
execute if score $vr dke.cb matches 2 run scoreboard players set $vm dke.cb 300
execute if score $vr dke.cb matches 3 run scoreboard players set $vm dke.cb 400
execute if score $vm dke.cb = $vlast dke.cb run return run function dke:cb/vs_pick
scoreboard players operation $vlast dke.cb = $vm dke.cb
execute as @a[predicate=dke:dragon_lair] at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 0.6 1.6
function dke:cb/ai_spd
