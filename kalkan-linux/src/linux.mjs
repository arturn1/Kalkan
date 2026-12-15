import fs from 'node:fs';
import path from 'node:path';
import { setTimeout as sleep } from 'node:timers/promises';
import { VID, PID, outputReportBytes } from './protocol.mjs';

const read = p => fs.readFileSync(p, 'utf8').trim();
const optional = p => { try { return read(p); } catch { return ''; } };

export function devices(root = '/sys/class/hidraw') {
  if (!fs.existsSync(root)) return [];
  return fs.readdirSync(root).sort().flatMap(name => {
    const device = path.join(root, name, 'device');
    const props = Object.fromEntries(optional(path.join(device, 'uevent')).split('\n').map(s => {
      const i = s.indexOf('='); return [s.slice(0, i), s.slice(i + 1)];
    }));
    const ids = props.HID_ID?.split(':').map(s => parseInt(s, 16));
    if (!ids || ids[1] !== VID || ids[2] !== PID) return [];
    let bytes, error;
    try { bytes = outputReportBytes(fs.readFileSync(path.join(device, 'report_descriptor'))); }
    catch (e) { error = e.message; }
    return [{ path: `/dev/${name}`, name: props.HID_NAME, bytes, error }];
  });
}

export function sensors(root = '/sys/class/hwmon') {
  if (!fs.existsSync(root)) return [];
  return fs.readdirSync(root).sort().flatMap(dir => {
    const base = path.join(root, dir), chip = optional(path.join(base, 'name'));
    return fs.readdirSync(base).filter(n => /^(temp|fan)\d+_input$/.test(n)).map(n => ({
      path: path.join(base, n), chip, kind: n.startsWith('temp') ? 'temperature' : 'fan',
      label: optional(path.join(base, n.replace('_input', '_label'))) || n,
      raw: optional(path.join(base, n)),
    }));
  });
}

export function chooseTemperature(list) {
  const cpu = list.filter(s => s.kind === 'temperature' && ['coretemp', 'k10temp', 'zenpower'].includes(s.chip));
  const packageSensors = cpu.filter(s => /Package id|Tdie/i.test(s.label));
  if (packageSensors.length === 1) return packageSensors[0];
  if (packageSensors.length > 1) throw new Error('Várias CPUs: selecione um sensor com --temp-path');
  const control = cpu.filter(s => /^Tctl$/i.test(s.label));
  if (control.length === 1) return control[0];
  if (cpu.length === 1) return cpu[0];
  throw new Error('Sensor da CPU ausente ou ambíguo. Use sensors e --temp-path');
}

export function readValue(sensorPath, kind) {
  const raw = read(sensorPath);
  if (!/^-?\d+$/.test(raw)) throw new Error(`Sensor inválido: ${sensorPath}`);
  const value = Number(raw) / (kind === 'temperature' ? 1000 : 1);
  const max = kind === 'temperature' ? 150 : 65535;
  if (!Number.isFinite(value) || value < 0 || value > max) throw new Error(`Leitura fora da faixa: ${value}`);
  return Math.trunc(value);
}

export class Hidraw {
  constructor(device) {
    if (!device.bytes) throw new Error(device.error || 'Descritor HID inválido');
    this.bytes = device.bytes;
    this.fd = fs.openSync(device.path, fs.constants.O_RDWR | fs.constants.O_NONBLOCK);
  }
  write(report) {
    const padded = Buffer.alloc(this.bytes);
    report.copy(padded);
    const written = fs.writeSync(this.fd, padded);
    if (written !== padded.length) throw new Error(`Escrita HID incompleta: ${written}/${padded.length}`);
  }
  async receive(timeout = 2000) {
    const until = performance.now() + timeout;
    do {
      const buffer = Buffer.alloc(4096);
      try {
        const n = fs.readSync(this.fd, buffer, 0, buffer.length, null);
        if (!n) throw new Error('Dispositivo HID desconectado');
        return buffer.subarray(0, n);
      } catch (e) {
        if (e.code !== 'EAGAIN' && e.code !== 'EWOULDBLOCK') throw e;
      }
      await sleep(20);
    } while (performance.now() < until);
    return null;
  }
  close() { if (this.fd !== null) { fs.closeSync(this.fd); this.fd = null; } }
}
