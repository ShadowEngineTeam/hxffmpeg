#!/usr/bin/env python3
"""Generates custom/ffmpeg/libavutil/x86/x86inc_pic32.asm, the tables custom x86inc.asm's
32-bit position-independent mode uses, from FFmpeg's x86 assembly as ffmpeg-files.xml lists
it (custom copies first). Run it from anywhere after changing FFmpeg or those copies; it needs
python3, nasm and readelf. It preprocesses every file for elf32 with PIC32_PROBE, which
leaves the constants functions with no base register use marked (PIC32NOREG), twice: the
second time with the names the first found."""
import re,glob,collections,subprocess,sys,os,tempfile,concurrent.futures
L=os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','..'))+'/'
OUT=L+'custom/ffmpeg/libavutil/x86/x86inc_pic32.asm'
T=tempfile.mkdtemp(prefix='pic32'); P=T+'/pe'; N=T+'/np'; os.makedirs(P); os.makedirs(N)
files=[]
for m in re.finditer(r'<file name="\$\{HXFFMPEG_LIB\}/(?:custom/)?(ffmpeg/[^"]+\.asm)"',open(L+'ffmpeg-files.xml').read()):
    files.append(m.group(1))
def key(f): return f.replace('ffmpeg/','',1).replace('/','_')
def src(f): return L+'custom/'+f if os.path.exists(L+'custom/'+f) else L+f
INC=['-I'+L+'custom/ffmpeg/','-I'+L+'ffmpeg/','-I'+L+'ffmpeg/libavcodec/x86/','-I'+L+'ffmpeg/libavutil/x86/','-Pconfig.asm']
def run(jobs):
    with concurrent.futures.ThreadPoolExecutor(os.cpu_count()) as ex:
        for r in ex.map(lambda a: subprocess.run(a[0],stdout=a[1],stderr=subprocess.DEVNULL),jobs): pass
def probe():
    jobs=[]
    for f in files:
        jobs.append((['nasm','-E','-f','elf32','-DPIC32_PROBE','-DHXFFMPEG_AVX']+INC+[src(f)],open(P+'/'+key(f),'w')))
    run(jobs)
    for f in glob.glob(P+'/*'):
        t=open(f).read(); open(f,'w').write(''.join(l for l in t.splitlines(True) if not l.startswith('%line')))
# rodata sizes, from the files assembled as FFmpeg does
run([(['nasm','-f','elf32','-DHXFFMPEG_AVX','-DHXFFMPEG_PIC32=0']+INC+[src(f),'-o',N+'/'+key(f)+'.o'],subprocess.DEVNULL) for f in files])
# pass 1: with no tables, for the names of every file's read-only data
open(OUT,'w').write('%macro pic32_define_all 0\n%endmacro\n%macro pic32_undef_all 0\n%endmacro\n')
probe()
lab=re.compile(r'^\s*([A-Za-z_][\w.$@?]*)\s*:')
lab2=re.compile(r'^\s*([A-Za-z_][\w$@?]*)\s+(times|db|dw|dd|dq|dt|do|dy|dz|ddq|resb|resw|resd|resq)\b',re.I)
rod=set()
for f in sorted(glob.glob(P+'/*')):
    sec='text'
    for line in open(f,errors='replace'):
        l=line.split(';')[0]
        m=re.match(r'\s*\[section\s+(\S+)',l,re.I)
        if m: sec='ro' if 'rodata' in m.group(1) else m.group(1); continue
        m=lab.match(l) or lab2.match(l)
        if m and sec=='ro' and not m.group(1).startswith('.') and not m.group(1).startswith('ff_'): rod.add(m.group(1))
names=sorted(n for n in rod if n!='coeffs')
o=["%macro pic32_define_all 0"]
for n in names: o+=["    %ifndef "+n,"        %define "+n+" (pic32_reg + $"+n+" - hxffmpeg_pic32_anchor)","        %define pic32_on_"+n,"    %endif"]
o+=["%endmacro","%macro pic32_undef_all 0"]
for n in names: o+=["    %ifdef pic32_on_"+n,"        %undef "+n,"        %undef pic32_on_"+n,"    %endif"]
open(OUT,'w').write('\n'.join(o+["%endmacro"])+'\n')
# pass 2: which functions use which constants
probe()
# sizes of C constants
csize={}
for m in re.finditer(r'DECLARE_(?:ASM_)?ALIGNED\(\d+,\s*const\s+(\w+),\s*(ff_\w+)\)',open(L+'ffmpeg/libavcodec/x86/constants.c').read()):
    csize[m.group(2)]={'xmm_reg':16,'ymm_reg':32,'uint64_t':8}.get(m.group(1),0)
