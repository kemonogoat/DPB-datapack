# v34: FURIOUS HYPERCHARGE
scoreboard objectives add dke.hc dummy
scoreboard players set $hca dke.hc 0
scoreboard players set $hcbz dke.hc 0
scoreboard players set $hcpar dke.hc 0
scoreboard players set $20 dke.hc 20
scoreboard players set $4 dke.hc 4
scoreboard players set $m1 dke.hc -1
scoreboard players set $hcb dke.hc 0
scoreboard players set $hcw dke.hc -1
scoreboard players set $p2hc dke.compat 1
scoreboard players set $uhc dke.sq 0
# DPB mod 1.0.2g: flechas de las lluvias de flechas con contorno morado (Glowing + equipo dke_arw)
team add dke_arw
team modify dke_arw color dark_purple
team add dke_hc
team modify dke_hc color dark_purple
scoreboard objectives add dke.raid dummy
# Ultimate v163: ISLA JARDIN (dke:isl/*)
scoreboard objectives add dke.isl dummy
scoreboard players set #4 dke.isl 4
schedule function dke:tick_1s 1s replace
scoreboard objectives add dke.time dummy
scoreboard objectives add dke.time.sound dummy
scoreboard objectives add dke.time.forced_land dummy
scoreboard objectives add dke.time.generic dummy
scoreboard objectives add dke.time.meteors dummy
scoreboard objectives add dke.cooldown dummy
scoreboard objectives add dke.state dummy
scoreboard objectives add dke.alive dummy
scoreboard objectives add dke.success dummy
scoreboard objectives add dke.random dummy
scoreboard objectives add dke.temp dummy
scoreboard objectives add dke.edk dummy
scoreboard objectives add dke.difficulty dummy
scoreboard objectives add dke.ominous dummy
scoreboard objectives add dke.type dummy
scoreboard objectives add dke.next_type dummy
scoreboard objectives add dke.count dummy
scoreboard objectives add dke.health dummy
scoreboard objectives add dke.has_end_crystals dummy
scoreboard objectives add dke.player_health health
scoreboard objectives add dke.ability_1 dummy
scoreboard objectives add dke.ability_2 dummy
scoreboard objectives add dke.ability_3 dummy
# DPB mod 1.0.38: marcadores de los objetos del DKE borrados (limpia mundos viejos) / ejecutor: carga / forzar: /reload
scoreboard objectives remove dke.pickaxe_count
scoreboard objectives remove dke.anchor_id
scoreboard objectives add dke.x dummy
scoreboard objectives add dke.y dummy
scoreboard objectives add dke.z dummy
scoreboard objectives remove dke.w_stick
scoreboard objectives remove dke.pickaxe
scoreboard objectives add dke.compat dummy
# Ultimate v138: encendido al entrar al End y modo reposo (dke:gate/tick)
scoreboard objectives add dke.gate dummy
# DPB mod 1.0.31: dke.qte = progreso del QTE propio (0-100, -1 sin QTE), dke.qtr = ultimo resultado (1 exito, 2 fallo); los pone el mod (dpb.qte.Qte). Ejecutor: carga. Forzar: /reload
scoreboard objectives add dke.qte dummy
scoreboard objectives add dke.qtr dummy
scoreboard objectives add dke.phase dummy
scoreboard objectives add dke.lift dummy
scoreboard objectives add dke.shield dummy
scoreboard objectives add dke.phase_t dummy
function dke:compat/bar_init
team add dke.dragonkin
scoreboard objectives add dke.f1 dummy
# DPB mod 1.0: el mod protege los bloques (dpb.island.ArenaGuard); si una version vieja dejo mobGriefing apagado, se devuelve
execute if score $dke.nogrief dke.compat matches 1 if score $dke.prev_grief dke.compat matches 1 run gamerule mobGriefing true
scoreboard players reset $dke.nogrief dke.compat
scoreboard players reset $dke.prev_grief dke.compat
scoreboard objectives remove dke.rg
scoreboard objectives remove dke.rgid
scoreboard objectives add dke.f1b dummy
scoreboard players set $20 dke.f1 20
scoreboard players set $8 dke.f1 8
scoreboard players set $2 dke.f1 2
scoreboard players set $4 dke.f1 4
scoreboard objectives add dke.hzang dummy
scoreboard players set $100 dke.f1 100
scoreboard players set $700 dke.f1 700
# DPB mod 1.0.35: constante para f1/passives (preseleccion de torres cada 20 ticks) / ejecutor: carga / forzar: /reload
scoreboard players set $20 dke.f1 20
scoreboard players set $36000 dke.f1 36000
scoreboard objectives add dke.hzx dummy
# Ultimate v195: id rayo-brazo y radio (decimas) de los rayos de Chaos Prison mientras se abren (hazards/arm_grow)
scoreboard objectives add dke.hzid dummy
scoreboard objectives add dke.hzr dummy
scoreboard players set $10 dke.f1 10
scoreboard objectives add dke.seq dummy
scoreboard objectives add dke.seqshow dummy
execute unless score $seq dke.compat matches 0.. run scoreboard players set $seq dke.compat 0
scoreboard objectives add dke.hp dummy
scoreboard objectives add dke.mus dummy
scoreboard objectives add dke.ret dummy
scoreboard objectives add dke.mus_t dummy
# v50: musica intro + fase 1
scoreboard players set $intro_at dke.compat 375
execute unless score $im dke.compat matches 0.. run function dke:compat/music_reset
scoreboard players set $next dke.compat 0
# v51
scoreboard objectives add dke.intro dummy
scoreboard players set $66 dke.f1 66
scoreboard players set $80 dke.f1 80
scoreboard players set $20 dke.f1 20
# v55: musica fase 2 y charla de la fase 2
scoreboard players set $ps dke.compat 0
scoreboard players set $pz dke.compat 0
scoreboard players set $pnext dke.compat 0
scoreboard players set $tk dke.compat -1
scoreboard players set $tl dke.compat 0
scoreboard players set $tn dke.compat 0
scoreboard players set $p1t dke.compat 1
# v62
scoreboard objectives add dke.vw dummy
# v63: modo prueba de la fase 2 (1 = solo el dive con onda vertical)
execute unless score $p2test dke.compat matches 0.. run scoreboard players set $p2test dke.compat 1
scoreboard players set $p2off dke.compat 0
# v64: interruptores de los ataques de prueba de la fase 2 (1 = activo)
execute unless score $p2laser dke.compat matches 0.. run scoreboard players set $p2laser dke.compat 1
scoreboard players set $p2dive dke.compat 0
# v68: ataque del laser reescrito: objetivo propio dke.lzr (sin tocar dke.vw ni dke.f1)
scoreboard objectives add dke.lzr dummy
scoreboard players set $2 dke.lzr 2
# Ultimate v100: constante y limpieza de los efectos de BLAST. Ejecutor: global. Forzar: /reload
scoreboard players set $4 dke.lzr 4
kill @e[type=minecraft:marker,tag=dke.lzr.org]
scoreboard players set $act dke.lzr 0
scoreboard players set $t dke.lzr 0
scoreboard players set $n dke.lzr 0
kill @e[type=minecraft:marker,tag=dke.lzr.zone]
kill @e[type=minecraft:creeper,tag=dke.lzr.cre]
execute as @e[type=minecraft:ender_dragon,tag=dke.lzr.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.lzr.mark] remove dke.lzr.mark
# v69: musica nueva (dke:music/*)
scoreboard objectives add dke.mf dummy
scoreboard objectives add dke.mt dummy
scoreboard players set $20 dke.compat 20
scoreboard players set $40 dke.compat 40
scoreboard players set $mst dke.compat 0
scoreboard players set $ff dke.compat 0
scoreboard players set $amb dke.compat 0
# v76: ataque BLAST (formas + laser x3, antes "ataque del laser") DESACTIVADO por defecto. Reactivar: /scoreboard players set $p2laser dke.compat 1
scoreboard players set $p2laser dke.compat 0
# v77: ataque VIRTUE (dke:vrt/*)
scoreboard objectives add dke.vrt dummy
scoreboard players set $3 dke.vrt 3
scoreboard players set $4 dke.vrt 4
scoreboard players set $10 dke.vrt 10
scoreboard players set $act dke.vrt 0
scoreboard players set $t dke.vrt 0
scoreboard players set $p2vrt dke.compat 1
scoreboard players set $40 dke.vrt 40
scoreboard players set $2 dke.vrt 2
scoreboard players set $20 dke.vrt 20
# v70 (musica): aparicion del dragon
scoreboard objectives add dke.holdt dummy
execute unless score $dlen dke.compat matches 1.. run scoreboard players set $dlen dke.compat 580
execute unless score $tpre dke.compat matches 1.. run scoreboard players set $tpre dke.compat 250
scoreboard players set $ist dke.compat 0
scoreboard players set $v dke.vrt 0
# v97: GRAVITY-SHOCK (dke:gsh/*)
scoreboard objectives add dke.gs dummy
scoreboard players set $4 dke.gs 4
scoreboard players set $gint dke.gs 10
scoreboard players set $30 dke.gs 30
scoreboard players set $act dke.gs 0
scoreboard players set $t dke.gs 0
scoreboard players set $gcd dke.gs 600
scoreboard players set $p2gs dke.compat 0
# v98: GRAVITY-SHOCK a menudo para TESTEAR (para volver a "raro": $gcdn 2400, $gpm 3, $gcd 600)
scoreboard players set $gcd dke.gs 100
scoreboard players set $gcdn dke.gs 200
scoreboard players set $gpm dke.gs 50
# v98: VIRTUE (H y V) DESACTIVADO temporalmente. Reactivar: /scoreboard players set $p2vrt dke.compat 1
scoreboard players set $p2vrt dke.compat 0
# v106: HYPER-SHOCK (dke:hsh/*) - ELIMINADO COMPLETAMENTE EN v4
# v108: ENDER BLADE (dke:ebl/*, objetivo dke.ebl). Interruptor: /scoreboard players set $p2ebl dke.compat 0 (desactivar). Test: espera inicial $ecd, 5 % por tick ($epm), espera $ecdn tras cada uso
scoreboard objectives add dke.ebl dummy
scoreboard players set $2 dke.ebl 2
scoreboard players set $act dke.ebl 0
scoreboard players set $t dke.ebl 0
execute unless score $p2ebl dke.compat matches 0.. run scoreboard players set $p2ebl dke.compat 1
scoreboard players set $ecd dke.ebl 200
scoreboard players set $ecdn dke.ebl 200
scoreboard players set $epm dke.ebl 50
kill @e[type=minecraft:marker,tag=dke.ebl.c]
execute as @e[type=minecraft:ender_dragon,tag=dke.ebl.mark] run tag @s remove trueEnding_inattack
tag @e[type=minecraft:ender_dragon,tag=dke.ebl.mark] remove dke.ebl.mark
# v126: dialogos periodicos del dragon en fase 2 DESACTIVADOS temporalmente. Reactivar: /scoreboard players set $p2talk dke.compat 1
scoreboard players set $p2talk dke.compat 0
# v126: para probar VIRTUE-V: VIRTUE activo (solo la V; la H sigue apagada porque $vh dke.vrt no es 1) y ENDER BLADE apagado. Volver: /scoreboard players set $p2ebl dke.compat 1 y /scoreboard players set $p2vrt dke.compat 0
scoreboard players set $p2vrt dke.compat 1
scoreboard players set $p2ebl dke.compat 0
# v130: para probar TERMINAL STRIKE solo: VIRTUE (VIRTUE-V) y ENDER BLADE apagados. Volver: /scoreboard players set $p2vrt dke.compat 1 o $p2ebl 1
scoreboard players set $p2vrt dke.compat 0
scoreboard players set $p2ebl dke.compat 0
# v140: DEATHSTRIKE (dke:ds/*, objetivos dke.ds y dke.ds2). Interruptor: /scoreboard players set $p2ds dke.compat 0 (desactivar). Test: espera inicial $dcd, 5 % por tick ($dpm), espera $dcdn tras cada uso
scoreboard objectives add dke.ds dummy
scoreboard objectives add dke.ds2 dummy
scoreboard players set $2 dke.ds 2
scoreboard players set $4 dke.ds 4
scoreboard players set $5 dke.ds 8
scoreboard players set $sg dke.ds 0
scoreboard players set $act dke.ds 0
scoreboard players set $t dke.ds 0
scoreboard players set $dcd dke.ds 200
scoreboard players set $dcdn dke.ds 300
scoreboard players set $dpm dke.ds 50
scoreboard players set $rmax dke.ds 4
kill @e[type=minecraft:marker,tag=dke.ds]
execute as @e[type=minecraft:ender_dragon,tag=dke.ds.mark] run function dke:ds/unmark
scoreboard objectives add dke.gsp dummy
scoreboard players set $2 dke.gsp 2
scoreboard players set $8 dke.gsp 8
scoreboard players set $t dke.gsp 0
function dke:gsp/clear
scoreboard players set $p2ds dke.compat 1
scoreboard players set $p2vrt dke.compat 0
scoreboard players set $p2ebl dke.compat 0
# v156: OMNI-TRIDENT (dke:omt/*, objetivos dke.omt y dke.omx). Interruptor: /scoreboard players set $p2omt dke.compat 0 (desactivar). Test: espera inicial $ocd, 5 % por tick ($opm), espera $ocdn tras cada uso
scoreboard objectives add dke.omt dummy
scoreboard objectives add dke.omx dummy
scoreboard objectives add dke.omc dummy
scoreboard players set $2 dke.omt 2
scoreboard players set $8 dke.omt 8
scoreboard players set $act dke.omt 0
scoreboard players set $t dke.omt 0
scoreboard players set $ocd dke.omt 200
scoreboard players set $ocdn dke.omt 300
scoreboard players set $opm dke.omt 50
scoreboard players set $pdraw dke.omt 0
scoreboard players set $ocyc dke.omt 3
kill @e[type=minecraft:marker,tag=dke.omt]
execute as @e[type=minecraft:ender_dragon,tag=dke.omt.mark] run function dke:omt/unmark
scoreboard players set $p2omt dke.compat 1
# v156: para probar OMNI-TRIDENT solo: DEATHSTRIKE ($p2ds) apagado (junto con DRAGON SMITE, VIRTUE y ENDER BLADE). Volver: /scoreboard players set $p2ds dke.compat 1
scoreboard players set $p2ds dke.compat 0
# v176: SUBFASE INICIAL de la Chaos Prison (dke:p1s/*). Interruptor: /scoreboard players set $p1on dke.compat 0 (apagado = como antes)
execute unless score $p1on dke.compat matches 0.. run scoreboard players set $p1on dke.compat 1
execute unless score $tcv dke.f1 matches 1.. run scoreboard players set $tcv dke.f1 20
scoreboard players set $2 dke.compat 2
function dke:p1s/reset
# v178: secuencia de la estrella (dke:p1s/*). $L = duracion de la caida de la estrella en ticks
scoreboard objectives add dke.p1s dummy
# Ultimate v155: perlas de ender al centro (inicio/final x100, tick, angulo) y rayos de aparicion de la raid / ejecutor: servidor / forzar: /reload
scoreboard objectives add dke.rsx dummy
scoreboard objectives add dke.rsy dummy
scoreboard objectives add dke.rsz dummy
scoreboard objectives add dke.rex dummy
scoreboard objectives add dke.rey dummy
scoreboard objectives add dke.rez dummy
scoreboard objectives add dke.rpt dummy
scoreboard objectives add dke.rpa dummy
# Ultimate v160: espiral del fragmento y la estrella (angulo dke.sxa, altura dke.sxh) y constantes / ejecutor: servidor / forzar: /reload
scoreboard objectives add dke.sxa dummy
scoreboard objectives add dke.sxh dummy
scoreboard players set $m1 dke.p1s -1
scoreboard players set $2 dke.p1s 2
scoreboard players set $20 dke.p1s 20
scoreboard players set $360 dke.p1s 360
scoreboard players set $5 dke.p1s 5
scoreboard players set $9 dke.p1s 9
scoreboard players set $10 dke.p1s 10
scoreboard players set $30 dke.p1s 30
scoreboard players set $60 dke.p1s 60
scoreboard players set $720 dke.p1s 720
execute unless score $rq dke.raid matches 0.. run scoreboard players set $rq dke.raid 0
scoreboard players set $6 dke.p1s 6
scoreboard players set $200 dke.p1s 200
scoreboard players set $360 dke.p1s 360
scoreboard players set $L dke.p1s 80
# v180: musica de la fase 1 (dke:music/p1m_*). Duraciones de las pistas en ticks (bucles)
scoreboard objectives add dke.pmh dummy
scoreboard objectives add dke.sbd dummy
scoreboard objectives add dke.sbl dummy
# v116: salida del mundo (para relanzar la musica al volver)
scoreboard objectives add dke.left minecraft.custom:minecraft.leave_game
# Ultimate v160: welcome (342,57 s)
scoreboard players set $pml1 dke.compat 6851
scoreboard players set $pml2 dke.compat 2742
scoreboard players set $pml4 dke.compat 3481
scoreboard players set $pmn dke.compat 0
# v186: ENDER DRAGON PRIME con TODOS los ataques activos (DKE + TRUE ENDING + propios). Fin del modo prueba ($p2test=0 -> $p2off=0: vuelven dragon_tick de DKE, a_main de TRU.E y habilidades de cristales).
scoreboard players set $p2test dke.compat 0
scoreboard players set $p2off dke.compat 0
scoreboard players set $p2laser dke.compat 1
scoreboard players set $p2vrt dke.compat 1
scoreboard players set $p2ebl dke.compat 1
scoreboard players set $p2ds dke.compat 1
scoreboard players set $p2omt dke.compat 1
scoreboard players set $p2gs dke.compat 1
# GRAVITY-SHOCK vuelve a ser "raro" (valores originales)
scoreboard players set $gcd dke.gs 600
scoreboard players set $gcdn dke.gs 2400
scoreboard players set $gpm dke.gs 3
# el laser de torre/cristal (dano instantaneo) sigue DESACTIVADO ($lsrx=0, ver crystals/laser/end_crystal_laser_trigger)
scoreboard players set $lsrx dke.compat 0
# v187: planificador de Prime (objetivo dke.sq)
scoreboard objectives add dke.sq dummy
# Ultimate v108: edad de los bloques de end stone del DIVE COMBO
scoreboard objectives add dke.dva dummy
# Ultimate v110: ticks que lleva posado el dragon (compat/phase_pin)
scoreboard objectives add dke.perch dummy
scoreboard players set $dvc dke.sq 0
scoreboard players set $gap dke.sq 80
scoreboard players set $pb dke.sq 0
scoreboard players set $p3p dke.sq 0
scoreboard players set $dsp dke.sq 0
scoreboard players set $ds66 dke.sq 0
scoreboard players set $ds33 dke.sq 0
scoreboard players set $p3 dke.compat 0
function dke:cb/init
function dke:p2/sq_reset
# VIRTUE-H vuelve a salir (H o V al azar)
scoreboard players set $vh dke.vrt 1
# los cooldowns propios de cada ataque se anulan: entre ataques solo manda el cooldown de 4 s del planificador
scoreboard players set $ecdn dke.ebl 0
scoreboard players set $gcdn dke.gs 0
scoreboard players set $gpm dke.gs 50
# v188: los 8 ataques activos + dives de TE
scoreboard players set $p2laser dke.compat 1
scoreboard players set $p2vrt dke.compat 1
scoreboard players set $vh dke.vrt 1
scoreboard players set $p2ebl dke.compat 1
scoreboard players set $p2gs dke.compat 1
scoreboard players set $p2gsp dke.compat 1
scoreboard players set $p2omt dke.compat 1
scoreboard players set $p2ds dke.compat 1
scoreboard players set $p2dive dke.compat 1
scoreboard players set $ga dke.sq 0
scoreboard players set $dvb dke.sq 0
# v189: TRIPLE DIVE (TE), SUPER DIVE y REAPER
scoreboard players set $p2tdv dke.compat 1
scoreboard players set $p2sdv dke.compat 1
scoreboard players set $p2rpr dke.compat 1
scoreboard players set $2s dke.sq 2
scoreboard players set $8 dke.sq 8
scoreboard players set $sd dke.sq 0
scoreboard players set $rp dke.sq 0
# v190: TORNADO HOLD
scoreboard objectives add dke.trn dummy
scoreboard players set $p2trn dke.compat 1
scoreboard players set $12 dke.sq 12
scoreboard players set $24 dke.sq 24
scoreboard players set $10 dke.sq 10
scoreboard players set $tn dke.sq 0
scoreboard players set $tz dke.sq 0
# v191: MODO TEST TEMPORAL de Prime: solo TORNADO HOLD, TRIPLE DIVE, SUPER DIVE y REAPER. Sin ataques nativos de DKE/TE ($p2test=1) ni el resto de los propios. Para restaurar todo: ver LOG_ATTACKS_191.md
scoreboard players set $p2test dke.compat 1
scoreboard players set $p2laser dke.compat 0
scoreboard players set $p2vrt dke.compat 0
scoreboard players set $vh dke.vrt 0
scoreboard players set $p2ebl dke.compat 0
scoreboard players set $p2gs dke.compat 0
scoreboard players set $p2gsp dke.compat 0
scoreboard players set $p2omt dke.compat 0
scoreboard players set $p2ds dke.compat 0
scoreboard players set $p2dive dke.compat 0
scoreboard players set $p2trn dke.compat 1
scoreboard players set $p2tdv dke.compat 1
scoreboard players set $p2sdv dke.compat 1
scoreboard players set $p2rpr dke.compat 1

