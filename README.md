# site-cea

Site estático, sem PHP. O layout é montado a partir de `cabecalho.html`, `rodape.html` e dos fragmentos de conteúdo em `src/`.

Para regenerar as páginas:

```sh
./build.sh
```

O script gera as páginas principais (`index.html`, `consultas.html`, `projetos.html`, `publicacoes.html`, `administracao.html`, `contato.html`), as páginas anuais (`consultas-AAAA.html`, `projetos-AAAA.html`) e as páginas de biblioteca (`bibliotecaconsulta.html`, `bibliotecaprojeto.html`).
