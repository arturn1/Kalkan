# Roteiro de teste no Linux

Execute a partir da raiz do repositório. O driver precisa de Node.js >=20. Se não estiver instalado, informe a distribuição para escolher o procedimento de instalação apropriado.

## 1. Registrar ambiente e validar software (sem USB)

```sh
mkdir -p test-results
git rev-parse HEAD > test-results/commit.txt
cat /etc/os-release > test-results/os-release.txt
uname -a > test-results/kernel.txt
node --version > test-results/node.txt
node --test kalkan-linux/test/protocol.test.mjs > test-results/tests.txt 2>&1
cat test-results/tests.txt
```

Resultado esperado: seis testes passam. Se falharem, interrompa o roteiro e investigue antes da escrita USB.

Anote também o modelo comercial exato do watercooler, a CPU e se o visor funcionava com o software Windows. Não é necessário informar número de série.

## 2. Identificar USB e sensores (somente leitura)

```sh
node kalkan-linux/src/cli.mjs devices > test-results/devices.json
node kalkan-linux/src/cli.mjs sensors > test-results/sensors.json
cat test-results/devices.json
cat test-results/sensors.json
```

Deve aparecer um dispositivo `0416:1100`, com caminho `/dev/hidrawN`, `bytes` e sem `error`. Lista vazia significa que o dispositivo não foi encontrado por esse identificador. Não contorne a checagem usando outro VID/PID.

Escolha o sensor correto da CPU. Por exemplo, `coretemp` com rótulo `Package id 0`, ou `k10temp` com `Tdie`/`Tctl`. Não escolha um sensor GPU/NVMe por engano. Valores `raw` de temperatura estão em miligraus Celsius.

## 3. Aplicar permissão udev

```sh
sudo install -m 644 kalkan-linux/udev/70-kalkan.rules /etc/udev/rules.d/70-kalkan.rules
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=hidraw
```

A regra é para usuário da sessão gráfica local. Veja as [instruções de permissão](kalkan-linux/README.md) se persistir `EACCES` ou se estiver acessando via SSH.

## 4. Uma atualização no visor

Substitua os dois caminhos abaixo pelos valores reais do diagnóstico:

```sh
node kalkan-linux/src/cli.mjs run \
  --device /dev/hidrawN \
  --temp-path /sys/class/hwmon/hwmonN/temp1_input \
  --once --verbose > test-results/once.txt 2>&1
cat test-results/once.txt
```

Confirme visualmente se a temperatura apareceu corretamente no visor. Registre o valor exibido e o enviado. Se houver timeout, descritor incompatível ou valor incorreto, preserve os resultados e pare antes do teste contínuo.

Para investigar o descritor, substitua `hidrawN` pelo dispositivo selecionado:

```sh
od -An -tx1 /sys/class/hidraw/hidrawN/device/report_descriptor > test-results/report-descriptor.hex
```

O nome `hidrawN` acima é um marcador, não um nome literal de dispositivo.

## 5. Atualização contínua

```sh
node kalkan-linux/src/cli.mjs run \
  --device /dev/hidrawN \
  --temp-path /sys/class/hwmon/hwmonN/temp1_input \
  --interval 1000
```

Observe por alguns minutos e encerre com Ctrl+C. Verifique se o visor acompanha mudanças naturais de temperatura. O campo RPM será zero, a menos que você informe `--fan-path` com um sensor real. Não precisa gerar carga artificial para este primeiro teste.

## Resultado a trazer para a próxima sessão

```text
Modelo do watercooler:
CPU:
Distribuição / kernel:
Versão do Node:
Commit testado:
Dispositivo hidraw / tamanho do report:
Sensor escolhido:
Testes de software: passaram / falharam
Handshake: respondeu / timeout / erro
Temperatura enviada / vista no visor:
Atualização contínua: duração e resultado
Erros observados:
```

Os arquivos em `test-results/` são ignorados pelo Git. Compartilhe os resultados na próxima sessão; registre no histórico somente conclusões e evidências selecionadas, após revisar os dados locais.