# v193: TOWERTRIDENT + tornado desactivado
scoreboard objectives add dke.tt dummy
scoreboard objectives add dke.ttf dummy
scoreboard objectives add dke.ttc dummy
scoreboard players set $2t dke.tt 2
scoreboard players set $6 dke.tt 6
scoreboard players set $ta dke.tt 0
scoreboard players set $id dke.tt 0
scoreboard players set $p2tt dke.compat 1
scoreboard players set $p2trn dke.compat 0

# v194: tornado nuevo (tornado 4) activado
scoreboard players set $p2trn dke.compat 1

# v195: GHASTMINE, DODGE (pasivo), ENDER FISSION
scoreboard objectives add dke.gm dummy
scoreboard objectives add dke.gmo dummy
scoreboard objectives add dke.dg dummy
scoreboard objectives add dke.fi dummy
scoreboard players set $gta dke.gm 0
scoreboard players set $fa dke.fi 0
scoreboard players set $ffn dke.fi 0
scoreboard players set $ccq dke.sq 0
scoreboard players set $fdl dke.sq 0
scoreboard players set $ccg dke.sq 0
scoreboard players set $ccp dke.sq 0
scoreboard players set $uff dke.sq 0
scoreboard players set $fbig dke.fi 0
scoreboard players set $fb dke.fi 100
scoreboard players set $fe dke.fi 108
scoreboard players set $100 dke.fi 100
scoreboard players set $dgt dke.dg 0
scoreboard players set $dgc dke.dg 0
scoreboard players set $p2gm dke.compat 1
scoreboard players set $p2fi dke.compat 1
scoreboard players set $p2dg dke.compat 1

