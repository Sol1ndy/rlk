#!/usr/bin/env python3
"""agg.py <file.jfr> [n] — where the Server thread spends its samples: by command class, by selector/NBT bucket, top frames."""
import json, subprocess, sys, collections, glob, os
S=os.environ['RLK_DEV']; JD=glob.glob(S+'/jdk/jdk-25*')[0]
env={k:v for k,v in os.environ.items() if k not in('JAVA_TOOL_OPTIONS','_JAVA_OPTIONS')}
out=subprocess.run([JD+'/bin/jfr','print','--json','--stack-depth','200','--events','jdk.ExecutionSample',sys.argv[1]],capture_output=True,text=True,env=env).stdout
ev=json.loads(out)['recording']['events']; N=int(sys.argv[2]) if len(sys.argv)>2 else 25
tot=0; top=collections.Counter(); cmd=collections.Counter(); buck=collections.Counter(); phase=collections.Counter(); other=collections.Counter(); who=collections.Counter(); via=collections.Counter(); noc=collections.Counter()
def nm(f): m=f['method']; return m['type']['name'].replace('/','.').replace('net.minecraft.','')+'.'+m['name']
for e in ev:
    v=e['values']; th=(v.get('sampledThread') or {}).get('javaName') or ''
    if th!='Server thread': other[th]+=1; continue
    fr=[nm(f) for f in v['stackTrace']['frames']]; tot+=1
    top[fr[0]]+=1
    c=next((f for f in fr if (f.startswith('server.commands.') or f.startswith('commands.execution.tasks.')) and 'lambda' not in f.split('.')[-1] or f.startswith('server.commands.')),None)
    c2=next((f for f in fr if f.startswith('server.commands.')),None)
    cmd[(c2 or 'no command').rsplit('.',1)[0] if c2 else 'no command']+=1
    s=' '.join(fr)
    b=('selector' if 'commands.arguments.selector.EntitySelector' in s else
       'nbt entity save' if ('saveWithoutId' in s or 'EntityDataAccessor' in s or 'NbtPredicate' in s or 'TagValueOutput' in s) else
       'function instantiate/macro' if ('MacroFunction' in s or 'instantiate' in s) else
       'command parse' if 'brigadier.CommandDispatcher.parse' in s or 'StringReader' in s else 'other')
    buck[b]+=1
    if b=='nbt entity save':
        a=next((f for f in fr if f.endswith('.addAdditionalSaveData')),'?'); who[a.split('.')[-2] if '.' in a else a]+=1
        d=next((f for f in fr if f.startswith('server.commands.') or 'advancements.criterion' in f or 'predicates' in f or 'selector' in f),'?'); via[d.split('$')[0].rsplit('.',1)[-1] if '$' in d else d]+=1
    if not c2:
        k=next((f for f in fr if f.startswith('server.level.') or f.startswith('server.network.') or f.startswith('server.players.') or f.startswith('commands.execution') or f.startswith('server.ServerFunction') or f.startswith('world.entity.')),fr[min(3,len(fr)-1)]); noc[k]+=1
    ph=('functions' if 'server.ServerFunctionManager.tick' in s else 'entity tick' if 'server.level.ServerLevel.tickNonPassenger' in s or 'world.level.entity.EntityTickList' in s else
        'chunks' if 'server.level.ServerChunkCache.tick' in s else 'tracker/network' if 'ChunkMap.tick' in s or 'network' in s else 'idle wait' if 'managedBlock' in s or 'waitUntilNextTick' in s else 'other')
    phase[ph]+=1
print('server-thread samples',tot,'| other threads',sum(other.values()),dict(other.most_common(4)))
for name,c in (('phase',phase),('bucket',buck),('nbt save: entity class',who),('nbt save: via',via),('no command: where',noc),('command class',cmd),('top frame',top)):
    print('--',name)
    for k,n in c.most_common(N if name in('top frame','command class','no command: where') else 10): print('  %5.1f%%  %s'%(100*n/max(tot,1),k[-110:]))
