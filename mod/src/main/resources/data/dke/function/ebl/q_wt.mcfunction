# DPB mod 1.0.69: parte de ENDER BLADE (Prime)
# DPB mod 1.0.31: QTE propio del mod (/dpbqte) en vez de qte_engine; reintento: W 12 veces en 60 ticks, quieto (freeze). Ejecutor: el de siempre. Forzar: /function dke:force/ender_blade
# Ultimate v148: espera del reintento de la W; al llegar a 0 vuelve a lanzar dke_ebl_w. Ejecutor: jugador con dke.ebqt. Forzar: /function dke:force/ender_blade, dejar que el hacha se clave y acercarse
scoreboard players remove @s dke.ebqt 1
execute if score @s dke.ebqt matches 0 if entity @s[tag=dke.ebq.p] run dpbqte play @s mash w 60 12 dke:ebl/q_w_ok dke:ebl/q_w_retry freeze
