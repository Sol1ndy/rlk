#!/usr/bin/env python3
"""trace.py <debug-trace file> — one traced tick: commands by kind and by function (the ones that ran, [C] lines)."""
import sys, re, collections
st=[]; kinds=collections.Counter(); byf=collections.Counter(); nbtf=collections.Counter(); ex=collections.defaultdict(list); n=0
for l in open(sys.argv[1], errors='replace'):
    ind=len(l)-len(l.lstrip(' ')); t=l.strip()
    if t.startswith('[F] '):
        while st and st[-1][0]>=ind: st.pop()
        st.append((ind,t[4:].split(' ')[0]))
    elif t.startswith('[C] '):
        while st and st[-1][0]>=ind: st.pop()
        f=st[-1][1] if st else '?'; c=t[4:]; n+=1; byf[f]+=1
        ks=[]
        if re.search(r'\bdata (get|modify|merge|remove) entity\b',c) or re.search(r'\b(if|unless) data entity\b',c) or ' from entity ' in c or re.search(r'store (result|success) entity',c): ks.append('entity NBT')
        if re.search(r'data (modify|merge|remove) entity|store (result|success) entity',c): ks.append('entity NBT write')
        for m in re.finditer(r'@e\[([^\]]*)\]',c):
            a=m.group(1); ks.append('@e '+('bounded' if ('type=' in a and 'type=!' not in a) or 'distance=' in a else 'unbounded'))
        if '@e ' in c or c.endswith('@e'): ks.append('@e unbounded')
        if re.search(r'\b(if|unless) items\b|\bitem (replace|modify)\b|\bclear\b',c): ks.append('items')
        if re.search(r'function \S+ (\{|with )',c): ks.append('macro call')
        if re.search(r'^(execute .* run )?(tp|teleport|rotate) ',c) or ' run tp ' in c or ' run rotate ' in c: ks.append('tp/rotate')
        if re.search(r'\b(title|bossbar|particle|playsound|tellraw)\b',c): ks.append('packet cmd')
        if re.search(r'\bscoreboard players reset \*',c): ks.append('reset *')
        for k in set(ks):
            kinds[k]+=1
            if len(ex[k])<400: ex[k].append((f,c))
        if 'entity NBT' in ks: nbtf[f]+=1
print('commands run',n)
for k,v in kinds.most_common(): print('  %-18s %d'%(k,v))
print('-- functions by commands run'); [print('  %4d %s'%(v,k)) for k,v in byf.most_common(18)]
print('-- entity NBT commands by function'); [print('  %4d %s'%(v,k)) for k,v in nbtf.most_common(40)]
if len(sys.argv)>2:
    for f,c in ex[sys.argv[2]][:int(sys.argv[3]) if len(sys.argv)>3 else 60]: print('  ',f,'|',c[:230])
