# 건너뛸 수 있는 때가 지났다: 흐려진다(누르던 중이면 그때의 원과 함께)
scoreboard players set #spS sk 6
scoreboard players set #spT sk 0
scoreboard players set #spB sk 160
scoreboard players operation #spB sk += #spC sk
function rlk:view/skip/paint