# v200
scoreboard objectives add dke.fx dummy
scoreboard players set $k dke.fx 0
scoreboard players set $bl dke.fx 0

# v202
scoreboard objectives add dke.ds3 dummy
scoreboard players set $rmax dke.ds 99
scoreboard players set $pf dke.ds 0

# v203
scoreboard objectives add dke.gmi dummy
scoreboard players set $gc1 dke.gm 0
scoreboard players set $gc2 dke.gm 0
scoreboard players set $gc3 dke.gm 0
scoreboard players set $gi dke.gm 0

# v204: TODOS los ataques de Ender Dragon Prime activos, sin modo test (ataques nativos de DKE/TRU.E incluidos). Con cristales: 1 ataque cada 4 s. Sin cristales: secuencia de 3 y cooldown de 6 s
scoreboard players set $p2test dke.compat 0
scoreboard players set $p2laser dke.compat 1
scoreboard players set $p2vrt dke.compat 1
scoreboard players set $p2ebl dke.compat 1
scoreboard players set $p2gs dke.compat 1
scoreboard players set $p2gsp dke.compat 1
scoreboard players set $p2omt dke.compat 1
scoreboard players set $p2ds dke.compat 1
scoreboard players set $p2dive dke.compat 1
scoreboard players set $p2trn dke.compat 1
scoreboard players set $p2tdv dke.compat 1
scoreboard players set $p2sdv dke.compat 1
scoreboard players set $p2rpr dke.compat 1
scoreboard players set $p2tt dke.compat 1
scoreboard players set $p2gm dke.compat 1
scoreboard players set $p2fi dke.compat 1
scoreboard players set $p2dg dke.compat 1
scoreboard players set $vh dke.vrt 1
scoreboard players set $dgi dke.dg 200

