import sys,collections,json; sys.path.insert(0,'tools')
from lupin import Lupin, INIT, a_la_partida
rom=open('cagliostro.rom','rb').read()
p=Lupin(rom); p.arranca_cartucho(INIT)
a_la_partida(p); p.cuadros(600)
# por banco: tramos contiguos con el mismo lector
por=collections.defaultdict(list)
for (b,d),(lb,lpc) in p.lector.items():
    if b is not None and b>=3: por[b].append((d,lpc))
out={}
for b in sorted(por):
    xs=sorted(por[b]); tr=[]
    for d,l in xs:
        if tr and d==tr[-1][1]+1 and l==tr[-1][2]: tr[-1][1]=d
        else: tr.append([d,d,l])
    out[b]=tr
    lect=collections.Counter(l for _,l in xs)
    print('p%02d leidos %5d  lectores %s'%(b,len(xs),' '.join('%04X:%d'%(k,v) for k,v in lect.most_common(8))))
json.dump({str(k):v for k,v in out.items()},open('work/lecturas.json','w'))
