
# まずはゲームルールをいじってみる。
gamerule maxEntityCramming 0

#> スライム召喚
    # スコアを減らす
    scoreboard players remove @s reizo_PlayerMotion_lib.ColSlime_Power 1
    # スライムを召喚
    summon slime ^ ^-0.2 ^-0.2 {NoAI:1b,Silent:1b,Invulnerable:1b,DeathTime:19,DeathLootTable:"reizo_player.motion_lib:emptyy",Tags:["reizo_PlayerMotion_lib.ColSlime"],active_effects:[{id:invisibility,amplifier:0b,duration:999,show_particles:0b}],Size:0}
    # スコアが0以上か確認、0以上なら再起
    execute \
    if score @s reizo_PlayerMotion_lib.ColSlime_Power matches 0.. run \
    function reizo_player.motion_lib:sys/summon_col

# ちょっとしたら戻す。
schedule function reizo_player.motion_lib:sys/reset 2t