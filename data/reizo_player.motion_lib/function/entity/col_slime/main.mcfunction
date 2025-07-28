
# スコアを上げる
scoreboard players add @s reizo_PlayerMotion_lib.ColSlime_Time 1

# 用済みだ。地下に埋めてやんよ。
execute \
if entity @s[scores={reizo_PlayerMotion_lib.ColSlime_Time=2..}] at @s run \
tp @s ~ ~-1000 ~

# 俺はここで死ぬんだよ！
kill @s[scores={reizo_PlayerMotion_lib.ColSlime_Time=2..}]

particle wax_off ~ ~1 ~