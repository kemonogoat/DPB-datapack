function true_ending:boss/shockwave/find_ground
playsound minecraft:entity.dragon_fireball.explode hostile @a[distance=..128] ~ ~ ~ 2.1 1.2
particle dragon_breath ~ ~ ~ 0 0 0 0.4 3 normal @a[distance=..128]
execute at @s align y run summon minecraft:area_effect_cloud ~ ~.2 ~ {Particle:{type:"block",block_state:{Name:"minecraft:air"}},ReapplicationDelay:20,Radius:3f,RadiusPerTick:0f,Duration:300,potion_contents:{custom_effects:[{id:"minecraft:blindness",amplifier:0,duration:240}]},Tags:["trueEnding_dragonbreath"]}
kill @s
