# 적어 둔 점수를 되돌린다 (@s = 플레이어; settings/room/sk/off). 없던 점수는 다시 없앤다 (생성: tools/build_skill_room.py 가 보여 주기의 함수 2109개를 읽어 찾는다)
execute if score #@.atkBuf rlkKeep matches -2147483648.. run scoreboard players operation @s atkBuf = #@.atkBuf rlkKeep
execute unless score #@.atkBuf rlkKeep matches -2147483648.. run scoreboard players reset @s atkBuf
execute if score #@.atkCD rlkKeep matches -2147483648.. run scoreboard players operation @s atkCD = #@.atkCD rlkKeep
execute unless score #@.atkCD rlkKeep matches -2147483648.. run scoreboard players reset @s atkCD
execute if score #@.atkHit rlkKeep matches -2147483648.. run scoreboard players operation @s atkHit = #@.atkHit rlkKeep
execute unless score #@.atkHit rlkKeep matches -2147483648.. run scoreboard players reset @s atkHit
execute if score #@.cboIdle rlkKeep matches -2147483648.. run scoreboard players operation @s cboIdle = #@.cboIdle rlkKeep
execute unless score #@.cboIdle rlkKeep matches -2147483648.. run scoreboard players reset @s cboIdle
execute if score #@.comboStep rlkKeep matches -2147483648.. run scoreboard players operation @s comboStep = #@.comboStep rlkKeep
execute unless score #@.comboStep rlkKeep matches -2147483648.. run scoreboard players reset @s comboStep
execute if score #@.curHealth rlkKeep matches -2147483648.. run scoreboard players operation @s curHealth = #@.curHealth rlkKeep
execute unless score #@.curHealth rlkKeep matches -2147483648.. run scoreboard players reset @s curHealth
execute if score #@.dashCool rlkKeep matches -2147483648.. run scoreboard players operation @s dashCool = #@.dashCool rlkKeep
execute unless score #@.dashCool rlkKeep matches -2147483648.. run scoreboard players reset @s dashCool
execute if score #@.dashDX rlkKeep matches -2147483648.. run scoreboard players operation @s dashDX = #@.dashDX rlkKeep
execute unless score #@.dashDX rlkKeep matches -2147483648.. run scoreboard players reset @s dashDX
execute if score #@.dashDZ rlkKeep matches -2147483648.. run scoreboard players operation @s dashDZ = #@.dashDZ rlkKeep
execute unless score #@.dashDZ rlkKeep matches -2147483648.. run scoreboard players reset @s dashDZ
execute if score #@.dashMoveT rlkKeep matches -2147483648.. run scoreboard players operation @s dashMoveT = #@.dashMoveT rlkKeep
execute unless score #@.dashMoveT rlkKeep matches -2147483648.. run scoreboard players reset @s dashMoveT
execute if score #@.dashUX rlkKeep matches -2147483648.. run scoreboard players operation @s dashUX = #@.dashUX rlkKeep
execute unless score #@.dashUX rlkKeep matches -2147483648.. run scoreboard players reset @s dashUX
execute if score #@.dashUZ rlkKeep matches -2147483648.. run scoreboard players operation @s dashUZ = #@.dashUZ rlkKeep
execute unless score #@.dashUZ rlkKeep matches -2147483648.. run scoreboard players reset @s dashUZ
execute if score #@.dashUpN rlkKeep matches -2147483648.. run scoreboard players operation @s dashUpN = #@.dashUpN rlkKeep
execute unless score #@.dashUpN rlkKeep matches -2147483648.. run scoreboard players reset @s dashUpN
execute if score #@.dgAt rlkKeep matches -2147483648.. run scoreboard players operation @s dgAt = #@.dgAt rlkKeep
execute unless score #@.dgAt rlkKeep matches -2147483648.. run scoreboard players reset @s dgAt
execute if score #@.dgBuf rlkKeep matches -2147483648.. run scoreboard players operation @s dgBuf = #@.dgBuf rlkKeep
execute unless score #@.dgBuf rlkKeep matches -2147483648.. run scoreboard players reset @s dgBuf
execute if score #@.parAt rlkKeep matches -2147483648.. run scoreboard players operation @s parAt = #@.parAt rlkKeep
execute unless score #@.parAt rlkKeep matches -2147483648.. run scoreboard players reset @s parAt
execute if score #@.pmShT rlkKeep matches -2147483648.. run scoreboard players operation @s pmShT = #@.pmShT rlkKeep
execute unless score #@.pmShT rlkKeep matches -2147483648.. run scoreboard players reset @s pmShT
execute if score #@.pmSheath rlkKeep matches -2147483648.. run scoreboard players operation @s pmSheath = #@.pmSheath rlkKeep
execute unless score #@.pmSheath rlkKeep matches -2147483648.. run scoreboard players reset @s pmSheath
execute if score #@.stepT rlkKeep matches -2147483648.. run scoreboard players operation @s stepT = #@.stepT rlkKeep
execute unless score #@.stepT rlkKeep matches -2147483648.. run scoreboard players reset @s stepT
execute if score #@.vAimT rlkKeep matches -2147483648.. run scoreboard players operation @s vAimT = #@.vAimT rlkKeep
execute unless score #@.vAimT rlkKeep matches -2147483648.. run scoreboard players reset @s vAimT
execute if score #btAct.cb rlkKeep matches -2147483648.. run scoreboard players operation #btAct cb = #btAct.cb rlkKeep
execute unless score #btAct.cb rlkKeep matches -2147483648.. run scoreboard players reset #btAct cb
execute if score #dgEnd.cb rlkKeep matches -2147483648.. run scoreboard players operation #dgEnd cb = #dgEnd.cb rlkKeep
execute unless score #dgEnd.cb rlkKeep matches -2147483648.. run scoreboard players reset #dgEnd cb
execute if score #bl.sk rlkKeep matches -2147483648.. run scoreboard players operation #bl sk = #bl.sk rlkKeep
execute unless score #bl.sk rlkKeep matches -2147483648.. run scoreboard players reset #bl sk
execute if score #clip.sk rlkKeep matches -2147483648.. run scoreboard players operation #clip sk = #clip.sk rlkKeep
execute unless score #clip.sk rlkKeep matches -2147483648.. run scoreboard players reset #clip sk
execute if score #co.sk rlkKeep matches -2147483648.. run scoreboard players operation #co sk = #co.sk rlkKeep
execute unless score #co.sk rlkKeep matches -2147483648.. run scoreboard players reset #co sk
execute if score #cs.sk rlkKeep matches -2147483648.. run scoreboard players operation #cs sk = #cs.sk rlkKeep
execute unless score #cs.sk rlkKeep matches -2147483648.. run scoreboard players reset #cs sk
execute if score #dn.sk rlkKeep matches -2147483648.. run scoreboard players operation #dn sk = #dn.sk rlkKeep
execute unless score #dn.sk rlkKeep matches -2147483648.. run scoreboard players reset #dn sk
execute if score #fall.sk rlkKeep matches -2147483648.. run scoreboard players operation #fall sk = #fall.sk rlkKeep
execute unless score #fall.sk rlkKeep matches -2147483648.. run scoreboard players reset #fall sk
execute if score #far.sk rlkKeep matches -2147483648.. run scoreboard players operation #far sk = #far.sk rlkKeep
execute unless score #far.sk rlkKeep matches -2147483648.. run scoreboard players reset #far sk
execute if score #flB.sk rlkKeep matches -2147483648.. run scoreboard players operation #flB sk = #flB.sk rlkKeep
execute unless score #flB.sk rlkKeep matches -2147483648.. run scoreboard players reset #flB sk
execute if score #flN.sk rlkKeep matches -2147483648.. run scoreboard players operation #flN sk = #flN.sk rlkKeep
execute unless score #flN.sk rlkKeep matches -2147483648.. run scoreboard players reset #flN sk
execute if score #flT.sk rlkKeep matches -2147483648.. run scoreboard players operation #flT sk = #flT.sk rlkKeep
execute unless score #flT.sk rlkKeep matches -2147483648.. run scoreboard players reset #flT sk
execute if score #fq.sk rlkKeep matches -2147483648.. run scoreboard players operation #fq sk = #fq.sk rlkKeep
execute unless score #fq.sk rlkKeep matches -2147483648.. run scoreboard players reset #fq sk
execute if score #gr.sk rlkKeep matches -2147483648.. run scoreboard players operation #gr sk = #gr.sk rlkKeep
execute unless score #gr.sk rlkKeep matches -2147483648.. run scoreboard players reset #gr sk
execute if score #grM.sk rlkKeep matches -2147483648.. run scoreboard players operation #grM sk = #grM.sk rlkKeep
execute unless score #grM.sk rlkKeep matches -2147483648.. run scoreboard players reset #grM sk
execute if score #hd.sk rlkKeep matches -2147483648.. run scoreboard players operation #hd sk = #hd.sk rlkKeep
execute unless score #hd.sk rlkKeep matches -2147483648.. run scoreboard players reset #hd sk
execute if score #hitStr.sk rlkKeep matches -2147483648.. run scoreboard players operation #hitStr sk = #hitStr.sk rlkKeep
execute unless score #hitStr.sk rlkKeep matches -2147483648.. run scoreboard players reset #hitStr sk
execute if score #hlR.sk rlkKeep matches -2147483648.. run scoreboard players operation #hlR sk = #hlR.sk rlkKeep
execute unless score #hlR.sk rlkKeep matches -2147483648.. run scoreboard players reset #hlR sk
execute if score #hx.sk rlkKeep matches -2147483648.. run scoreboard players operation #hx sk = #hx.sk rlkKeep
execute unless score #hx.sk rlkKeep matches -2147483648.. run scoreboard players reset #hx sk
execute if score #hz.sk rlkKeep matches -2147483648.. run scoreboard players operation #hz sk = #hz.sk rlkKeep
execute unless score #hz.sk rlkKeep matches -2147483648.. run scoreboard players reset #hz sk
execute if score #id.sk rlkKeep matches -2147483648.. run scoreboard players operation #id sk = #id.sk rlkKeep
execute unless score #id.sk rlkKeep matches -2147483648.. run scoreboard players reset #id sk
execute if score #idS.sk rlkKeep matches -2147483648.. run scoreboard players operation #idS sk = #idS.sk rlkKeep
execute unless score #idS.sk rlkKeep matches -2147483648.. run scoreboard players reset #idS sk
execute if score #inv.sk rlkKeep matches -2147483648.. run scoreboard players operation #inv sk = #inv.sk rlkKeep
execute unless score #inv.sk rlkKeep matches -2147483648.. run scoreboard players reset #inv sk
execute if score #kb.sk rlkKeep matches -2147483648.. run scoreboard players operation #kb sk = #kb.sk rlkKeep
execute unless score #kb.sk rlkKeep matches -2147483648.. run scoreboard players reset #kb sk
execute if score #kd.sk rlkKeep matches -2147483648.. run scoreboard players operation #kd sk = #kd.sk rlkKeep
execute unless score #kd.sk rlkKeep matches -2147483648.. run scoreboard players reset #kd sk
execute if score #kdB.sk rlkKeep matches -2147483648.. run scoreboard players operation #kdB sk = #kdB.sk rlkKeep
execute unless score #kdB.sk rlkKeep matches -2147483648.. run scoreboard players reset #kdB sk
execute if score #kdJ.sk rlkKeep matches -2147483648.. run scoreboard players operation #kdJ sk = #kdJ.sk rlkKeep
execute unless score #kdJ.sk rlkKeep matches -2147483648.. run scoreboard players reset #kdJ sk
execute if score #kdT.sk rlkKeep matches -2147483648.. run scoreboard players operation #kdT sk = #kdT.sk rlkKeep
execute unless score #kdT.sk rlkKeep matches -2147483648.. run scoreboard players reset #kdT sk
execute if score #mk.sk rlkKeep matches -2147483648.. run scoreboard players operation #mk sk = #mk.sk rlkKeep
execute unless score #mk.sk rlkKeep matches -2147483648.. run scoreboard players reset #mk sk
execute if score #n.sk rlkKeep matches -2147483648.. run scoreboard players operation #n sk = #n.sk rlkKeep
execute unless score #n.sk rlkKeep matches -2147483648.. run scoreboard players reset #n sk
execute if score #n0.sk rlkKeep matches -2147483648.. run scoreboard players operation #n0 sk = #n0.sk rlkKeep
execute unless score #n0.sk rlkKeep matches -2147483648.. run scoreboard players reset #n0 sk
execute if score #od.sk rlkKeep matches -2147483648.. run scoreboard players operation #od sk = #od.sk rlkKeep
execute unless score #od.sk rlkKeep matches -2147483648.. run scoreboard players reset #od sk
execute if score #odA.sk rlkKeep matches -2147483648.. run scoreboard players operation #odA sk = #odA.sk rlkKeep
execute unless score #odA.sk rlkKeep matches -2147483648.. run scoreboard players reset #odA sk
execute if score #out.sk rlkKeep matches -2147483648.. run scoreboard players operation #out sk = #out.sk rlkKeep
execute unless score #out.sk rlkKeep matches -2147483648.. run scoreboard players reset #out sk
execute if score #rcG.sk rlkKeep matches -2147483648.. run scoreboard players operation #rcG sk = #rcG.sk rlkKeep
execute unless score #rcG.sk rlkKeep matches -2147483648.. run scoreboard players reset #rcG sk
execute if score #rdy.sk rlkKeep matches -2147483648.. run scoreboard players operation #rdy sk = #rdy.sk rlkKeep
execute unless score #rdy.sk rlkKeep matches -2147483648.. run scoreboard players reset #rdy sk
execute if score #rq.sk rlkKeep matches -2147483648.. run scoreboard players operation #rq sk = #rq.sk rlkKeep
execute unless score #rq.sk rlkKeep matches -2147483648.. run scoreboard players reset #rq sk
execute if score #rqT.sk rlkKeep matches -2147483648.. run scoreboard players operation #rqT sk = #rqT.sk rlkKeep
execute unless score #rqT.sk rlkKeep matches -2147483648.. run scoreboard players reset #rqT sk
execute if score #sa.sk rlkKeep matches -2147483648.. run scoreboard players operation #sa sk = #sa.sk rlkKeep
execute unless score #sa.sk rlkKeep matches -2147483648.. run scoreboard players reset #sa sk
execute if score #saE.sk rlkKeep matches -2147483648.. run scoreboard players operation #saE sk = #saE.sk rlkKeep
execute unless score #saE.sk rlkKeep matches -2147483648.. run scoreboard players reset #saE sk
execute if score #sh.sk rlkKeep matches -2147483648.. run scoreboard players operation #sh sk = #sh.sk rlkKeep
execute unless score #sh.sk rlkKeep matches -2147483648.. run scoreboard players reset #sh sk
execute if score #sig.sk rlkKeep matches -2147483648.. run scoreboard players operation #sig sk = #sig.sk rlkKeep
execute unless score #sig.sk rlkKeep matches -2147483648.. run scoreboard players reset #sig sk
execute if score #skA.sk rlkKeep matches -2147483648.. run scoreboard players operation #skA sk = #skA.sk rlkKeep
execute unless score #skA.sk rlkKeep matches -2147483648.. run scoreboard players reset #skA sk
execute if score #skHit.sk rlkKeep matches -2147483648.. run scoreboard players operation #skHit sk = #skHit.sk rlkKeep
execute unless score #skHit.sk rlkKeep matches -2147483648.. run scoreboard players reset #skHit sk
execute if score #spN.sk rlkKeep matches -2147483648.. run scoreboard players operation #spN sk = #spN.sk rlkKeep
execute unless score #spN.sk rlkKeep matches -2147483648.. run scoreboard players reset #spN sk
execute if score #spV.sk rlkKeep matches -2147483648.. run scoreboard players operation #spV sk = #spV.sk rlkKeep
execute unless score #spV.sk rlkKeep matches -2147483648.. run scoreboard players reset #spV sk
execute if score #st.sk rlkKeep matches -2147483648.. run scoreboard players operation #st sk = #st.sk rlkKeep
execute unless score #st.sk rlkKeep matches -2147483648.. run scoreboard players reset #st sk
execute if score #stS.sk rlkKeep matches -2147483648.. run scoreboard players operation #stS sk = #stS.sk rlkKeep
execute unless score #stS.sk rlkKeep matches -2147483648.. run scoreboard players reset #stS sk
execute if score #t.sk rlkKeep matches -2147483648.. run scoreboard players operation #t sk = #t.sk rlkKeep
execute unless score #t.sk rlkKeep matches -2147483648.. run scoreboard players reset #t sk
execute if score #tn.sk rlkKeep matches -2147483648.. run scoreboard players operation #tn sk = #tn.sk rlkKeep
execute unless score #tn.sk rlkKeep matches -2147483648.. run scoreboard players reset #tn sk
execute if score #vy.sk rlkKeep matches -2147483648.. run scoreboard players operation #vy sk = #vy.sk rlkKeep
execute unless score #vy.sk rlkKeep matches -2147483648.. run scoreboard players reset #vy sk
execute if score #wvE.sk rlkKeep matches -2147483648.. run scoreboard players operation #wvE sk = #wvE.sk rlkKeep
execute unless score #wvE.sk rlkKeep matches -2147483648.. run scoreboard players reset #wvE sk
execute if score #jBuf.view rlkKeep matches -2147483648.. run scoreboard players operation #jBuf view = #jBuf.view rlkKeep
execute unless score #jBuf.view rlkKeep matches -2147483648.. run scoreboard players reset #jBuf view
execute if score #vJmp.view rlkKeep matches -2147483648.. run scoreboard players operation #vJmp view = #vJmp.view rlkKeep
execute unless score #vJmp.view rlkKeep matches -2147483648.. run scoreboard players reset #vJmp view
