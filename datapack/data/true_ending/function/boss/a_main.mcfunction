
execute if entity @s[tag=!trueEnding_dragon_particlechecked] run function true_ending:boss/init/init

execute if score @s trueEnding_bosstime matches 0.. run scoreboard players add @s trueEnding_bosstime 1

execute store result score @s trueEnding_y run data get entity @s Pos[1]
execute store result score @s trueEnding_dragonphase run data get entity @s DragonPhase

#particle trail
execute if score dragontrail trueEnding_settings matches 1 as @s run particle dust_color_transition{from_color:[1.000,0.000,0.973],scale:3,to_color:[0.000,0.102,1.000]} ~ ~2.5 ~ .6 .6 .6 1 1 force @a[distance=..256]
execute if score dragontrail trueEnding_settings matches 1 as @s run particle dragon_breath ~ ~2.5 ~ .3 .3 .3 .02 1 normal


#if configured health is >1024, add additional health
#only if dragon still has extra health
execute if score dragonhealth trueEnding_settings matches 1025.. if score @s trueEnding_health_extra matches 1.. run function true_ending:boss/extra_health
execute if score @s trueEnding_health_extra matches ..0 run bossbar set true_ending:extra_health players
execute if score 20tick trueEnding_clock matches 1 if score @s trueEnding_health_extra matches 1.. positioned 0 80 0 run bossbar set true_ending:extra_health players @a[distance=..180]


#converts health to a percent

    #store health
    execute store result score @s trueEnding_health_percent run data get entity @s Health

    #add extra health
    execute if score @s trueEnding_health_extra matches 1.. run scoreboard players operation @s trueEnding_health_percent += @s trueEnding_health_extra

    execute store result score @s trueEnding_health run scoreboard players get @s trueEnding_health_percent

    scoreboard players operation @s trueEnding_health_percent *= 1000 trueEnding_constants
    scoreboard players operation @s trueEnding_health_percent /= dragonhealth trueEnding_settings


#=================================================


#triple dive chance
execute unless score $p2off dke.compat matches 1 as @s[predicate=true_ending:condition/perching,tag=!trueEnding_inattack] unless score @s dke.phase matches 1 unless score @s dke.phase matches 4 if entity @s[tag=trueEnding_halfhealth] run scoreboard players set @s trueEnding_bosstime 960




#health amounts ; initiate progressing phases
execute unless score $p2off dke.compat matches 1 if score @s[tag=!trueEnding_halfhealth] trueEnding_health_percent matches ..666 run scoreboard players set @s trueEnding_bosstime 1
execute unless score $p2off dke.compat matches 1 if score @s[tag=!trueEnding_halfhealth] trueEnding_health_percent matches ..666 run tag @s add trueEnding_halfhealth

execute unless score $p2off dke.compat matches 1 if score @s[tag=!trueEnding_quarterhealth] trueEnding_health_percent matches ..333 run scoreboard players set @s trueEnding_bosstime 2001
execute unless score $p2off dke.compat matches 1 if score @s[tag=!trueEnding_quarterhealth] trueEnding_health_percent matches ..333 run tag @s add trueEnding_quarterhealth

execute unless score @s[predicate=!true_ending:holding/totem] trueEnding_bosstime matches 3000.. run scoreboard players set @s trueEnding_bosstime 3000

#=================================================

#invulnerabity
execute unless score @s trueEnding_bosstime matches 3000.. unless score @s dke.phase matches 1 unless entity @s[scores={dke.phase=4,dke.phase_t=..1999}] if score @s trueEnding_health_percent matches ..100 run function true_ending:boss/a_main_final
execute unless score @s[tag=!trueEnding_inattack] trueEnding_bosstime matches 3000.. unless score @s trueEnding_health_percent matches ..100 run data modify entity @s Invulnerable set value 0b

#crystal count
execute positioned 0 65 0 if loaded ~ ~ ~ if score 5tick trueEnding_clock matches 1 run function true_ending:boss/crystal_count

#######################################################################

#dive chance
execute unless score $p2dive dke.compat matches 0 unless score $m1 dke.sq matches 1 unless score $gap dke.sq matches 1.. if score 20tick trueEnding_clock matches 1 as @s[tag=!trueEnding_inattack] unless score @s dke.phase matches 1 unless score @s dke.phase matches 4 if predicate true_ending:chance/6_percent run scoreboard players set @s trueEnding_bosstime 1001

#ultra fireball chance
execute unless score $p2off dke.compat matches 1 if score 1min trueEnding_clock matches 1 if entity @p[distance=..128,gamemode=!spectator,gamemode=!creative] if entity @s[tag=!trueEnding_inattack,predicate=!true_ending:condition/dragonphase_perched,tag=trueEnding_halfhealth] if predicate true_ending:chance/20_percent run scoreboard players set @s trueEnding_bosstime 20

#laser
execute unless score $p2off dke.compat matches 1 if score 20tick trueEnding_clock matches 1 unless entity @e[distance=..128,type=area_effect_cloud,tag=trueEnding_dragonbreath_quarter] if score @s[tag=!trueEnding_inattack] trueEnding_health_percent matches ..333 if predicate true_ending:chance/20_percent run scoreboard players set @s trueEnding_bosstime 2001

# v9 Fase 1 (Tower Prison): ataques de TRU.E sin depender de la vida (el dragon esta protegido) y SIN dive/triple dive.

#######################################################################
#phases

execute if score @s trueEnding_bosstime matches 0..218 run function true_ending:boss/phase_ultra_fireball

execute if score @s trueEnding_bosstime matches 900..1999 run function true_ending:boss/dive/phase

execute if score @s trueEnding_bosstime matches 2000..2999 run function true_ending:boss/phase_laser

execute if score @s trueEnding_bosstime matches 3000..3999 run function true_ending:boss/phase_totem

execute if score @s trueEnding_bosstime matches 5000..5999 run function true_ending:boss/phase_end_crystals_destroyed


#extra ultra fireballs!
execute if score @s trueEnding_bosstime matches 4001..4100 run function true_ending:boss/phase_extra_ultra

#waiting for phase attacks
execute if score @s trueEnding_bosstime matches 220 run scoreboard players set @s trueEnding_bosstime 219

