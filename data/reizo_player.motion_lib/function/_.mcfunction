
# デバッグ用
execute \
if score @s[type=player] reizo_PlayerMotion_lib.ColSlime_Power matches 0.. run \
tellraw @s[type=player] [{"selector": "@s","color": "yellow","color":"white","bold": true},{"text": "の","bold": false},{"text": "スライム","color": "green","bold": true},{"text": "の召喚数","color": "white","bold": false},{"score": {"objective": "reizo_PlayerMotion_lib.ColSlime_Power","name": "@s"},"color": "white","bold": false}]

#> まずはスコアを確認
    # 動かせない。
        # パワーがマイナスの値
        execute \
        if score @s reizo_PlayerMotion_lib.ColSlime_Power matches -1 run \
        function reizo_player.motion_lib:sys/error/-set
        # パワーが設定されてない。
        execute \
        unless score @s reizo_PlayerMotion_lib.ColSlime_Power matches -2147483648..2147483647 run \
        function reizo_player.motion_lib:sys/error/no_set
        # 使用者がプレイヤーじゃない
        execute \
        at @s[type=!player] run \
        function reizo_player.motion_lib:sys/error/executor_no_player
    # 動かせる。
    execute \
    if score @s[type=player] reizo_PlayerMotion_lib.ColSlime_Power matches 0.. run \
    function reizo_player.motion_lib:sys/success