# Ultimate v148: + _w pulsar W 12 veces en 3 s para sacar el hacha (si se acaba el tiempo se reintenta: ebl/q_w_retry). _a ya no se usa. Ejecutor: cualquiera. Forzar: /function dke:qte/ebl_setup {id:"dke_ebl"}
# Ultimate v144: tipo observation (una sola tecla); reaction_choice exige 2 teclas y no se creaba. Ejecutor: cualquiera. Forzar: /function dke:qte/ebl_setup {id:"dke_ebl"}
# Ultimate v143: crea los 3 QTE de ENDER BLADE (clic izquierdo 0,5 s, el jugador se puede mover): _s bloquear espada, _a bloquear hacha, _t lanzar hacha. Macro (sin el mod solo falla esta funcion). Ejecutor: cualquiera (lo llama ebl/start). Forzar: /function dke:qte/ebl_setup {id:"dke_ebl"}
$qte remove $(id)_s
$qte remove $(id)_a
$qte remove $(id)_t
$qte remove $(id)_w
$qte create $(id)_s observation "mouse.left" 0.5 "execute at @s run function dke:ebl/q_s_ok" "execute at @s run function dke:ebl/q_fail" false false
$qte create $(id)_a observation "mouse.left" 0.5 "execute at @s run function dke:ebl/q_a_ok" "execute at @s run function dke:ebl/q_fail" false false
$qte create $(id)_t observation "mouse.left" 0.5 "execute at @s run function dke:ebl/q_t_ok" "execute at @s run function dke:ebl/q_fail" false false
$qte create $(id)_w mash "w" 3 "execute at @s run function dke:ebl/q_w_ok" "execute at @s run function dke:ebl/q_w_retry" true false
