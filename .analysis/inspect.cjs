const fs = require('fs');
const {Decoder, DecoderOptions, Formatter, FormatterSyntax}=require('iced-x86');
const path=process.env.KALKAN_BINARY || 'C:/Program Files (x86)/Kalkan PC SmartMonitor DZ V1.2/Kalkan PC SmartMonitor DZ V1.2.exe';
const b=fs.readFileSync(path), pe=b.readUInt32LE(60), opt=pe+24, base=Number(b.readBigUInt64LE(opt+24));
const secs=[];
for(let p=opt+b.readUInt16LE(pe+20),i=0;i<b.readUInt16LE(pe+6);i++,p+=40) secs.push({name:b.toString('ascii',p,p+8).replace(/\0/g,''),rva:b.readUInt32LE(p+12),size:b.readUInt32LE(p+16),off:b.readUInt32LE(p+20)});
const off=r=>{const s=secs.find(s=>r>=s.rva&&r<s.rva+s.size);return s?s.off+r-s.rva:null;};
const str=r=>{const p=off(r);return p===null?'':b.toString('latin1',p,b.indexOf(0,p));};
const imports=new Map();
for(let p=off(b.readUInt32LE(opt+120));p&&b.readUInt32LE(p+12);p+=20){let thunk=b.readUInt32LE(p)||b.readUInt32LE(p+16),iat=b.readUInt32LE(p+16),dll=str(b.readUInt32LE(p+12));for(let i=0;;i+=8){let v=b.readBigUInt64LE(off(thunk)+i);if(!v)break;if(v<0x8000000000000000n)imports.set(base+iat+i,dll+'!'+str(Number(v)+2));}}
const pdata=secs.find(s=>s.name==='.pdata'), funcs=[];
for(let p=pdata.off;p<pdata.off+pdata.size;p+=12){const start=b.readUInt32LE(p),end=b.readUInt32LE(p+4);if(start&&end)funcs.push({start,end});}
const fmt=new Formatter(FormatterSyntax.Nasm);
function decode(f){const d=new Decoder(64,b.subarray(off(f.start),off(f.start)+f.end-f.start),DecoderOptions.None);d.ip=BigInt(base+f.start);const lines=[];while(d.canDecode){const x=d.decode(),a=Number(x.ip),r=Number(x.ipRelMemoryAddress);let note=imports.get(r)||'';if(!note&&x.isIpRelMemoryOperand){let t=str(r-base);if(t.length>=4&&/^[\x20-\x7e]+$/.test(t))note=t.slice(0,180);}lines.push({a,ref:x.isIpRelMemoryOperand?r:0,text:a.toString(16)+' '+fmt.format(x)+(note?' ; '+note:'')});x.free();}d.free();return lines;}
if(process.argv[2]==='dump'){const addr=parseInt(process.argv[3],16)-base;const f=funcs.find(f=>addr>=f.start&&addr<f.end);if(!f)throw Error('No function');console.log(decode(f).map(x=>x.text).join('\n'));}
else {console.log({base:base.toString(16),secs});for(const f of funcs){const lines=decode(f);const matches=lines.filter(x=>/hidapi!|hidapi.dll!|\[open\]|\[Scrambler\]|GenerateShow|GenerateScrambler|process trans/.test(x.text));if(matches.length)console.log('\nFUNCTION '+(base+f.start).toString(16)+'\n'+matches.map(x=>x.text).join('\n'));}}
