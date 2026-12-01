# Ultimate v171: descanso entre oleadas: OJO DE ENDER golpeable en el centro (eyeh/make, antes shulker, tag dke.rfb); al golpearlo o dispararle empieza la siguiente oleada (fb_tick: vida y interaccion; advancement dke:raid_fb_hit) / ejecutor: servidor (raid/cleared) / forzar: function dke:raid/fb_spawn
function dke:raid/fb_kill
execute in minecraft:the_end positioned 0 0 0 if loaded 0 64 0 positioned over motion_blocking_no_leaves run function dke:eyeh/make {tg:"dke.rfb",txt:"Golpea o dispara al ojo: siguiente oleada"}
