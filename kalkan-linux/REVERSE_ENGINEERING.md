# Evidências da reconstrução

## Identidade e escopo

Entrada fornecida: `Kalkan PC SmartMonitor (Linha Alpha) V1.2.exe`, 36.060.736 bytes, SHA-256 `61a241988da69bb36fd2a75e22a38277454e87d84bf55d8efb573c38b1e314b4`. Contém assinatura textual Inno Setup 6.1.0. REA confirmou PE x86 sem metadados CLI (.NET), evidência `ev_4fc9ad35ed1591cdca60f3008ca69499b0b0a245ef999cf5d657d4edc23a1993`.

Foi localizada a instalação correspondente pelo registro de desinstalação do Windows, em `C:/Program Files (x86)/Kalkan PC SmartMonitor DZ V1.2`. Executável analisado: `Kalkan PC SmartMonitor DZ V1.2.exe`, 20.309.952 bytes, SHA-256 `bacda52c244b23a383d375a91749803ef2b78e64c90f83a11f58e2d28de60f4d`. REA identificou PE x86_64. **Não foi extraído o instalador original: a igualdade entre seu conteúdo e esta instalação não foi comprovada.** Os resultados de protocolo referem-se especificamente ao hash da instalação.

O diretório contém Qt 6, HIDAPI e script Inno Setup com identificação `VTF_Kalkan_HID_20251210`. Isso é evidência de empacotamento, não prova de autoria ou autenticidade.

REA não tinha provedor nativo configurado. A análise de instruções foi feita separadamente com iced-x86 via WebAssembly, analisando bytes PE, importações e limites de funções da seção `.pdata`. O script auxiliar está em [inspect.cjs](../.analysis/inspect.cjs); as listagens relevantes estão em [evidence/](evidence/). Elas são desassemblagens, não código-fonte recuperado. Nenhum programa do fornecedor foi executado nesta investigação.

## Protocolo observado nas instruções

Endereços virtuais com base de imagem `0x140000000`:

| Função | Endereço | Evidência e conclusão |
|---|---|---|
| Abrir transporte | `0x140002cf0` | Constantes VID `0x0416`, PID `0x1100`; solicita chave e aceita marcador E3 na posição 0 ou 1 |
| Solicitar chave | `0x140002740` | Array de 64 bytes: `01 81 E3`, seguido de zeros |
| Montar atualização | `0x140002800` | Array de 64 bytes: `01 86 E0 frame temp rpm_hi rpm_lo load`, seguido de zeros; contador de 8 bits incrementado |
| Codificar | `0x140002a20` | Preserva 3 primeiros bytes; codifica os demais bit a bit, com chave de 8 bits reiniciada por pacote |
| Fluxo de atualização | `0x140008030` | Monta, codifica com chave armazenada, escreve e lê resposta; carga passada como zero |
| Escrita | `0x140002260`, `0x1400023e0` | Encaminha buffer e tamanho a HIDAPI, sem inserir byte adicional antes do report ID |
| Leitura | `0x1400020c0` | Chama leitura de até 65 bytes com timeout de 2.000 ms |

Para cada bit, do mais significativo ao menos significativo, a codificação equivale a:

```text
wire = plain XOR ((state >> 4) AND 1) XOR ((state >> 7) AND 1)
state = ((state << 1) + (wire << 1)) AND 255
```

Essa equivalência deriva dos shifts e somas de operandos de 8 bits em `0x140002ac0..0x140002b42`. A implementação conserva a forma aritmética das instruções; os testes usam a inversa em bits como verificação independente. Ainda não há vetor capturado do hardware para comparação.

O registro USB do Windows contém uma entrada `VID_0416&PID_1100&REV_5008`. Entradas do registro podem ser históricas; isso não comprova presença atual nem identifica sozinho o modelo comercial.

## Decisões da implementação Linux

Usa `hidraw` diretamente para evitar dependências nativas e lê `hwmon` para substituir a coleta de sensores do Windows. Apenas dois comandos observados são implementados. O tamanho do report é derivado do descritor antes de escrever; preenchimento adicional é zero. A operação recusa handshake inválido e exige seleção quando há ambiguidade. Não envia ajustes de firmware, bomba ou ventilação.

## Situação das perguntas

- Transporte e identificador USB: **respondido para o binário instalado**.
- Formato de solicitação de chave e atualização: **respondido por análise estática**.
- Algoritmo de codificação: **reconstruído e testado em software**.
- Aquisição de temperatura Linux: **implementada com sysfs; testada com arquivos simulados**.
- Equivalência entre instalador anexo e instalação: **não comprovada**.
- Modelo exato, distribuição, descritor real e compatibilidade física: **pendentes**.
- Conteúdo semântico da resposta de atualização: **pendente**.
- Funcionamento contínuo e retomada após suspensão no Linux: **não testados**.

Próxima validação: executar `devices` e `sensors` no Linux, aplicar acesso udev, executar `run --once --verbose` e comparar fisicamente o visor com a leitura enviada. Não considerar a compatibilidade confirmada antes dessa etapa.
