
#> 計算しよう
    # Powerの値を計算用スコアに移動
    scoreboard players operation $Power reizo_PlayerMotion_lib.Temp = @s reizo_PlayerMotion_lib.ColSlime_Power
    # 計算用にスコアをset
    scoreboard players set $DefaultPower reizo_PlayerMotion_lib.Temp 15
    # ここでようやく計算
    scoreboard players operation $Power reizo_PlayerMotion_lib.Temp *= $DefaultPower reizo_PlayerMotion_lib.Temp
    # 飛ばす用に0.001倍やで～
    execute \
    store result storage reizo_player.motion_lib:_ Power byte 0.01 run \
    scoreboard players get $Power reizo_PlayerMotion_lib.Temp

# ここでEffectを与える。
function reizo_player.motion_lib:sys/riseing/effect_give with storage reizo_player.motion_lib:_