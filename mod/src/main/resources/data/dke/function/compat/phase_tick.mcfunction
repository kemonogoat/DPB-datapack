# Ultimate v138: los efectos que quedan de los ataques llevan "if score $run dke.gate matches 1" (modo reposo de dke:gate/tick: 1 vez por segundo tras 60 s sin pelea). Ejecutor: servidor. Forzar: /function dke:gate/on
# Ultimate v117: MODO TEST. Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute if score $test dke.compat matches 1 run function dke:test/tick
execute if score $pz dke.compat matches 1.. run function dke:pz/hold
execute if score $run dke.gate matches 1 if entity @e[type=minecraft:firework_rocket,limit=1] run function dke:f1/fw_tick
# Ultimate v89: limpieza de las flechas de los pillagers de t20
execute if score $run dke.gate matches 1 if entity @e[type=minecraft:arrow,tag=dke.f1ar,limit=1] run function dke:f1/ar_tick
# Ultimate v88: enfriamiento de golpe de los ataques nuevos (f1/cph)
scoreboard players remove @a[scores={dke.f1cd=1..}] dke.f1cd 1
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=trueEnding_dragon_particlechecked,tag=!dke.phase_init,tag=!trueEnding_mirrordragon] run function dke:compat/phase_init
execute as @e[type=minecraft:ender_dragon,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run function dke:compat/phase_dragon
function dke:compat/bar_keep
# v116: balas de shulker rectas
execute if score $run dke.gate matches 1 if entity @e[type=minecraft:shulker_bullet,tag=dke.sb,limit=1] run function dke:sb/tick
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,limit=1] run function dke:compat/bar_hide
function dke:fx/storm_tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.chg.q] at @s run function dke:p2/chg_q
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.chg] at @s run function dke:p2/chg_mv
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.chg.fire] at @s run function dke:p2/chg_ft
# Ultimate v118: marcas de impacto de ABYSSAL CHARGES (id 10). Forzar: ver p2/chg_colors
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.chg.w] at @s run function dke:p2/chg_w
# Ultimate v120: restos visuales (vfx/lng).
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.lng] at @s run function dke:vfx/lng
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.sp.bm] at @s run function dke:compat/sp_mv
# DPB mod 1.0.2g: estela de fuego en todos los beacons (compat/beacon_aura)
function dke:compat/beacon_aura
execute if score 10tick trueEnding_clock matches 1 as @e[type=minecraft:ender_dragon] run function dke:compat/ender_peace_dragon
execute if score 10tick trueEnding_clock matches 1 run function dke:compat/mob_team
execute if score 20tick trueEnding_clock matches 1 as @e[type=minecraft:ender_dragon,tag=dke.phase_init,tag=!trueEnding_mirrordragon,limit=1] run function dke:compat/pillars
execute as @e[type=minecraft:marker,tag=dke.eggw] at @s run function dke:compat/death_tick
execute as @e[type=minecraft:marker,tag=dke.eggm] at @s run function dke:compat/egg_tick
function dke:compat/seq_tick
# v360: las minas de carga ignea (glow blanco) de Chaos Prison solo se mueven en f1/run (fase 1); fuera de la fase 1 se retiran para que no se queden para siempre en Prime
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=1},limit=1] run kill @e[type=minecraft:item_display,tag=dke.f1wmine]
function dke:compat/music_tick
function dke:p1s/tick
function dke:p1s/cube_tick
# Ultimate v195: llaves que orbitan dentro de la prision y su corte al liberarse / ejecutor: servidor / forzar: function dke:force/free_dragon
function dke:p1s/pk_tick
# Ultimate v189: gateway del inicio de Chaos Prison (sale al terminar la intro, p1s/cpi_end) / ejecutor: servidor / forzar: function dke:p1s/cpi_end
execute if entity @e[type=minecraft:marker,tag=dke.p1gw,limit=1] run function dke:p1s/gw_tick
# Ultimate v191: explosion de particulas al empezar Chaos Prison (p1s/cpi_end) / ejecutor: servidor / forzar: function dke:p1s/cpi_end
execute if entity @e[type=minecraft:marker,tag=dke.cpx,limit=1] run function dke:p1s/cpx_tick
function dke:music/p1m_tick
function dke:compat/intro_tick
function dke:compat/talk_tick
# v57: respaldo si la musica no llega a sonar: al acabar la intro del dragon se hace igualmente
execute if score $p1t dke.compat matches 0 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=dke.phase_init,tag=!dke.hold,tag=!trueEnding_mirrordragon,scores={dke.phase=1,dke.intro=210},limit=1] at @s run function dke:compat/phase1_start
execute unless score $pz dke.compat matches 1.. run function dke:p2/tick
# v70: dragon oculto/quieto en el centro hasta el drop de HATE
execute as @e[type=minecraft:ender_dragon,tag=dke.hold,tag=!trueEnding_mirrordragon] at @s run function dke:compat/hold_tick
# v362: Set of Fools ($p1s 1..3): anillo de fuego morado entre las torres y limite de altura de los ghasts (150)
# DPB mod 1.0: el anillo solo arde mientras dura la raid ($rd 1)
execute if score $p1s dke.compat matches 1..3 if score $rd dke.raid matches 1 run function dke:ring/tick
# DPB mod 1.0.8: el mismo anillo de fuego de la raid vuelve en Ender Dragon Prime (fase 3) / ejecutor: servidor / forzar: /dpb skip prime
scoreboard players set #rgp dke.compat 0
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] run scoreboard players set #rgp dke.compat 1
execute if score #rgp dke.compat matches 1 unless score $rd dke.raid matches 1 run function dke:ring/tick
execute unless score $rd dke.raid matches 1 unless score #rgp dke.compat matches 1 run kill @e[type=minecraft:marker,tag=dke.ring]
# Ultimate v172: fuera de Set of Fools no quedan rafagas de viento / ejecutor: servidor / forzar: automatico
# DPB mod 1.0.47: sin viento: se borran las rafagas que quedaran de una partida vieja / ejecutor: servidor / forzar: automatico
kill @e[type=minecraft:marker,tag=dke.rwg]
execute if score $p1s dke.compat matches 1..3 in minecraft:the_end as @e[type=minecraft:ghast,y=150,dy=600] at @s run tp @s ~ 148 ~
# v32: las calaveras wither del dragon (dke.f1sk) nunca llegan a un cristal del end: si hay uno a <= 2,2 bloques de la calavera o de un punto 2,5 bloques por delante de su trayectoria, se elimina sin explotar
execute if score $run dke.gate matches 1 as @e[type=minecraft:wither_skull,tag=dke.f1sk] at @s if entity @e[type=minecraft:end_crystal,distance=..2.2,limit=1] run function dke:f1/sk_guard
execute if score $run dke.gate matches 1 as @e[type=minecraft:wither_skull,tag=dke.f1sk] at @s positioned ^ ^ ^2.5 if entity @e[type=minecraft:end_crystal,distance=..2.2,limit=1] run function dke:f1/sk_guard
# Ultimate v89: las calaveras de DKE explotan por script con el sonido al 30 % (f1/sk_hit)
execute if score $run dke.gate matches 1 as @e[type=minecraft:wither_skull,tag=dke.f1sk] at @s run function dke:f1/sk_hit
function dke:tri/cover_tick
# v45: bloques temporales (20 s) tras aparecer el shulker de Crystal Raid
execute if score $bqon dke.bq matches 1 run function dke:bq/tick
# v58: anula el dano de los beacons del furious dive al dragon
execute if score $fdrs dke.sq matches 1.. run function dke:p2/fd_rs
# Ultimate v129: FURIOUS BLAST: suelo de obsidiana, grietas, quemadura y minas voladoras (nunca se pausa, para que el suelo siempre vuelva). Forzar: /function dke:force/furious_blast
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.fbl.b] at @s run function dke:fbl/b_tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:marker,tag=dke.fbl.z] at @s run function dke:fbl/z_tick
execute if score $run dke.gate matches 1 as @e[type=minecraft:item_display,tag=dke.fbl.m] at @s run function dke:fbl/m_tick
execute if entity @e[type=minecraft:marker,tag=dke.fbl.b,limit=1] as @a[gamemode=!spectator] at @s run function dke:fbl/pl
# Ultimate v132: SOUL DRILL: suelo (fuego de las grietas y vuelta a end stone) y fuego del rayo (nunca se pausa). Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:marker,tag=dke.sd.fb] at @s run function dke:sd/fb_tick
execute as @e[type=minecraft:marker,tag=dke.sd.fi] at @s run function dke:sd/fi_tick
# Ultimate v133: rayos de gateway de SOUL DRILL. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:marker,tag=dke.sd.gw] at @s run function dke:sd/gw_tick
# Ultimate v135: SOUL DRILL: temblor, trozos, bloques despedidos del final. Forzar: /function dke:force/soul_drill
execute as @e[type=minecraft:block_display,tag=dke.sd.q] at @s run function dke:sd/q_tick
execute as @e[type=minecraft:block_display,tag=dke.sd.ch] run function dke:sd/ch_tick
execute as @e[type=minecraft:block_display,tag=dke.sd.x] run function dke:sd/x_tick
# Ultimate v200: FURIOUS DRILL: volcan y sus cargas magicas (nunca se pausa) / forzar: /function dke:force/furious_drill
execute as @e[type=minecraft:marker,tag=dke.fdr.v] at @s run function dke:fdr/vol_tick
execute as @e[type=minecraft:item_display,tag=dke.fdr.mc] at @s run function dke:fdr/mc_tick
# Ultimate v202: OBSIDIAN DISK: el disco sigue solo tras la invocacion (nunca se pausa) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute if score $ph dke.osl matches 1.. run function dke:osl/tick
# Ultimate v207: FURIOUS DISK: tick del ataque, bloques de magma en vuelo y agujeros de lava que se regeneran / forzar: /function dke:force/furious_disk
execute if score $ph dke.fdk matches 1.. run function dke:fdk/tick
# Ultimate v211: EYE DASH (id 35, interruptor $p2edh dke.compat, usado $uedh dke.sq) / ejecutor: servidor / forzar: /function dke:force/eye_dash
execute if score $on dke.edh matches 1 run function dke:edh/tick
execute as @e[type=minecraft:block_display,tag=dke.fdk.m] at @s run function dke:fdk/m_tick
execute as @e[type=minecraft:marker,tag=dke.fdk.rb] at @s run function dke:fdk/rb_tick
