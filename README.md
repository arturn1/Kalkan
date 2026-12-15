# Kalkan Linux

Driver experimental para exibir temperatura e RPM no watercooler Kalkan Alpha USB `0416:1100`. Interface por terminal, Node.js >=20, sem dependências de execução. Não é software oficial do fabricante.

**Estado em 15/12/2026:** protocolo reconstruído do executável Windows instalado; seis testes de software passaram no Windows. Nenhum teste no hardware em Linux foi realizado. A próxima etapa é validar o visor no computador do usuário.

## Retomar o projeto

1. Leia [CONTINUITY.md](CONTINUITY.md) para contexto, pendências e critérios de validação.
2. Siga [LINUX_TESTING.md](LINUX_TESTING.md) para testar e coletar os resultados.
3. Consulte [as instruções completas](kalkan-linux/README.md) e [as evidências do protocolo](kalkan-linux/REVERSE_ENGINEERING.md).

```sh
cd kalkan-linux
node --version
npm test
node src/cli.mjs devices
node src/cli.mjs sensors
```

Não é necessário `npm install` para executar ou testar o driver. O desassemblador de desenvolvimento tem dependências separadas em [.analysis/](.analysis/).

## Estrutura

- [kalkan-linux/src/](kalkan-linux/src/): protocolo, acesso Linux e CLI.
- [kalkan-linux/test/](kalkan-linux/test/): testes de protocolo e sensores simulados.
- [kalkan-linux/udev/](kalkan-linux/udev/): permissão de acesso USB para sessão local.
- [kalkan-linux/evidence/](kalkan-linux/evidence/): desassemblagens das funções relevantes.
- [.analysis/inspect.cjs](.analysis/inspect.cjs): ferramenta auxiliar de análise PE.

O instalador original, DLLs, dependências baixadas e arquivos ZIP ficam fora do Git. Os hashes dos binários analisados estão documentados nas evidências. Não há remoto configurado por padrão.

## Transferir para outro computador sem hospedagem

O arquivo `kalkan-linux.bundle`, quando fornecido junto ao projeto, contém o histórico Git:

```sh
git clone /caminho/kalkan-linux.bundle kalkan
cd kalkan
```

O remoto `origin` criado dessa forma aponta para o arquivo bundle, não para um servidor. Para sincronizar futuramente com uma hospedagem Git, configure a URL escolhida. Também é possível copiar toda a pasta do projeto, incluindo `.git`.
