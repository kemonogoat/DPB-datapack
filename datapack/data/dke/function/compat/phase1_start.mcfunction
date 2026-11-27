# v57: empieza de verdad la fase 1 (suena la 2a pista, "fase1"). Ejecutor: dragon de fase 1. Una vez por pelea ($p1t).
scoreboard players set $p1t dke.compat 1
function dke:compat/phase_intro
# todos los cristales vuelven a estar (los destruidos durante la intro no dan ventaja)
function dke:compat/seq_regen
