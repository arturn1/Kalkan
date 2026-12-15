#!/usr/bin/env node
import { parseArgs } from 'node:util';
import { setTimeout as sleep } from 'node:timers/promises';
import { seedRequest, parseSeed, displayReport, scramble } from './protocol.mjs';
import { devices, sensors, chooseTemperature, readValue, Hidraw } from './linux.mjs';

const help = `Kalkan Linux 0.1 (experimental) — Node.js >=20
  node src/cli.mjs devices
  node src/cli.mjs sensors
  node src/cli.mjs run [--device /dev/hidrawN] [--temp-path CAMINHO]
      [--fan-path CAMINHO] [--interval 1000] [--once] [--verbose]
  node src/cli.mjs dry-run --temperature 45 [--rpm 1200] [--seed 90]

run atualiza apenas o visor. Fan é a rotação exibida, não um controle da ventoinha.
Sem --fan-path, a rotação exibida é zero. Use Ctrl+C para encerrar.`;

async function main() {
  const { values, positionals } = parseArgs({ allowPositionals: true, options: {
    device: { type: 'string' }, 'temp-path': { type: 'string' }, 'fan-path': { type: 'string' },
    interval: { type: 'string', default: '1000' }, once: { type: 'boolean' },
    verbose: { type: 'boolean' }, temperature: { type: 'string' }, rpm: { type: 'string', default: '0' },
    seed: { type: 'string', default: '0' }, help: { type: 'boolean' },
  }});
  const command = positionals[0];
  if (values.help || !command) { console.log(help); return; }
  if (positionals.length !== 1) throw new Error('Informe apenas um comando');
  if (command === 'dry-run') {
    const packet = displayReport({ temperature: Number(values.temperature), rpm: Number(values.rpm) });
    console.log(JSON.stringify({ seedRequest: seedRequest().toString('hex'), plain: packet.toString('hex'),
      encoded: scramble(packet, Number(values.seed)).toString('hex') }, null, 2));
    return;
  }
  if (!['devices', 'sensors', 'run'].includes(command)) throw new Error(`Comando desconhecido: ${command}`);
  if (process.platform !== 'linux') throw new Error('Este comando requer Linux; dry-run funciona também no Windows');
  if (command === 'devices') { console.log(JSON.stringify(devices(), null, 2)); return; }
  if (command === 'sensors') { console.log(JSON.stringify(sensors(), null, 2)); return; }
  const interval = Number(values.interval);
  if (!Number.isInteger(interval) || interval < 250 || interval > 60000) throw new Error('Intervalo: 250 a 60000 ms');
  const matches = devices().filter(d => !values.device || d.path === values.device);
  if (matches.length !== 1) throw new Error(`Encontrados ${matches.length} dispositivos 0416:1100; use devices e --device`);
  const tempPath = values['temp-path'] || chooseTemperature(sensors()).path;
  const sample = () => ({ temperature: readValue(tempPath, 'temperature'),
    rpm: values['fan-path'] ? readValue(values['fan-path'], 'fan') : 0 });
  sample(); // Validate the chosen sensor before opening USB.
  const hid = new Hidraw(matches[0]);
  let stopped = false;
  const stop = () => { stopped = true; };
  process.on('SIGINT', stop); process.on('SIGTERM', stop);
  try {
    hid.write(seedRequest());
    const response = await hid.receive();
    if (!response) throw new Error('Visor não respondeu à inicialização em 2 segundos');
    const seed = parseSeed(response);
    console.log(`Conectado: ${matches[0].path}; sensor: ${tempPath}; report: ${matches[0].bytes} bytes`);
    let frame = 0;
    while (!stopped) {
      const start = performance.now(), data = sample();
      const report = scramble(displayReport({ ...data, frame }), seed);
      hid.write(report);
      const reply = await hid.receive();
      console.log(`${data.temperature} °C | ${data.rpm} RPM | quadro ${frame}${reply ? '' : ' | sem resposta'}`);
      if (values.verbose) console.log(`TX ${report.toString('hex')} RX ${reply?.toString('hex') ?? '(timeout)'}`);
      // The original consumes a reply but does not validate its contents.
      // A reply is not proof that the screen displayed the requested value.
      if (!reply) throw new Error('Sem resposta após atualização; encerrando para permitir diagnóstico');
      frame = (frame + 1) & 255;
      if (values.once) break;
      const remaining = interval - (performance.now() - start);
      if (remaining > 0 && !stopped) await sleep(remaining);
    }
  } finally {
    hid.close(); process.off('SIGINT', stop); process.off('SIGTERM', stop);
  }
}

main().catch(e => {
  console.error(`Erro: ${e.message}`);
  if (e.code === 'EACCES') console.error('Configure a regra udev incluída no projeto e reconecte o dispositivo.');
  process.exitCode = 1;
});
