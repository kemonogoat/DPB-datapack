# Una vez por dragon real (cuando DKE y TRU.E ya lo inicializaron): arranca la coreografia en Fase 1.
tag @s add dke.phase_init
scoreboard players set @s dke.phase 1
scoreboard players set @s dke.shield 1
scoreboard players set @s dke.seq 0
scoreboard players set @s dke.hp 1024
scoreboard players set @s dke.intro 210
# v84: sin intro del dragon (ya no se oculta con dke.hold: la pelea empieza directamente)
tag @s remove dke.freed
tag @s remove dke.ret
scoreboard players set @s dke.seqshow 0
scoreboard players set @s dke.phase_t 0
scoreboard players set #seen dke.compat 0
scoreboard players set #cz dke.compat 0
function dke:compat/phase_apply
# invulnerable de verdad (NBT Invulnerable; phase_pin lo reafirma cada tick despues de TRU.E) hasta que se rompan todos los cristales
data modify entity @s Invulnerable set value 1b
# v57: el titulo "Chaos Prison" y la regeneracion de cristales se hacen al sonar la 2a pista (phase1_start)
scoreboard players set $p1t dke.compat 0
# v176: subfase inicial de 4 cristales (dke:p1s/begin)
# v46: bloques temporales (20 s) activos desde el inicio de la pelea hasta la muerte del dragon
scoreboard players set $bqon dke.bq 1
function dke:p1s/begin
