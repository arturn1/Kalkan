# Orientações para trabalhar neste repositório

- Leia `CONTINUITY.md` antes de continuar a implementação e `LINUX_TESTING.md` antes de testar hardware.
- O objetivo atual é validar a exibição de temperatura no Linux. Não expandir para firmware, bomba, RGB ou controle de ventoinhas sem solicitação.
- Preserve a distinção entre evidência estática, testes simulados e comportamento confirmado no hardware. Não declarar compatibilidade Linux comprovada apenas porque os testes passam.
- Não versionar executáveis/DLLs proprietários, node_modules, arquivos de transferência ou logs locais brutos. Identidades dos binários já estão documentadas.
- Testes: `node --test kalkan-linux/test/protocol.test.mjs`, a partir da raiz. Execução: `node kalkan-linux/src/cli.mjs --help`. Não é preciso instalar dependências para o driver.
- A análise PE em `.analysis/` é auxiliar e não deve ser executada como etapa normal de uso Linux.
- Use diagnósticos `devices` e `sensors` antes de escrever no dispositivo. Não alterar VID/PID para atingir um periférico arbitrário.
- Alterações de protocolo exigem evidência e testes relevantes. Preserve timeout, validação de resposta, intervalo mínimo e fechamento do descritor.
- Registre novas descobertas, ambiente de testes e pendências em `CONTINUITY.md` e na documentação de evidências. Documentação do usuário em português.
