import { test } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { seedRequest, parseSeed, displayReport, scramble, outputReportBytes } from '../src/protocol.mjs';
import { chooseTemperature, readValue, devices } from '../src/linux.mjs';

test('layout recuperado: 64 bytes, cabeçalho, sequência e RPM big endian', () => {
  assert.equal(seedRequest().length, 64);
  assert.deepEqual([...seedRequest().subarray(0, 5)], [1, 129, 227, 0, 0]);
  const packet = displayReport({ temperature: 45, rpm: 1200, frame: 255 });
  assert.deepEqual([...packet.subarray(0, 8)], [1, 134, 224, 255, 45, 4, 176, 0]);
  assert.ok(packet.subarray(8).every(x => x === 0));
  for (const temperature of [-1, 256, NaN, 40.5]) assert.throws(() => displayReport({ temperature }));
  assert.throws(() => displayReport({ temperature: 40, rpm: 65536 }));
});

test('resposta com e sem report ID, rejeita respostas vazias/truncadas', () => {
  assert.equal(parseSeed(Buffer.from([227, 90])), 90);
  assert.equal(parseSeed(Buffer.from([1, 227, 90])), 90);
  for (const b of [[], [227], [1, 227], [1, 2, 90]]) assert.throws(() => parseSeed(Buffer.from(b)));
});

test('scrambler é invertível para todas as sementes e não altera o cabeçalho', () => {
  // Independent bit-stream inverse: taps 4 and 7, feedback from encoded bit
  // into register bit 1. Verifies assembly translation without hardware I/O.
  for (let seed = 0; seed < 256; seed++) {
    const input = Buffer.from(Array.from({ length: 64 }, (_, i) => (i * 73 + seed) & 255));
    const encoded = scramble(input, seed), decoded = Buffer.from(encoded);
    let register = seed;
    for (let i = 3; i < encoded.length; i++) {
      decoded[i] = 0;
      for (let bit = 7; bit >= 0; bit--) {
        const wire = (encoded[i] >> bit) & 1;
        const plain = wire ^ ((register >> 4) & 1) ^ ((register >> 7) & 1);
        decoded[i] |= plain << bit;
        register = (register * 2 + wire * 2) % 256;
      }
    }
    assert.deepEqual(decoded, input);
    assert.deepEqual(encoded.subarray(0, 3), input.subarray(0, 3));
    assert.deepEqual(scramble(input, seed), encoded); // per-packet reset
  }
});

test('comprimento do report vem do descritor real, incluindo ID', () => {
  const descriptor = n => Buffer.from([0x85, 1, 0x75, 8, 0x95, n, 0x91, 2]);
  assert.equal(outputReportBytes(descriptor(63)), 64);
  assert.equal(outputReportBytes(descriptor(64)), 65);
  assert.throws(() => outputReportBytes(descriptor(62)));
  assert.throws(() => outputReportBytes(Buffer.from([0x75])));
  assert.throws(() => outputReportBytes(Buffer.from([0xb4])));
  assert.equal(outputReportBytes(Buffer.from([0x85,1,0x75,8,0x95,32,0x91,2,0x91,2])), 65);
});

test('seleção de CPU evita GPU e sensores ambíguos', () => {
  const sensor = (chip, label) => ({ chip, label, kind: 'temperature' });
  const cpu = sensor('k10temp', 'Tdie');
  assert.equal(chooseTemperature([sensor('amdgpu', 'edge'), sensor('k10temp', 'Tctl'), cpu]), cpu);
  assert.throws(() => chooseTemperature([sensor('amdgpu', 'edge')]));
  assert.throws(() => chooseTemperature([sensor('coretemp', 'Package id 0'), sensor('coretemp', 'Package id 1')]));
});

test('leituras sysfs: miligraus, truncamento, valor inválido e desconexão', () => {
  const root = fs.mkdtempSync(path.join(os.tmpdir(), 'kalkan-test-'));
  const sensor = path.join(root, 'temp1_input');
  try {
    fs.writeFileSync(sensor, '45678\n'); assert.equal(readValue(sensor, 'temperature'), 45);
    fs.writeFileSync(sensor, '1200\n'); assert.equal(readValue(sensor, 'fan'), 1200);
    for (const value of ['', 'garbage', '999999', '-1000']) {
      fs.writeFileSync(sensor, value); assert.throws(() => readValue(sensor, 'temperature'));
    }
    assert.deepEqual(devices(path.join(root, 'absent')), []);
    fs.unlinkSync(sensor); assert.throws(() => readValue(sensor, 'temperature'));
  } finally { fs.rmSync(root, { recursive: true, force: true }); }
});
