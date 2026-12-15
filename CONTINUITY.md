# Contexto para continuidade

## Objetivo do usuário

Usar no Linux o visor de temperatura de um watercooler Kalkan que atualmente funciona com um aplicativo Windows não oficial. O usuário vai iniciar Linux para os testes. Modelo exato, distribuição, versão do kernel e CPU ainda não foram informados.

## O que já foi feito

- Identificado o anexo como instalador Inno Setup, não o executável principal.
- Localizada instalação Windows Kalkan PC SmartMonitor DZ V1.2 e analisado seu executável x64 sem executá-lo.
- REA confirmou identidade/formato, mas não havia descompilador nativo configurado. A análise de instruções usou iced-x86 e o parser PE local.
- Recuperados VID/PID `0416:1100`, solicitação de chave, estrutura de atualização e codificação bit a bit.
- Criado driver de terminal em Node.js com `hidraw`, sensores `hwmon`, regra udev e modo sem USB (`dry-run`).
- Seis testes passaram no Windows com Node.js 24.21.0, incluindo todas as 256 sementes. Não há validação física nem teste de execução Linux registrado.

## Distinções que precisam ser preservadas

1. A instalação Windows foi analisada; o conteúdo do instalador anexo não foi extraído para comprovar equivalência. Os hashes são diferentes porque são artefatos distintos. Consulte [identidades e endereços](kalkan-linux/REVERSE_ENGINEERING.md).
2. As funções analisadas enviam temperatura e RPM para exibição. Não foi implementado controle de velocidade ou firmware.
3. O campo de carga é zero no fluxo observado e permanece zero nesta versão.
4. O código Windows monta 64 bytes incluindo report ID 1. No Linux, o tamanho real de saída é calculado do descritor HID e recebe preenchimento zero quando necessário. Esse comportamento precisa ser conferido no dispositivo.
5. O programa lê uma resposta após atualizar, mas seu conteúdo ainda não foi decodificado. Resposta USB não prova que o valor apareceu na tela.
6. O cálculo do estado do scrambler usa **soma**, não OR: `state = ((state << 1) + (wire << 1)) & 255`. Isso importa especialmente no primeiro bit com sementes ímpares.

## Próximos passos, em ordem

1. Registrar hardware e ambiente em [LINUX_TESTING.md](LINUX_TESTING.md).
2. Executar os testes e diagnósticos sem escrita USB.
3. Confirmar identificação, tamanho do report e permissões.
4. Escolher sensor CPU explícito e testar uma atualização com `--once --verbose`.
5. Comparar fisicamente a temperatura do visor com o terminal; guardar TX/RX e descritor para falhas.
6. Validar atualização contínua por alguns minutos e encerramento por Ctrl+C.
7. Só então avaliar reconexão, suspensão/retomada, identificação estável de sensores e serviço systemd.

## Limitações atuais

- Sem GUI, empacotamento de distribuição, autostart ou serviço.
- Sem reconexão automática; falhas encerram o processo.
- Sem sensor selecionado, só reconhece automaticamente chips CPU coretemp, k10temp e zenpower sem ambiguidade.
- Caminhos `hwmonN` e `hidrawN` podem mudar após reiniciar.
- Sem `--fan-path`, envia RPM zero; o visor pode manter a última temperatura após o processo terminar.
- Regra `uaccess` depende da sessão local; acesso por SSH pode exigir configuração de grupo específica.

## Reproduzir a análise estática (opcional)

O driver não depende das ferramentas de análise. Para analisar novamente o mesmo binário, obtenha legitimamente o arquivo com o hash documentado e instale o desassemblador:

```sh
npm ci --prefix .analysis --ignore-scripts
KALKAN_BINARY='/caminho/ao/programa.exe' node .analysis/inspect.cjs
KALKAN_BINARY='/caminho/ao/programa.exe' node .analysis/inspect.cjs dump 140002a20
```

Os endereços e o parser são específicos ao binário x64 analisado; não pressupor que se aplicam a outra versão. As listagens existentes permitem continuar o trabalho sem o executável proprietário.

## Instrução sugerida para a próxima sessão

> Leia README.md, CONTINUITY.md e LINUX_TESTING.md. Estamos no Linux para validar o protótipo Kalkan USB 0416:1100. Execute primeiro os testes e os diagnósticos somente de leitura; confirme sensor e dispositivo antes de testar uma atualização. Registre evidências e diferencie testes de software de confirmação visual no visor.
