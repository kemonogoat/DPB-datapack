# st=3: combate
execute unless entity @e[type=minecraft:blaze,tag=dke.cb.boss,limit=1] run return run function dke:cb/end
function dke:cb/dragon
function dke:cb/tgt
function dke:cb/imm
execute if score $pause dke.cb matches 1 run return run function dke:cb/pause_tick
function dke:cb/sm
execute as @e[type=minecraft:blaze,tag=dke.cb.sh] at @s if score @s dke.cba matches 1 run function dke:cb/bu
