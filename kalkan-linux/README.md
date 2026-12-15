# Kalkan Linux — protótipo experimental

Atualiza o visor do watercooler USB **0416:1100** com temperatura e rotação lidas do Linux. Implementação independente em JavaScript, sem dependências npm em execução. Requer Node.js 20 ou superior e acesso a `hidraw` e `hwmon`.

**Estado:** protocolo reconstruído por análise estática da instalação Windows Kalkan PC SmartMonitor DZ V1.2. Ainda não validado no visor físico em Linux. O modelo comercial exato e a distribuição do usuário ainda precisam ser confirmados. Não é um produto oficial da Kalkan.

## Primeiro teste

No terminal Linux, dentro desta pasta:

```sh
node --version
node src/cli.mjs devices
node src/cli.mjs sensors
```

O primeiro comando de diagnóstico lista somente dispositivos `0416:1100`, o caminho `/dev/hidrawN` e o tamanho de saída declarado pelo descritor HID. O segundo lista sensores disponíveis. Esses comandos não enviam dados USB.

Para permitir acesso ao usuário da sessão gráfica local:

```sh
sudo install -m 644 udev/70-kalkan.rules /etc/udev/rules.d/70-kalkan.rules
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=hidraw
```

Se a permissão não for aplicada, encerre e inicie a sessão ou reinicie o computador. A regra usa `uaccess`; instalações sem sessão local gerenciada por logind podem precisar de uma regra de grupo própria. Ela não concede acesso global a todos os dispositivos HID.

Teste uma atualização, escolhendo o caminho real mostrado por `sensors`:

```sh
node src/cli.mjs run --temp-path /sys/class/hwmon/hwmon2/temp1_input --once --verbose
```

O caminho acima é um exemplo e precisa ser substituído. Compare o valor informado no terminal com o visor. Guarde TX/RX e a saída de `devices` se houver falha. O recebimento de uma resposta USB, sozinho, não confirma a atualização visual.

Para atualização contínua:

```sh
node src/cli.mjs run --temp-path /sys/class/hwmon/hwmon2/temp1_input --interval 1000
```

Sem `--temp-path`, seleciona automaticamente uma temperatura de CPU Intel/AMD inequívoca: Package, Tdie ou Tctl. Havendo múltiplos sensores candidatos, exige seleção explícita. Tctl pode conter offset em determinados processadores. Temperaturas são truncadas para graus Celsius inteiros. Os índices `hwmonN` podem mudar após reiniciar.

Opcionalmente, informe `--fan-path /sys/class/hwmon/hwmonN/fan1_input` para exibir uma rotação real. Sem essa opção, envia zero no campo de rotação. **Esse campo é informativo; não controla ventoinha ou bomba.** O campo de carga permanece zero, como no fluxo observado do programa Windows.

Use `--device /dev/hidrawN` se houver mais de um dispositivo correspondente. A ferramenta recusa dispositivos com outro VID/PID. Encerre com Ctrl+C. Falhas de sensor, desconexão e ausência de resposta encerram o processo com erro; ainda não há serviço automático ou reconexão. O visor pode manter a última leitura após encerrar o programa.

## Verificação sem hardware

```sh
npm test
node src/cli.mjs dry-run --temperature 45 --rpm 1200 --seed 90
```

Esses comandos também funcionam no Windows. `dry-run` não acessa USB e imprime pacotes para inspeção. Os testes cobrem layout, validação, handshake, codificação para 256 sementes, descritores e sensores simulados. Não substituem teste de integração em Linux.

## Limites desta primeira versão

- Interface por terminal; não inclui a interface Qt do Windows.
- Nenhum executável, DLL ou recurso gráfico proprietário é redistribuído.
- Implementa somente solicitação de chave e atualização do visor identificadas no binário analisado.
- O tamanho de escrita Linux é obtido do descritor HID para acomodar preenchimento que a HIDAPI do Windows pode aplicar.
- O significado da resposta de atualização ainda não foi decodificado; é registrada em modo verbose.
- Para compatibilidade com outras revisões, é necessário comparar o protocolo e testar o hardware.

As evidências e os pontos ainda pendentes estão em [REVERSE_ENGINEERING.md](REVERSE_ENGINEERING.md).
