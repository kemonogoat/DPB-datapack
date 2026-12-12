# Ultimate v199: lista de ataques de Prime completa (sorteo directo p2/sq_pick, fin de lista p2/sq_end_chk). Ejecutor: global. Forzar: /function dke:p2/skip
# Ultimate v97: el cristal del laser de t31 (dke.f1lc) no cuenta como cristal/torre. Ejecutor: global. Forzar: /function dke:force/cp/t31
# Ultimate v91: RAIN AMETHYST (id 29, dke:ra/*, interruptor $p2ra dke.compat, usado $ura dke.sq). Ejecutor: global (cada tick desde p2/tick). Forzar: /function dke:force/rain_amethyst
# Ultimate v89: METEOR BURST (id 28, dke:mb/*, interruptor $p2mb dke.compat, usado $umb dke.sq). Ejecutor: global (cada tick desde p2/tick). Forzar: /function dke:force/meteor_burst
# v187: PLANIFICADOR DE ATAQUES DE ENDER DRAGON PRIME (llamado cada tick desde p2/tick, tras calcular $p2off).
# - 4 s (80 ticks) de cooldown entre ataques propios ($gap). OMNI-TRIDENT va aparte (siempre, ver omt/tick).
# - Con cristales vivos: los ataques salen por tirada como antes, pero solo con $gap=0 (flags $al* = 1).
# - Sin cristales (no se regeneran en fase 3): secuencia de 4 ataques DISTINTOS (v313, antes 3) (BLAST, VIRTUE, ENDER BLADE, DRAGON SMITE, GRAVITY-SHOCK) con 4 s entre ellos y 8 s de cooldown al final.
# - DEATHSTRIKE: solo al bajar la vida a 66 % y a 33 % (una vez cada uno, aunque los cristales curen despues), precedido por el kanji 死.
# beacons del SUPER DIVE (se mueven aunque cambie la fase)
execute as @e[type=minecraft:item_display,tag=dke.sdv.mv] at @s run function dke:sdv/mv_tick
execute if score $fdl dke.sq matches 1.. run function dke:p2/fd_late
# v342: beacons de FURIOUS DIVE (giran alrededor del centro)
execute as @e[type=minecraft:marker,tag=dke.fdarm] at @s run function dke:p2/fd_arm
# TORNADO HOLD (v190): estados de jugador siempre; tornado y laser mientras duren
execute if score $tn dke.sq matches 1.. run function dke:trn/step
execute if score $ta dke.tt matches 1.. run function dke:tt/tick
execute if score $gta dke.gm matches 1.. run function dke:gm/tick
execute if score $fa dke.fi matches 1.. run function dke:fi/tick
execute if score $va dke.ev matches 1.. run function dke:ev/tick
execute if score $fsa dke.fs matches 1.. run function dke:fs/tick
execute if score $sta dke.stw matches 1.. run function dke:stw/tick
execute if score $ska dke.sk matches 1.. run function dke:sk/tick
execute if score $mba dke.mb matches 1.. run function dke:mb/tick
execute if score $raa dke.ra matches 1.. run function dke:ra/tick
scoreboard players set $p3 dke.compat 0
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] run scoreboard players set $p3 dke.compat 1
execute if score $pause dke.cb matches 1 run return 0
execute unless score $p3 dke.compat matches 1 run scoreboard players set $p3p dke.sq 0
execute unless score $p3 dke.compat matches 1 if score $ptw dke.f1 matches 1 run function dke:f1/prime_off
# v339: cristal destruido (en Ender Dragon Prime, fase 3) -> $ccq=1: el dragon hace al instante un ataque FURIOUS al azar (en cuanto pueda, ver p2/cry_go)
execute store result score $cc dke.sq if entity @e[type=minecraft:end_crystal,tag=!dke.f1lc,predicate=dke:dragon_lair]
scoreboard players operation $ccd dke.sq = $ccp dke.sq
scoreboard players operation $ccd dke.sq -= $cc dke.sq
scoreboard players operation $ccp dke.sq = $cc dke.sq
execute unless score $p3 dke.compat matches 1 run scoreboard players set $ccg dke.sq 0
execute unless score $p3 dke.compat matches 1 run scoreboard players set $ccq dke.sq 0
execute if score $p3 dke.compat matches 1 if score $ccg dke.sq matches 1 if score $ccd dke.sq matches 1.. run scoreboard players set $ccq dke.sq 1
execute if score $p3 dke.compat matches 1 run scoreboard players set $ccg dke.sq 1
execute unless score $p3 dke.compat matches 1 run return 0
execute if predicate dke:chance_amb as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4},limit=1] at @s run playsound minecraft:entity.ender_dragon.growl hostile @a[predicate=dke:dragon_lair] ~ ~ ~ 1.25 0.9
execute if score $p3p dke.sq matches 0 run function dke:p2/sq_reset
scoreboard players set $p3p dke.sq 1
# v315: torres con los ataques de Chaos Prison
execute if score $p3 dke.compat matches 1 run function dke:f1/prime_towers
# v189: SUPER DIVE (carga + beacons) y REAPER en curso
execute if score $sd dke.sq matches 1.. run function dke:sdv/tick
execute if score $rp dke.sq matches 1.. run function dke:rpr/tick
execute as @e[type=minecraft:ender_dragon,tag=dke.sdv,scores={trueEnding_bosstime=1001..1040}] at @s run function dke:sdv/charge
execute unless entity @e[type=minecraft:ender_dragon,scores={trueEnding_bosstime=900..1999},limit=1] run tag @e[type=minecraft:ender_dragon,tag=dke.sdv] remove dke.sdv
# v188: ataque GOLDEN SPEAR en curso
execute if score $ga dke.sq matches 1.. run function dke:gsp/atk_tick
execute if score $tsd dke.sq matches 1.. run function dke:p2/dsd_tick
# Ultimate v110: los bloques son falling_block invisibles con un item_display (dke.dvid)
# Ultimate v108: efectos de DIVE COMBO y bloques de end stone con magic fire
execute if score $dvc dke.sq matches 1 run function dke:dvx/tick
execute if entity @e[type=minecraft:item_display,tag=dke.dvid,limit=1] run function dke:dvx/items
# Ultimate v111: ondas de impacto animadas de DIVE COMBO
execute if entity @e[type=minecraft:marker,tag=dke.dvsw,limit=1] run function dke:dvx/waves
# Ultimate v112: rayos de end_gateway de los impactos de DIVE COMBO
execute if entity @e[type=minecraft:marker,tag=dke.dvgw,limit=1] run function dke:dvx/gws
execute if score $fd dke.sq matches 1.. run function dke:p2/fd_tick
execute if score $hca dke.hc matches 1.. run function dke:hc/tick
# ocupado = algun ataque propio activo (no cuenta omt) o kanji en curso
scoreboard players set $busy dke.sq 0
execute if score #run ender_grid matches 1 run scoreboard players set $busy dke.sq 1
execute if score $act dke.ebl matches 1 run scoreboard players set $busy dke.sq 1
execute if score $act dke.gs matches 1 run scoreboard players set $busy dke.sq 1
execute if score $act dke.vrt matches 1 run scoreboard players set $busy dke.sq 1
execute if score $act dke.lzr matches 1 run scoreboard players set $busy dke.sq 1
execute if score $act dke.ds matches 1 run scoreboard players set $busy dke.sq 1
execute if score $dsp dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $ga dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $tn dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $act dke.ui matches 1 run scoreboard players set $busy dke.sq 1
execute if score $ta dke.tt matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $gta dke.gm matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $fa dke.fi matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $va dke.ev matches 1.. run scoreboard players set $busy dke.sq 1
execute if score #run ender_bil matches 1 run scoreboard players set $busy dke.sq 1
execute if entity @e[type=minecraft:marker,tag=dke.chg.q,limit=1] run scoreboard players set $busy dke.sq 1
execute if score #run ender_tri matches 1 run scoreboard players set $busy dke.sq 1
execute if score $fsa dke.fs matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $sta dke.stw matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $ska dke.sk matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $mba dke.mb matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $raa dke.ra matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $tz dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $sd dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $rp dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $tsd dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $fd dke.sq matches 1.. run scoreboard players set $busy dke.sq 1
execute if score $hcbz dke.hc matches 1 run scoreboard players set $busy dke.sq 1
# Ultimate v202: OBSIDIAN DISK (id 33, interruptor $p2osl dke.compat, usado $uosl dke.sq) (ocupado solo los 30 ticks de la invocacion) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute if score $osa dke.osl matches 1.. run scoreboard players set $busy dke.sq 1
# Ultimate v207: FURIOUS DISK (id 34, interruptor $p2fdk dke.compat, usado $ufdk dke.sq) (ocupado solo los 30 ticks de la invocacion) / ejecutor: global / forzar: /function dke:force/furious_disk
execute if score $fka dke.fdk matches 1.. run scoreboard players set $busy dke.sq 1
# Ultimate v211: EYE DASH (id 35, interruptor $p2edh dke.compat, usado $uedh dke.sq) / ejecutor: global / forzar: /function dke:force/eye_dash
execute if score $eha dke.edh matches 1.. run scoreboard players set $busy dke.sq 1
# DPB mod 1.0: ENDERBITE (id 37, interruptor $p2ebt dke.compat, usado $uebt dke.sq; lo hace el mod, el dragon lleva tag dke.ebt mientras dura) / ejecutor: global / forzar: /function dke:force/enderbite
execute if entity @e[type=minecraft:ender_dragon,tag=dke.ebt,limit=1] run scoreboard players set $busy dke.sq 1
# DPB mod 1.0.16: MEGADIVE (id 38, interruptor $p2mgd dke.compat, usado $umgd dke.sq; lo hace el mod, el dragon lleva tag dke.mgd mientras dura) / ejecutor: global / forzar: /function dke:force/megadive
execute if entity @e[type=minecraft:ender_dragon,tag=dke.mgd,limit=1] run scoreboard players set $busy dke.sq 1
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,trueEnding_bosstime=900..1999},limit=1] run scoreboard players set $busy dke.sq 1
execute if entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,trueEnding_bosstime=900..1999},limit=1] run scoreboard players set $dvb dke.sq 1
execute unless entity @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3..4,trueEnding_bosstime=900..1999},limit=1] run scoreboard players set $dvb dke.sq 0
# modo: 1 = sin cristales
execute store success score $m1 dke.sq unless entity @e[type=minecraft:end_crystal,tag=!dke.f1lc,predicate=dke:dragon_lair]
# marca los ataques de la lista usados (v355: con o sin cristales; DEATHSTRIKE y OMNI-TRIDENT no cuentan)
execute if score #run ender_grid matches 1 run scoreboard players set $ugd dke.sq 1
execute if score $act dke.ebl matches 1 run scoreboard players set $uebl dke.sq 1
execute if score $act dke.gs matches 1 run scoreboard players set $ugs dke.sq 1
execute if score $act dke.vrt matches 1 unless score $act dke.ds matches 1 if score $v dke.vrt matches 1 unless score $fvv dke.vrt matches 1 run scoreboard players set $uvrt dke.sq 1
execute if score $act dke.vrt matches 1 unless score $act dke.ds matches 1 if score $v dke.vrt matches 0 unless score $fv dke.vrt matches 1 run scoreboard players set $uvrh dke.sq 1
execute if score $act dke.vrt matches 1 unless score $act dke.ds matches 1 if score $fv dke.vrt matches 1 run scoreboard players set $ufvh dke.sq 1
execute if score $act dke.vrt matches 1 unless score $act dke.ds matches 1 if score $fvv dke.vrt matches 1 run scoreboard players set $ufvv dke.sq 1
execute if score $act dke.ui matches 1 run scoreboard players set $uui dke.sq 1
execute if score $ga dke.sq matches 1.. run scoreboard players set $ugp dke.sq 1
execute if score $dvb dke.sq matches 1 unless entity @e[type=minecraft:ender_dragon,tag=dke.sdv,limit=1] unless entity @e[type=minecraft:ender_dragon,tag=trueEnding_inattack_doubledive,limit=1] run scoreboard players set $udv dke.sq 1
execute if entity @e[type=minecraft:ender_dragon,tag=dke.sdv,limit=1] run scoreboard players set $usd dke.sq 1
execute if entity @e[type=minecraft:ender_dragon,tag=trueEnding_inattack_doubledive,limit=1] run scoreboard players set $utd dke.sq 1
execute if score $rp dke.sq matches 1.. run scoreboard players set $urp dke.sq 1
execute if score $tn dke.sq matches 1.. run scoreboard players set $utn dke.sq 1
execute if score $ta dke.tt matches 1.. run scoreboard players set $utt dke.sq 1
execute if score $gta dke.gm matches 1.. run scoreboard players set $ugm dke.sq 1
execute if score $fa dke.fi matches 1.. unless score $ffn dke.fi matches 1..3 run scoreboard players set $ufi dke.sq 1
execute if score $ffn dke.fi matches 1..3 run scoreboard players set $uff dke.sq 1
execute if score $va dke.ev matches 1.. run scoreboard players set $uev dke.sq 1
execute if score #run ender_bil matches 1 run scoreboard players set $ubi dke.sq 1
execute if entity @e[type=minecraft:marker,tag=dke.chg.q,limit=1] run scoreboard players set $ucg dke.sq 1
execute if score #run ender_tri matches 1 run scoreboard players set $utr dke.sq 1
execute if score $sd dke.sq matches 1.. run scoreboard players set $usd dke.sq 1
execute if score $fsa dke.fs matches 1.. run scoreboard players set $ufs dke.sq 1
execute if score $sta dke.stw matches 1.. run scoreboard players set $ustw dke.sq 1
execute if score $ska dke.sk matches 1.. run scoreboard players set $usk dke.sq 1
execute if score $mba dke.mb matches 1.. run scoreboard players set $umb dke.sq 1
execute if score $raa dke.ra matches 1.. run scoreboard players set $ura dke.sq 1
execute if score $fd dke.sq matches 1.. run scoreboard players set $ufd dke.sq 1
execute if score $hca dke.hc matches 1.. run scoreboard players set $uhc dke.sq 1
# Ultimate v129: BLAST normal o FURIOUS BLAST segun $fur. Forzar: /function dke:force/furious_blast
execute if score $act dke.lzr matches 1 unless score $fur dke.lzr matches 1 run scoreboard players set $ulzr dke.sq 1
execute if score $act dke.lzr matches 1 if score $fur dke.lzr matches 1 run scoreboard players set $ufbl dke.sq 1
# Ultimate v132: SOUL DRILL usado. Forzar: /function dke:force/soul_drill
# Ultimate v200: SOUL DRILL o FURIOUS DRILL segun $fur dke.sd / forzar: /function dke:force/furious_drill
execute if score $act dke.sd matches 1 unless score $fur dke.sd matches 1 run scoreboard players set $usdr dke.sq 1
execute if score $act dke.sd matches 1 if score $fur dke.sd matches 1 run scoreboard players set $ufdr dke.sq 1
# Ultimate v202: OBSIDIAN DISK (id 33, interruptor $p2osl dke.compat, usado $uosl dke.sq) / ejecutor: global / forzar: /function dke:force/obsidian_disk
execute if score $osa dke.osl matches 1.. run scoreboard players set $uosl dke.sq 1
# Ultimate v207: FURIOUS DISK (id 34, interruptor $p2fdk dke.compat, usado $ufdk dke.sq) / ejecutor: global / forzar: /function dke:force/furious_disk
execute if score $fka dke.fdk matches 1.. run scoreboard players set $ufdk dke.sq 1
# Ultimate v211: EYE DASH (id 35, interruptor $p2edh dke.compat, usado $uedh dke.sq) / ejecutor: global / forzar: /function dke:force/eye_dash
# Ultimate v216: separa EYE DASH ($fur dke.edh 0) de FURIOUS EYE DASH ($fur 1) / ejecutor: global / forzar: /function dke:force/furious_eye_dash
execute if score $eha dke.edh matches 1.. unless score $fur dke.edh matches 1 run scoreboard players set $uedh dke.sq 1
execute if score $eha dke.edh matches 1.. if score $fur dke.edh matches 1 run scoreboard players set $ufedh dke.sq 1
scoreboard players set $un dke.sq 0
scoreboard players operation $un dke.sq += $ugd dke.sq
scoreboard players operation $un dke.sq += $uebl dke.sq
scoreboard players operation $un dke.sq += $ugs dke.sq
scoreboard players operation $un dke.sq += $uvrt dke.sq
scoreboard players operation $un dke.sq += $ulzr dke.sq
scoreboard players operation $un dke.sq += $uvrh dke.sq
scoreboard players operation $un dke.sq += $ugp dke.sq
scoreboard players operation $un dke.sq += $udv dke.sq
scoreboard players operation $un dke.sq += $usd dke.sq
scoreboard players operation $un dke.sq += $utd dke.sq
scoreboard players operation $un dke.sq += $urp dke.sq
scoreboard players operation $un dke.sq += $utn dke.sq
scoreboard players operation $un dke.sq += $utt dke.sq
scoreboard players operation $un dke.sq += $ugm dke.sq
scoreboard players operation $un dke.sq += $ufi dke.sq
scoreboard players operation $un dke.sq += $uev dke.sq
scoreboard players operation $un dke.sq += $ucr dke.sq
scoreboard players operation $un dke.sq += $ubi dke.sq
scoreboard players operation $un dke.sq += $ucg dke.sq
scoreboard players operation $un dke.sq += $utr dke.sq
scoreboard players operation $un dke.sq += $ufs dke.sq
scoreboard players operation $un dke.sq += $ustw dke.sq
scoreboard players operation $un dke.sq += $ufvh dke.sq
scoreboard players operation $un dke.sq += $ufvv dke.sq
scoreboard players operation $un dke.sq += $uui dke.sq
scoreboard players operation $un dke.sq += $ufbl dke.sq
scoreboard players operation $un dke.sq += $usdr dke.sq
scoreboard players operation $un dke.sq += $ufdr dke.sq
scoreboard players operation $un dke.sq += $uosl dke.sq
scoreboard players operation $un dke.sq += $ufdk dke.sq
scoreboard players operation $un dke.sq += $uedh dke.sq
scoreboard players operation $un dke.sq += $ufedh dke.sq
scoreboard players operation $un dke.sq += $uebt dke.sq
# DPB mod 1.0.16: MEGADIVE (id 38, interruptor $p2mgd dke.compat, usado $umgd dke.sq; lo hace el mod, el dragon lleva tag dke.mgd mientras dura) / ejecutor: global / forzar: /function dke:force/megadive
scoreboard players operation $un dke.sq += $umgd dke.sq
scoreboard players operation $un dke.sq += $usk dke.sq
scoreboard players operation $un dke.sq += $umb dke.sq
scoreboard players operation $un dke.sq += $ura dke.sq
scoreboard players operation $un dke.sq += $ufd dke.sq
scoreboard players operation $un dke.sq += $uff dke.sq
# v320: triple dive + super dive cuentan como 1 ataque de la secuencia
execute if score $utd dke.sq matches 1 if score $usd dke.sq matches 1 run scoreboard players remove $un dke.sq 1
execute if score $utd dke.sq matches 1 if score $usd dke.sq matches 1 if score $udv dke.sq matches 1 run scoreboard players remove $un dke.sq 1
# v353: memoria del ultimo ataque lanzado (id de sq_pick) para no repetirlo
execute if score $busy dke.sq matches 1 run scoreboard players operation $lastpk dke.sq = $pk dke.sq
# v357: los FURIOUS (tambien los que salen al romper un cristal) cuentan en la lista; solo quedan fuera los situacionales/pasivos (DEATHSTRIKE, OMNI-TRIDENT, GOLDEN SPEAR, CORONA SHOTGUN, ESQUIVA, CRYSTAL RAID)
# fin de un ataque: cooldown 4 s, o 6 s si era el 4o de la secuencia (v313: antes el 3o)
# v314: en modo secuencia (sin cristales, $m1=1) NO hay cooldown entre los 4 ataques consecutivos; solo tras el 4o (sq_done, 6 s). Con cristales sigue el cooldown de 4 s
execute if score $busy dke.sq matches 0 if score $pb dke.sq matches 1 unless score $m1 dke.sq matches 1 run scoreboard players set $gap dke.sq 80
# v362: SIN cristales ($m1=1): 3 ataques seguidos (gap 0) y luego 4 s; CON cristales: 4 s entre cada ataque. Sin pausas extra
execute if score $busy dke.sq matches 0 if score $pb dke.sq matches 1 if score $m1 dke.sq matches 1 run scoreboard players add $sqn dke.sq 1
execute if score $busy dke.sq matches 0 if score $pb dke.sq matches 1 if score $m1 dke.sq matches 1 run scoreboard players set $gap dke.sq 0
execute if score $busy dke.sq matches 0 if score $pb dke.sq matches 1 if score $m1 dke.sq matches 1 if score $sqn dke.sq matches 3.. run scoreboard players set $gap dke.sq 80
execute if score $busy dke.sq matches 0 if score $pb dke.sq matches 1 if score $m1 dke.sq matches 1 if score $sqn dke.sq matches 3.. run scoreboard players set $sqn dke.sq 0
execute if score $busy dke.sq matches 0 if score $pb dke.sq matches 1 unless score $m1 dke.sq matches 1 run scoreboard players set $sqn dke.sq 0
# v211: CRYSTAL RAID acabado por el primer impacto: el dragon puede atacar ya
execute if score $crskip dke.cr matches 1 run scoreboard players set $gap dke.sq 0
scoreboard players set $crskip dke.cr 0
# v355: LISTA TOTAL (bolsa aleatoria): un ataque ya usado no se repite hasta haber hecho TODOS los de la lista; al completarla se reinicia
# $ntot = ataques de la lista activos (flags); $pu = ataques de la lista ya hechos
scoreboard players set $ntot dke.sq 1
execute if score $p2grid dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2ebl dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2gs dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2vrt dke.compat matches 1 run scoreboard players add $ntot dke.sq 2
execute if score $p2laser dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2dive dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2tdv dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2rpr dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2trn dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2tt dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2gm dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fi dke.compat matches 1 run scoreboard players add $ntot dke.sq 2
execute if score $p2ev dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2bil dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2tri dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fs dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2stw dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fvh dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fvv dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2ui dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fbl dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2sd dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fdr dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2osl dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fdk dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2edh dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2fedh dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2ebt dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
# DPB mod 1.0.16: MEGADIVE (id 38, interruptor $p2mgd dke.compat, usado $umgd dke.sq; lo hace el mod, el dragon lleva tag dke.mgd mientras dura) / ejecutor: global / forzar: /function dke:force/megadive
execute if score $p2mgd dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2sk dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2mb dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
execute if score $p2ra dke.compat matches 1 run scoreboard players add $ntot dke.sq 1
scoreboard players set $pu dke.sq 0
scoreboard players operation $pu dke.sq += $ugd dke.sq
scoreboard players operation $pu dke.sq += $uebl dke.sq
scoreboard players operation $pu dke.sq += $ugs dke.sq
scoreboard players operation $pu dke.sq += $uvrt dke.sq
scoreboard players operation $pu dke.sq += $uvrh dke.sq
scoreboard players operation $pu dke.sq += $ulzr dke.sq
scoreboard players operation $pu dke.sq += $udv dke.sq
scoreboard players operation $pu dke.sq += $utd dke.sq
scoreboard players operation $pu dke.sq += $urp dke.sq
scoreboard players operation $pu dke.sq += $utn dke.sq
scoreboard players operation $pu dke.sq += $utt dke.sq
scoreboard players operation $pu dke.sq += $ugm dke.sq
scoreboard players operation $pu dke.sq += $ufi dke.sq
scoreboard players operation $pu dke.sq += $uev dke.sq
scoreboard players operation $pu dke.sq += $ubi dke.sq
scoreboard players operation $pu dke.sq += $ucg dke.sq
scoreboard players operation $pu dke.sq += $utr dke.sq
scoreboard players operation $pu dke.sq += $ufs dke.sq
scoreboard players operation $pu dke.sq += $ustw dke.sq
scoreboard players operation $pu dke.sq += $ufvh dke.sq
scoreboard players operation $pu dke.sq += $ufvv dke.sq
scoreboard players operation $pu dke.sq += $uui dke.sq
scoreboard players operation $pu dke.sq += $ufbl dke.sq
scoreboard players operation $pu dke.sq += $usdr dke.sq
scoreboard players operation $pu dke.sq += $ufdr dke.sq
scoreboard players operation $pu dke.sq += $uosl dke.sq
scoreboard players operation $pu dke.sq += $ufdk dke.sq
scoreboard players operation $pu dke.sq += $uedh dke.sq
scoreboard players operation $pu dke.sq += $ufedh dke.sq
scoreboard players operation $pu dke.sq += $uebt dke.sq
# DPB mod 1.0.16: MEGADIVE (id 38, interruptor $p2mgd dke.compat, usado $umgd dke.sq; lo hace el mod, el dragon lleva tag dke.mgd mientras dura) / ejecutor: global / forzar: /function dke:force/megadive
scoreboard players operation $pu dke.sq += $umgd dke.sq
scoreboard players operation $pu dke.sq += $usk dke.sq
scoreboard players operation $pu dke.sq += $umb dke.sq
scoreboard players operation $pu dke.sq += $ura dke.sq
scoreboard players operation $pu dke.sq += $ufd dke.sq
scoreboard players operation $pu dke.sq += $uff dke.sq
# Ultimate v199: quitado el seguro anti-atasco de 20 s que borraba la lista a medias (ya no hace falta: los ataques se marcan al lanzarse)
# Ultimate v199: la lista ya NO se acorta con los cristales rotos ($lim quitado): se reinicia solo cuando han salido todos sus ataques (p2/sq_end_chk)
execute if score $busy dke.sq matches 0 if score $pb dke.sq matches 1 run function dke:p2/sq_end_chk
scoreboard players operation $pb dke.sq = $busy dke.sq
# v355: (quitado) la lista ya no se borra cuando hay cristales: persiste hasta completarse
execute if score $busy dke.sq matches 0 if score $gap dke.sq matches 1.. run scoreboard players remove $gap dke.sq 1
# $p2off: sin ataques de DKE/TRU.E mientras hay cooldown, un ataque propio activo o modo secuencia
execute if score $m1 dke.sq matches 1 run scoreboard players set $p2off dke.compat 1
execute if score $gap dke.sq matches 1.. run scoreboard players set $p2off dke.compat 1
execute if score $busy dke.sq matches 1 run scoreboard players set $p2off dke.compat 1
# banderas de permiso (modo 0: tiradas normales cuando no hay cooldown)
scoreboard players set $alts dke.sq 0
scoreboard players set $alebl dke.sq 0
scoreboard players set $algs dke.sq 0
scoreboard players set $alvrt dke.sq 0
scoreboard players set $allzr dke.sq 0
scoreboard players set $algp dke.sq 0
scoreboard players set $alsd dke.sq 0
scoreboard players set $alrp dke.sq 0
scoreboard players set $altd dke.sq 0
scoreboard players set $altn dke.sq 0
scoreboard players set $altt dke.sq 0
scoreboard players set $algm dke.sq 0
scoreboard players set $alfi dke.sq 0
# v208: ya NO hay tiradas de 1 %/tick en modo cristales: en ambos modos se elige al azar del pool completo con p2/sq_pick (sq_allow desactivado)
# GOLDEN SPEAR en modo cristales: tirada 1 %/tick
# modo cristales: tiradas de SUPER DIVE, REAPER y TRIPLE DIVE (1 %/tick cada una cuando no hay cooldown)
execute unless score $test dke.compat matches 1 if score $alrp dke.sq matches 1 if score $p2rpr dke.compat matches 1 if predicate true_ending:chance/1_percent as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0},limit=1] at @s run function dke:rpr/start
execute unless score $test dke.compat matches 1 if score $altn dke.sq matches 1 if score $p2trn dke.compat matches 1 if predicate true_ending:chance/1_percent as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0},limit=1] at @s run function dke:trn/start
execute unless score $test dke.compat matches 1 if score $altt dke.sq matches 1 if score $p2tt dke.compat matches 1 if predicate true_ending:chance/1_percent as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0},limit=1] at @s run function dke:tt/start
execute unless score $test dke.compat matches 1 if score $algm dke.sq matches 1 if score $p2gm dke.compat matches 1 if predicate true_ending:chance/1_percent as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0},limit=1] at @s run function dke:gm/start
execute unless score $test dke.compat matches 1 if score $alfi dke.sq matches 1 if score $p2fi dke.compat matches 1 if predicate true_ending:chance/1_percent as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0},limit=1] at @s run function dke:fi/start
# kanji en curso
execute if score $dsp dke.sq matches 1.. run function dke:ds/pre_tick
# DEATHSTRIKE por umbral de vida (66 % = 676, 33 % = 338 sobre 1024), una vez cada uno
execute as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,scores={dke.phase=3},limit=1] store result score $hp dke.sq run data get entity @s Health 1
# v28: DEATHSTRIKE ya NO espera el cooldown ($gap): arranca en cuanto ningun ataque esta activo tras bajar la vida a 66 % / 33 % (antes solo salia si $gap=0 justo cuando no habia ataque, y la tirada normal de ataques se lo comia)
execute unless score $test dke.compat matches 1 if score $p2ds dke.compat matches 1 unless score $seq dke.compat matches 1 if score $busy dke.sq matches 0 if score $ds66 dke.sq matches 0 if score $hp dke.sq matches ..676 run function dke:ds/pre_66
execute unless score $test dke.compat matches 1 if score $p2ds dke.compat matches 1 unless score $seq dke.compat matches 1 if score $busy dke.sq matches 0 if score $ds66 dke.sq matches 1 if score $ds33 dke.sq matches 0 if score $hp dke.sq matches ..338 run function dke:ds/pre_33
# v339: ataque furious por cristal destruido (antes del pool normal; sin esperar al cooldown)
execute unless score $test dke.compat matches 1 if score $ccq dke.sq matches 1 if score $busy dke.sq matches 0 unless score $seq dke.compat matches 1 as @e[type=minecraft:ender_dragon,tag=dke.started,tag=!trueEnding_mirrordragon,tag=!trueEnding_inattack,scores={dke.phase=3..4,dke.seq=0},limit=1] at @s run function dke:p2/cry_go
# arranca el siguiente ataque al azar del pool (modo cristales: cada 4 s sin limite de repeticion; modo secuencia: 3 distintos y cooldown de 6 s)
# Ultimate v110: no empieza ataques mientras el dragon va a posarse o esta posado ($prc, p2/perch_chk)
function dke:p2/perch_chk
# Ultimate v117: las tiradas, DEATHSTRIKE por vida, FURIOUS por cristal y sq_pick llevan "unless score $test dke.compat matches 1" (MODO TEST). Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute unless score $test dke.compat matches 1 if score $busy dke.sq matches 0 if score $gap dke.sq matches 0 unless score $seq dke.compat matches 1 unless score $prc dke.sq matches 1 run function dke:p2/sq_pick
