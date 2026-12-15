export const VID = 0x0416;
export const PID = 0x1100;

function integer(value, min, max, name) {
  if (!Number.isInteger(value) || value < min || value > max)
    throw new RangeError(`${name}: esperado inteiro entre ${min} e ${max}`);
}

export function seedRequest() {
  const report = Buffer.alloc(64);
  report.set([1, 0x81, 0xe3]);
  return report;
}

export function parseSeed(response) {
  if (response.length >= 2 && response[0] === 0xe3) return response[1];
  if (response.length >= 3 && response[1] === 0xe3) return response[2];
  throw new Error(`Resposta de inicialização inválida: ${Buffer.from(response).toString('hex')}`);
}

export function displayReport({ temperature, rpm = 0, load = 0, frame = 0 }) {
  integer(temperature, 0, 255, 'temperature');
  integer(rpm, 0, 65535, 'rpm');
  integer(load, 0, 100, 'load');
  integer(frame, 0, 255, 'frame');
  const report = Buffer.alloc(64);
  report.set([1, 0x86, 0xe0, frame, temperature, rpm >> 8, rpm & 255, load]);
  return report;
}

// Reconstructed from x64 instructions at 0x140002a20, not from vendor source.
// State restarts from the negotiated seed for each report.
export function scramble(report, seed) {
  integer(seed, 0, 255, 'seed');
  if (report.length !== 64) throw new Error('O pacote deve ter 64 bytes');
  const result = Buffer.from(report);
  let state = seed;
  for (let i = 3; i < report.length; i++) {
    let encoded = 0;
    for (let bit = 0; bit < 8; bit++) {
      const high = (((report[i] << bit) & 0x80) +
        ((state & 0xf0) << 3) + (state & 0x80)) & 255;
      encoded += high >> bit;
      state = ((state << 1) + (high >> 6)) & 255;
    }
    result[i] = encoded;
  }
  return result;
}

// Windows HIDAPI can pad writes to the declared OutputReportByteLength.
// Derive Linux write length from the actual device descriptor.
export function outputReportBytes(descriptor, reportId = 1) {
  let size = 0, count = 0, id = 0;
  const stack = [], totals = new Map();
  for (let pos = 0; pos < descriptor.length;) {
    const prefix = descriptor[pos++];
    if (prefix === 0xfe) throw new Error('Descritor HID com item longo não suportado');
    const length = [0, 1, 2, 4][prefix & 3];
    if (pos + length > descriptor.length) throw new Error('Descritor HID truncado');
    let value = 0;
    for (let j = 0; j < length; j++) value += descriptor[pos++] * 2 ** (8 * j);
    const type = (prefix >> 2) & 3, tag = prefix >> 4;
    if (type === 1) {
      if (tag === 7) size = value;
      if (tag === 8) id = value;
      if (tag === 9) count = value;
      if (tag === 10) stack.push([size, count, id]);
      if (tag === 11) {
        if (!stack.length) throw new Error('Pilha global HID inválida');
        [size, count, id] = stack.pop();
      }
    }
    if (type === 0 && tag === 9) totals.set(id, (totals.get(id) || 0) + size * count);
  }
  const bits = totals.get(reportId);
  if (!bits || bits % 8 || bits < 63 * 8 || bits > 4095 * 8)
    throw new Error('Descritor incompatível: report ID 1 precisa de pelo menos 63 bytes de saída');
  return 1 + bits / 8;
}