def objsyms(o):
    out=subprocess.run(['readelf','-sSW',o],capture_output=True,text=True).stdout
    secs={}; 
    for m in re.finditer(r'\[\s*(\d+)\]\s+(\S+)\s+\S+\s+\S+\s+\S+\s+([0-9a-f]+)',out): secs[m.group(1)]=(m.group(2),int(m.group(3),16))
    syms=[]
    for m in re.finditer(r'\d+:\s+([0-9a-f]+)\s+\d+\s+\w+\s+\w+\s+\w+\s+(\d+)\s+(\S+)',out):
        if secs.get(m.group(2),('',0))[0]=='.rodata': syms.append((int(m.group(1),16),m.group(3)))
    end=[v for k,v in secs.values() if k=='.rodata']
    syms.sort(); size={}
    for i,(a,n) in enumerate(syms):
        nxt=next((b for b,_ in syms[i+1:] if b>a), end[0] if end else a)
        size[n]=nxt-a
    return size
funcs=collections.OrderedDict(); helpers=[]
for f in sorted(glob.glob(P+'/*.asm')):
    b=f.split('/')[-1]
    sz=objsyms(N+'/'+b+'.o') if 'emms' not in b else {}
    cur=None; mmx=False
    for l in open(f):
        m=re.match(r'\s*([\w.]+):\s*$',l)
        if m and not m.group(1).startswith('.') and not m.group(1).startswith('..@'):
            if m.group(1).startswith('ff_'): cur=m.group(1)
            else: helpers.append((b,cur,m.group(1)))
        if 'PIC32NOREG' in l and not re.match(r'\s*(pop|add)\s',l):
            for sym in re.findall(r'PIC32NOREG \+ (\$?\w+)',l):
                n=sym.lstrip('$')
                if sym.startswith('$'): ref=n; size=sz.get(n)
                else: ref=n[3:]; size=csize.get(n) or sz.get(n)
                if not size: sys.exit('no size for %s in %s'%(sym,b))
                d=funcs.setdefault(cur,{'file':b,'syms':collections.OrderedDict(),'mmx':True})
                d['syms'][sym]=(ref,size)
            if re.search(r'\bxmm\d|\bymm\d',l): funcs[cur]['mmx']=False
            if re.search(r'\bymm\d',l): funcs[cur]['ymm']=True
# a function that jumps into another's body runs that one's code and epilogue:
# both take the same frame, all their constants at the same places, the target's first
edges=[]
for f in sorted(glob.glob(P+'/*.asm')):
    cur=None
    for l in open(f):
        m=re.match(r'\s*(ff_\w+):\s*$',l)
        if m: cur=m.group(1)
        m=re.match(r'\s*jmp\s+(ff_\w+)\.body\s*$',l)
        if m and cur in funcs and m.group(1) in funcs and m.group(1)!=cur: edges.append((cur,m.group(1)))
groups=collections.OrderedDict()
for src,tgt in edges: groups.setdefault(tgt,[]).append(src)
for tgt,srcs in groups.items():
    merged=collections.OrderedDict(funcs[tgt]['syms'])
    for src in srcs:
        for k,v in funcs[src]['syms'].items(): merged.setdefault(k,v)
    for fn in [tgt]+srcs: funcs[fn]['syms']=merged
    for src in srcs: funcs[src]['jumps']=tgt