# v205: dialogos periodicos de Ender Dragon Prime activados
scoreboard players set $p2talk dke.compat 1
scoreboard players set $tk dke.compat -1

# v206
scoreboard objectives add dke.sfx dummy
scoreboard players set $sb dke.sfx 0

# v210: EVOLVED VORTEX
scoreboard objectives add dke.ev dummy
scoreboard objectives add dke.evid dummy
scoreboard objectives add dke.evr dummy
scoreboard objectives add dke.eva dummy
scoreboard objectives add dke.evs dummy
scoreboard objectives add dke.evw dummy
scoreboard players set $va dke.ev 0
scoreboard players set $100 dke.ev 100
scoreboard players set $36000 dke.ev 36000
scoreboard players set $evk dke.ev 100
scoreboard players set $p2ev dke.compat 1

# v211: CRYSTAL RAID, BILINEAR BOUNCING, TRI-LINEAR BOUNCING
scoreboard objectives add dke.cr dummy
scoreboard objectives add dke.crk dummy
scoreboard objectives add dke.crd dummy
scoreboard objectives add dke.crp dummy
scoreboard objectives add dke.crt dummy
scoreboard objectives add dke.crm dummy
scoreboard objectives add dke.crh dummy
scoreboard objectives add dke.crs dummy
scoreboard objectives add dke.crw dummy
scoreboard objectives add dke.crn dummy
scoreboard objectives add dke.crb dummy
scoreboard players set $5 dke.cr 5
scoreboard players set $6 dke.cr 6
scoreboard objectives add dke.pid dummy
scoreboard players set $2 dke.cr 2
scoreboard players set $cra dke.cr 0
scoreboard players set $crskip dke.cr 0
team add dke_cr
team modify dke_cr color light_purple
scoreboard players set $p2cr dke.compat 1
scoreboard players set $p2grid dke.compat 1
scoreboard players set $p2bil dke.compat 1
scoreboard players set $p2tri dke.compat 1
scoreboard players set $ucr dke.sq 0
scoreboard players set $ugd dke.sq 0
scoreboard players set $ubi dke.sq 0
scoreboard players set $utr dke.sq 0

