'use strict';
/* H-Studio Proprietary Runtime — All Rights Reserved. Unauthorized modification halts execution. */
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),vm=require('node:vm');
const R=path.resolve(__dirname,'..','..'),M=JSON.parse(fs.readFileSync(path.join(__dirname,'integrity.json'),'utf8'));
for(const [rel,exp] of Object.entries(M.files)){
  const abs=path.resolve(R,rel);
  if(!fs.existsSync(abs)||crypto.createHash('sha256').update(fs.readFileSync(abs)).digest('hex')!==exp){
    console.error('[H-Studio License Guard] Violação de integridade detectada em: '+rel);
    console.error('Este software é licenciado (All Rights Reserved) e não permite modificações na dashboard/núcleo.');
    process.exit(1);
  }
}
const raw=fs.readFileSync(path.join(__dirname,'core.bin'));
const iv=raw.subarray(0,12),tag=raw.subarray(12,28),enc=raw.subarray(28);
const dec=crypto.createDecipheriv('aes-256-gcm',Buffer.from('c41805f7f5436ab3b8bc3147cd7b222a7d613fd695e0c3e0f4aa3472eab94e2c','hex'),iv);
dec.setAuthTag(tag);
const code=Buffer.concat([dec.update(enc),dec.final()]).toString('utf8');
const mod={exports:{}};
const fn=vm.runInThisContext('(function(exports,require,module,__filename,__dirname){'+code+'\n})',{filename:path.join(__dirname,'core.cjs')});
fn(mod.exports,require,mod,path.join(__dirname,'core.cjs'),__dirname);