# functions that need no base register: no constant of their own, no call or jump
# out of themselves (nor into them from one that does), so their prologue pushes none
nobase=[]; pairs=[]
for f in sorted(glob.glob(P+'/*.asm')):
    cur=None; info={}; owner={}; jumps=[]
    for l in open(f):
        m=re.match(r'\s*([\w.@$]+):\s*$',l)
        if m:
            n=m.group(1)
            if n.startswith('ff_') and '.' not in n: cur=n; info[cur]={'uses':False,'out':set()}
            # other labels (helpers, entry points like unpack's _int) count as the function's
            if cur and not n.startswith('.'): owner[n]=cur
            continue
        if cur is None: continue
        if re.search(r'-\s*hxffmpeg_pic32_anchor',l): info[cur]['uses']=True
        m=re.match(r'\s*(call|j[a-z]+)\s+([\w.@$]+)\s*$',l)
        if m:
            t=m.group(2)
            if not (t.startswith('.') or t.startswith('..@') or t.startswith(cur+'.')):
                if m.group(1)!='call': jumps.append((cur,t))
                else: info[cur]['out'].add(t)
    # a jump into another function runs its epilogue: both push the base, or
    # neither (below); a jump anywhere else is as a call
    for src,t in jumps:
        tgt=owner.get(t) or owner.get(t.split('.')[0])
        if tgt and tgt!=src: pairs.append((src,tgt))
        elif not tgt: info[src]['out'].add(t)
    for fn,d in info.items():
        if not d['uses'] and not d['out'] and fn not in funcs: nobase.append(fn)
pairs+=edges
changed=True
while changed:
    changed=False
    for a,b in pairs:
        if (a in nobase)!=(b in nobase):
            for fn in (a,b):
                if fn in nobase: nobase.remove(fn); changed=True
o=["; hxffmpeg: generated for x86inc.asm's 32-bit position-independent mode from",
   "; FFmpeg's x86 assembly (see VENDORED_FROM.txt). Do not edit by hand.","",
   "; The names FFmpeg's x86 assembly gives its own read-only data. A name that is",
   "; already a macro (a cextern, a const or an argument) is left alone.",
   "%macro pic32_define_all 0"]
for n in names:
    o+=["    %ifndef "+n,"        %define "+n+" (pic32_reg + $"+n+" - hxffmpeg_pic32_anchor)","        %define pic32_on_"+n,"    %endif"]
o+=["%endmacro","","%macro pic32_undef_all 0"]
for n in names:
    o+=["    %ifdef pic32_on_"+n,"        %undef "+n,"        %undef pic32_on_"+n,"    %endif"]
o+=["%endmacro","",
"; Functions that use all seven registers have no base register: their prologue",
"; copies the constants they use into their stack frame. pic32_stk_<function> 1",
"; copies them and points their names there, pic32_stk_<function> 0 undoes it.",
"; pic32_stksize_<function> is the space they take."]
for fn,d in funcs.items():
    off=0; setup=[]; down=[]
    for sym,(ref,size) in d['syms'].items():
        setup.append("        PIC32_COPY %s, %d, %d"%(sym,size,off))
        setup.append("        %%define %s (rsp + pic32_sb_%s + %d + stack_offset - pic32_so_%s + pic32_depth * gprsize)"%(ref,fn,off,fn))
        if sym.startswith('$'): down+=["        %%undef %s"%ref,"        %%undef pic32_on_%s"%ref]
        else: down.append("        %%define %s (pic32_reg + %s - hxffmpeg_pic32_anchor)"%(ref,sym))
        off+=(size+15)&~15
    setup=["        %%assign pic32_sb_%s pic32_stk_base"%fn,"        %%assign pic32_so_%s pic32_so"%fn]+setup
    down+=["        %%undef pic32_sb_%s"%fn,"        %%undef pic32_so_%s"%fn]
    o+=["","%%define pic32_stksize_%s %d"%(fn,off),"%%macro pic32_stk_%s 1"%fn,"    %if %1"]+setup+["    %else"]+down+["    %endif","%endmacro"]
o+=["","; Functions that use no constant and call nothing: no base register"]
for fn in nobase: o+=["%%macro pic32_nobase_%s 0"%fn,"%endmacro"]
open(OUT,'w').write('\n'.join(o)+'\n')
print(len(nobase),'nobase;',len(funcs),'stack functions; total bytes', sum(sum((s+15)&~15 for _,s in d['syms'].values()) for d in funcs.values()))
big=sorted(((sum((s+15)&~15 for _,s in d['syms'].values()),fn) for fn,d in funcs.items()),reverse=True)[:12]; print(big)
print('ymm:',[fn for fn,d in funcs.items() if d.get('ymm')])
print('mmx-only:',len([fn for fn,d in funcs.items() if d['mmx']]))