scoreboard players set $14 dke.cr 14
scoreboard players set $evk dke.ev 175
scoreboard players set $10 dke.ev 10
scoreboard players set $evk dke.ev 70
scoreboard objectives add dke.evv dummy
scoreboard objectives add dke.evt dummy
scoreboard objectives add dke.evf dummy
scoreboard players set $pz dke.compat 0
scoreboard players set $pzt dke.compat 0

# v228: camas / anclas en el End
scoreboard objectives add dke.bed dummy
scoreboard objectives add dke.bdt dummy

# v230: armas 3D de ENDER BLADE (vida util de los item_display)
scoreboard objectives add dke.eblL dummy
# Ultimate v143: QTE de ENDER BLADE: dke.eblq bloqueos de espada por jugador, dke.ebx hachas voladoras; $qte dke.compat 1 = QTE activos (0 = no)
scoreboard objectives add dke.eblq dummy
scoreboard objectives add dke.ebx dummy
# Ultimate v148: dke.ebqi = enlace jugador-hacha del QTE, dke.ebqt = espera para reintentar la W
scoreboard objectives add dke.ebqi dummy
scoreboard objectives add dke.ebqt dummy
# Ultimate v151: dke.ebqw = ticks que le quedan al jugador para sacar el hacha (4 s desde el clic derecho)
scoreboard objectives add dke.ebqw dummy
# Ultimate v152: dke.ebsx/sy/sz = punto de salida (x1000) del hacha lanzada por el dragon
scoreboard objectives add dke.ebsx dummy
scoreboard objectives add dke.ebsy dummy
scoreboard objectives add dke.ebsz dummy
execute unless score $qte dke.compat matches 0..1 run scoreboard players set $qte dke.compat 1

