
# ColSlimeの動作
execute \
at @s[tag=reizo_PlayerMotion_lib.ColSlime,type=slime] run \
function reizo_player.motion_lib:entity/col_slime/main

# プレイヤー以外のやつにスコアがあったら...リセットだよ。
execute \
if entity @s[scores={reizo_PlayerMotion_lib.ColSlime_Power=-2147483648..2147483647},type=!player] \
at @s[scores={reizo_PlayerMotion_lib.ColSlime_Power=-2147483648..2147483647},type=!player] run \
scoreboard players reset @s