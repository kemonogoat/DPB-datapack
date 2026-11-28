execute unless score $mvcd dke.mv matches 0.. run scoreboard players set $mvcd dke.mv 300
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=trueEnding_inattack,limit=1] run return 0
execute if score $busy dke.sq matches 1 run return 0
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={trueEnding_bosstime=..899},limit=1] run return 0
execute if score $mvcd dke.mv matches 1.. run scoreboard players remove $mvcd dke.mv 1
execute if score $mvcd dke.mv matches 1.. run return 0
execute store result score $mvk dke.mv run random value 0..99
scoreboard players set $mvs dke.mv 1
scoreboard players set $mvt dke.mv 0
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,dke.seq=0}] run tag @s add trueEnding_inattack
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,dke.seq=0}] run tag @s add dke.mvd