# v235: raid de illagers de la fase 1 "Set of Fools"
scoreboard objectives add dke.raid dummy
scoreboard players set $rd dke.raid 0
scoreboard players set $rfx dke.raid 0
scoreboard players set $rft dke.raid 0
scoreboard objectives add dke.crv dummy
team add dke_cr_fire
team modify dke_cr_fire color yellow
team add dke_cr_ice
team modify dke_cr_ice color aqua
scoreboard players set $4 dke.cr 4
# DPB mod 1.0.5: constante 8 (onda de los corazones de LIFE STEAL, cr/ls_wave)
scoreboard players set $8 dke.cr 8
team add dke_cr_sound
team modify dke_cr_sound color white
scoreboard objectives add dke.crhit dummy
# v282: FURIOUS SHOT
scoreboard objectives add dke.fs dummy
scoreboard players set $fsa dke.fs 0
scoreboard players set $fst dke.fs 0
scoreboard players set $p2fs dke.compat 1
scoreboard players set $ufs dke.sq 0
# v283: SNIPER TOWER
scoreboard objectives add dke.stw dummy
scoreboard players set $sta dke.stw 0
scoreboard players set $stt dke.stw 0
scoreboard players set $p2stw dke.compat 1
scoreboard players set $ustw dke.sq 0
scoreboard players set $stf dke.stw 0
# Ultimate v89: METEOR BURST (id 28, dke:mb/*, interruptor $p2mb dke.compat, usado $umb dke.sq). Ejecutor: global. Forzar: /function dke:force/meteor_burst
scoreboard objectives add dke.mb dummy
scoreboard players set $mba dke.mb 0
scoreboard players set $mbt dke.mb 0
execute unless score $p2mb dke.compat matches 0..1 run scoreboard players set $p2mb dke.compat 1
scoreboard players set $umb dke.sq 0
# Ultimate v91: RAIN AMETHYST (id 29, dke:ra/*, interruptor $p2ra dke.compat, usado $ura dke.sq). Ejecutor: global. Forzar: /function dke:force/rain_amethyst
scoreboard objectives add dke.ra dummy
# Ultimate v93: id de cada centro/proyectil de RAIN AMETHYST
scoreboard objectives add dke.rai dummy
scoreboard players set $raa dke.ra 0
scoreboard players set $rat dke.ra 0
scoreboard players set $4 dke.ra 4
execute unless score $p2ra dke.compat matches 0..1 run scoreboard players set $p2ra dke.compat 1
scoreboard players set $ura dke.sq 0
scoreboard players set $10 dke.fs 10
scoreboard players set $m1 dke.fs -1
scoreboard players set $fsi dke.fs 0
scoreboard players set $fsv dke.fs 0
# v289: FURIOUS VIRTUE-H
scoreboard players set $fv dke.vrt 0
scoreboard players set $p2fvh dke.compat 1
scoreboard players set $ufvh dke.sq 0
# v294: SHOCKTRAIN
scoreboard objectives add dke.sk dummy
scoreboard players set $ska dke.sk 0
scoreboard players set $skr dke.sk 0
scoreboard players set $skc dke.sk 0
scoreboard players set $2 dke.sk 2
scoreboard players set $10 dke.sk 10
scoreboard players set $p2sk dke.compat 1
scoreboard players set $usk dke.sq 0
scoreboard players set $pext dke.sk 0
scoreboard players set $skm dke.sk 20
scoreboard players set $skf dke.sk 40

# v347: ENDER GRID / BILINEAR BOUNCING / TRILINEAR BOUNCING ahora son los de ender_attacks (se crean sus marcadores al lanzarlos). Se inicializan aqui
function dke:grid/init
# DPB mod 1.0.36: BILINEAR / TRILINEAR BOUNCING van en Java; #run ender_bil / ender_tri los pone Bouncing. Limpia restos de las versiones de funciones / ejecutor: carga / forzar: /reload
scoreboard objectives add ender_bil dummy
scoreboard objectives add ender_tri dummy
scoreboard players set #run ender_bil 0
scoreboard players set #run ender_tri 0
scoreboard objectives remove ender_bil_imm
scoreboard objectives remove ender_tri_imm
scoreboard objectives remove ender_tri_push
kill @e[type=minecraft:item_display,tag=bl_ball]
kill @e[type=minecraft:item_display,tag=tl_ball]
kill @e[type=minecraft:item_display,tag=tl_surf]
kill @e[type=minecraft:marker,tag=bl_core]
kill @e[type=minecraft:marker,tag=tl_core]
# v347: limpieza de restos de las versiones antiguas (DRAGON SMITE y bouncing de DKE) en mundos que ya las tenian
kill @e[type=minecraft:marker,tag=dke.ts.g]
kill @e[type=minecraft:marker,tag=dke.ts.top]
kill @e[type=minecraft:marker,tag=dke.ts.s]
kill @e[type=minecraft:marker,tag=dke.ts.gh]
kill @e[type=minecraft:marker,tag=dke.ts.air]
kill @e[type=minecraft:marker,tag=dke.ts.hi]
kill @e[type=minecraft:marker,tag=dke.bl.sw]
kill @e[type=minecraft:block_display,tag=dke.bl.e]
kill @e[type=minecraft:item_display,tag=dke.bl.e]
kill @e[type=minecraft:block_display,tag=dke.bl.n]
kill @e[type=minecraft:item_display,tag=dke.bl.n]
tag @e[type=minecraft:ender_dragon] remove dke.ts.mark
scoreboard objectives remove dke.ts
scoreboard objectives remove dke.bl
scoreboard objectives remove dke.bvx
scoreboard objectives remove dke.bvy
scoreboard objectives remove dke.bvz
scoreboard objectives remove dke.bpx
scoreboard objectives remove dke.bpy
scoreboard objectives remove dke.bpz
scoreboard objectives remove dke.btm
scoreboard objectives remove dke.bpl
scoreboard objectives remove dke.bx
scoreboard objectives remove dke.blw
# v353: vida de las minas (ticks); se retiran a los 1200 (1 min)
scoreboard objectives add dke.mlife dummy
# v353: movilidad vertical (dashes) del dragon de Prime
scoreboard objectives add dke.mv dummy
scoreboard players set $mvs dke.mv 0
scoreboard players set $mvcd dke.mv 300
scoreboard players set $lastpk dke.sq 0
scoreboard players set $stall dke.sq 0
scoreboard players set $ntot dke.sq 24
scoreboard players set $pu dke.sq 0
# v358: temporizador de la muerte del dragon tras el Final Roar
scoreboard objectives add dke.fdt dummy
# v361: FURIOUS VIRTUE-V
scoreboard players set $p2fvv dke.compat 1
scoreboard players set $ufvv dke.sq 0
scoreboard players set $fvv dke.vrt 0
# v361: UGLY IMPACT
scoreboard objectives add dke.ui dummy
scoreboard players set $act dke.ui 0
scoreboard players set #360 dke.ui 360
scoreboard players set #4 dke.ui 4
scoreboard players set $p2ui dke.compat 1
scoreboard players set $uui dke.sq 0
# Ultimate v129: FURIOUS BLAST: objetivos, interruptor y limpieza del suelo que quedara de antes. Forzar: /function dke:force/furious_blast
scoreboard objectives add dke.fbl dummy
scoreboard objectives add dke.fblc dummy
scoreboard players set $p2fbl dke.compat 1
scoreboard players set $ufbl dke.sq 0
scoreboard players set $fur dke.lzr 0
execute as @e[type=minecraft:marker,tag=dke.fbl.b] at @s run function dke:fbl/rv
kill @e[type=minecraft:marker,tag=dke.fbl.z]
kill @e[type=minecraft:item_display,tag=dke.fbl.m]
# Ultimate v132: SOUL DRILL: objetivo, constantes, interruptor y limpieza. Forzar: /function dke:force/soul_drill
scoreboard objectives add dke.sd dummy
scoreboard players set $3 dke.sd 3
scoreboard players set $4 dke.sd 4
scoreboard players set $8 dke.sd 8
# Ultimate v133: SOUL DRILL x2 inclinado: ids de bloque, constantes y rayos propios. Forzar: /function dke:force/soul_drill
scoreboard objectives add dke.sdi dummy
scoreboard players set $48 dke.sd 48
scoreboard players set $60 dke.sd 60
# Ultimate v135: constantes de SOUL DRILL visual. Forzar: /function dke:force/soul_drill
scoreboard players set $6 dke.sd 6
scoreboard players set $10 dke.sd 10
scoreboard players set $12 dke.sd 12
scoreboard players set $18 dke.sd 18
scoreboard players set $40 dke.sd 40
# Ultimate v193: constante del bucle del terremoto de SOUL DRILL (sd/drill)
scoreboard players set $160 dke.sd 160
scoreboard players set $pul dke.sd 0
execute as @e[type=minecraft:marker,tag=dke.sd.gw] at @s run function dke:sd/gw_end with entity @s data
scoreboard players set $p2sd dke.compat 1
scoreboard players set $usd dke.sq 0
scoreboard players set $usdr dke.sq 0
# Ultimate v200: FURIOUS DRILL (id 32): interruptor, usado, constantes del salto y limpieza del volcan / forzar: /function dke:force/furious_drill
scoreboard players set $p2fdr dke.compat 1
scoreboard players set $ufdr dke.sq 0
scoreboard players set $fur dke.sd 0
scoreboard players set $5 dke.sd 5
scoreboard players set $24 dke.sd 24
scoreboard players set $576 dke.sd 576
scoreboard players set $3200 dke.sd 3200
execute as @e[type=minecraft:marker,tag=dke.fdr.vb] at @s run function dke:fdr/vb_rv
kill @e[type=minecraft:marker,tag=dke.fdr.v]
kill @e[type=minecraft:item_display,tag=dke.fdr.mc]
kill @e[type=minecraft:marker,tag=dke.sd.j]
# Ultimate v202: OBSIDIAN DISK (id 33): marcador, interruptor, usado, constantes y limpieza del disco / forzar: /function dke:force/obsidian_disk
scoreboard objectives add dke.osl dummy
scoreboard players set $p2osl dke.compat 1
scoreboard players set $uosl dke.sq 0
scoreboard players set $2 dke.osl 2
scoreboard players set $4 dke.osl 4
scoreboard players set $5 dke.osl 5
scoreboard players set $6 dke.osl 6
function dke:osl/clean
scoreboard players set $act dke.sd 0
function dke:sd/clean
execute as @e[type=minecraft:marker,tag=dke.sd.fi] at @s if block ~ ~ ~ minecraft:fire run setblock ~ ~ ~ minecraft:air
kill @e[type=minecraft:marker,tag=dke.sd.fi]
tag @e[type=minecraft:ender_dragon,tag=dke.sd.mark] remove dke.sd.mark
# Ultimate v1 (fix)
scoreboard players set $p2grid dke.compat 1
scoreboard players set $p2bl dke.compat 1
scoreboard players set $p2tl dke.compat 1
# v362
scoreboard players set $sqn dke.sq 0
# v368: Crystal Raid BLAST / SONIC
scoreboard objectives add dke.cpa dummy
scoreboard objectives add dke.cpv dummy
scoreboard objectives add dke.cpd dummy
scoreboard objectives add dke.cpu dummy
scoreboard objectives add dke.cpk dummy
scoreboard objectives add dke.cpt dummy
scoreboard objectives add dke.cbc dummy
scoreboard objectives add dke.cbt dummy
scoreboard objectives add dke.csn dummy
scoreboard objectives add dke.cst dummy
scoreboard objectives add dke.csl dummy
scoreboard objectives add dke.cdc deathCount
scoreboard players set $c95 dke.cr 95
scoreboard players set $c100 dke.cr 100
team add dke_cr_blast
team modify dke_cr_blast color gold
team add dke_cr_sonic
team modify dke_cr_sonic color green
# Ultimate v24
scoreboard objectives add dke.cgr dummy
scoreboard objectives add dke.cgt dummy
scoreboard objectives add dke.spv dummy
scoreboard objectives add dke.lph dummy
scoreboard players set #8 dke.compat 8
scoreboard players set #20 dke.compat 20
scoreboard players set #207 dke.compat 207
scoreboard players set $p2chg dke.compat 1
scoreboard objectives add dke.spa dummy
scoreboard players set #12 dke.compat 12
scoreboard players set #227 dke.compat 227
scoreboard players set #257 dke.compat 257
scoreboard players set #27 dke.compat 27
scoreboard players set #3 dke.compat 3
scoreboard players set #24 dke.compat 24
scoreboard players set #100 dke.compat 100
scoreboard players set $c20 dke.cr 20
# v43: Crystal Raid BREEZE GUARDIAN (crv 5) y BLAZE FANG (crv 6)
scoreboard objectives add dke.cgc dummy
scoreboard objectives add dke.cfs dummy
scoreboard objectives add dke.cfr dummy
scoreboard players set $c10 dke.cr 10
scoreboard players set $c200 dke.cr 200
team add dke_cr_bguard
team modify dke_cr_bguard color white
team add dke_cr_bfang
team modify dke_cr_bfang color dark_gray
scoreboard objectives add dke.bq dummy
scoreboard players set $bqon dke.bq 0
scoreboard objectives add dke.lsn dummy
scoreboard objectives add dke.lsh dummy
scoreboard objectives add dke.lst dummy
scoreboard players set $c20 dke.cr 20
team add dke_cr_life
team modify dke_cr_life color red
team add dke_cr_necro
team modify dke_cr_necro color dark_purple
scoreboard objectives add dke.spc dummy
scoreboard players set $c2 dke.cr 2
scoreboard players set $c8 dke.cr 8
team add dke_cr_spark
team modify dke_cr_spark color black
team add dke_cr_mine
team modify dke_cr_mine color light_purple
scoreboard players set $c6 dke.cr 6
scoreboard objectives add dke.crph dummy
function dke:cr/pick_reset
# Ultimate v87: bolsas de ataques de Chaos Prison (dragon y torres) sin repeticiones hasta agotar la lista (f1/pick, f1/tpick). Pillagers de t20 sin IA: cadencia de la ballesta en ticks ($pfr, min 4)
execute unless score $pfr dke.f1 matches 4.. run scoreboard players set $pfr dke.f1 20
# Ultimate v89: objetivos de los comandos de prueba dke:force/cp/* y del golpe f1/cph (los ataques a20-a24 y t31-t34 se quitaron; el modificador f1seal se sigue limpiando por si quedo de v88). Ejecutor: global. Forzar: /reload
scoreboard objectives add dke.f1cd dummy
# Ultimate v97: constantes del giro del laser de t31. Ejecutor: global. Forzar: /reload
scoreboard players set $3600 dke.f1 3600
scoreboard players set $-10 dke.f1 -10
scoreboard objectives add dke.f1id dummy
scoreboard players set $cqa dke.f1 0
scoreboard players set $cqt dke.f1 0
execute as @a run attribute @s minecraft:generic.movement_speed modifier remove dke:f1seal
execute as @a run attribute @s minecraft:generic.jump_strength modifier remove dke:f1seal
# Ultimate v117: modo test apagado por defecto. Activar: /function dke:test/on (o test/toggle), quitar: /function dke:test/off
execute unless score $test dke.compat matches 0.. run scoreboard players set $test dke.compat 0
# Ultimate v172: warden (glow cian oscuro) y wither (glow negro) de las oleadas 5 y 7 / ejecutor: servidor / forzar: /reload
team add dke_rbw
team modify dke_rbw color dark_aqua
team add dke_rbt
team modify dke_rbt color black
# Ultimate v173: sin dke.dmt/dke.sbh (sonic boom al 50 % en el mod BEI DPB, solo el warden con tag dke.rbw)
scoreboard objectives remove dke.dmt
scoreboard objectives remove dke.sbh
scoreboard players set #m1 dke.isl -1
scoreboard players set #20 dke.raid 20
scoreboard players set #2 dke.compat 2

# Ultimate v175: reloj de disparos extra de ghasts/blazes y del enfado del warden de la raid / ejecutor: servidor / forzar: /reload
scoreboard objectives add dke.rfs dummy

# Ultimate v180: invocacion nueva: perlas + animacion (dke:si/*; sustituye a dke:sm/*) / ejecutor: servidor / forzar: /reload
scoreboard objectives add dke.si dummy
scoreboard players set #2 dke.si 2
scoreboard players set #4 dke.si 4
scoreboard players set #40 dke.si 40
scoreboard players add $si dke.si 0
scoreboard players add $go dke.si 0
# Ultimate v206: posicion y velocidad (centesimas) de las cargas del volcan de FURIOUS DRILL (fdr/mc_tick) / forzar: /function dke:force/furious_drill
scoreboard objectives add dke.fmx dummy
scoreboard objectives add dke.fmy dummy
scoreboard objectives add dke.fmz dummy
scoreboard objectives add dke.fmvx dummy
scoreboard objectives add dke.fmvy dummy
scoreboard objectives add dke.fmvz dummy
# Ultimate v207: FURIOUS DISK (id 34, interruptor $p2fdk dke.compat, usado $ufdk dke.sq) / forzar: /function dke:force/furious_disk
scoreboard objectives add dke.fdk dummy
scoreboard players set $p2fdk dke.compat 1
scoreboard players set $ufdk dke.sq 0
# Ultimate v211: EYE DASH (id 35, interruptor $p2edh dke.compat, usado $uedh dke.sq) / forzar: /function dke:force/eye_dash
scoreboard objectives add dke.edh dummy
scoreboard objectives add dke.edht dummy
scoreboard objectives add dke.edhl dummy
scoreboard objectives add dke.edhi dummy
scoreboard objectives add dke.edhk dummy
scoreboard objectives add dke.edho dummy
# Ultimate v216: FURIOUS EYE DASH (id 36, interruptor $p2fedh dke.compat, usado $ufedh dke.sq, espera del magma dke.edhc) / forzar: /function dke:force/furious_eye_dash
scoreboard objectives add dke.edhc dummy
# DPB mod 1.0.20: apagado: EYE DASH y FURIOUS EYE DASH son ahora del cofre de ender de la raid (rc/eye) / forzar: /function dke:force/eye_dash
scoreboard players set $p2fedh dke.compat 0
scoreboard players set $ufedh dke.sq 0
# DPB mod 1.0.20: apagado: EYE DASH y FURIOUS EYE DASH son ahora del cofre de ender de la raid (rc/eye) / forzar: /function dke:force/eye_dash
scoreboard players set $p2edh dke.compat 0
scoreboard players set $uedh dke.sq 0
# DPB mod 1.0: ENDERBITE (id 37, interruptor $p2ebt dke.compat, usado $uebt dke.sq; lo hace el mod, el dragon lleva tag dke.ebt mientras dura) / ejecutor: global / forzar: /function dke:force/enderbite
scoreboard players set $p2ebt dke.compat 1
scoreboard players set $uebt dke.sq 0
# DPB mod 1.0.16: MEGADIVE (id 38, interruptor $p2mgd dke.compat, usado $umgd dke.sq; lo hace el mod, el dragon lleva tag dke.mgd mientras dura) / ejecutor: global / forzar: /function dke:force/megadive
scoreboard players set $p2mgd dke.compat 1
scoreboard players set $umgd dke.sq 0
function dke:edh/k
function dke:edh/tbl
scoreboard players set $2 dke.fdk 2
scoreboard players set $3 dke.fdk 3
scoreboard players set $4 dke.fdk 4
scoreboard players set $6 dke.fdk 6
function dke:fdk/clean
