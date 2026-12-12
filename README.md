# jonatasnapivosk.com.br

Site estático de teste de velocidade e análise estatística da qualidade da
internet. As páginas são HTML, CSS e JavaScript sem etapa de build; os dados
dinâmicos ficam no Firebase (Realtime Database e Auth).

## Estrutura

```text
.
├── index.html                  página principal (teste de velocidade)
├── en/                         versão em inglês das páginas
├── assets/
│   ├── css/loading.css         sistema global de carregamento
│   ├── js/
│   │   ├── loading.js          sistema global de carregamento
│   │   └── footer.js           rodapé, presença e estado do teste
│   ├── icons/                  ícones PNG do site e do PWA
│   └── wasm/
│       ├── pkg/                ligação JavaScript gerada pelo wasm-bindgen
│       └── velocidade_calc_b64.js
│                               módulo WebAssembly embutido em base64
├── src/wasm/                   código-fonte Rust do cálculo (não é página)
├── erros/                      manutenção e offline
├── manifest.json               manifesto do PWA
├── robots.txt
├── sitemap.xml
└── sitemap.xsl
```

As demais pastas da raiz são páginas públicas ou aliases antigos de
redirecionamento. As URLs públicas das páginas não devem mudar em
reorganizações internas.

## Hospedagem e Cloudflare

A publicação é feita no GitHub Pages, a partir da raiz do repositório. A
Cloudflare fica na frente apenas como DNS/proxy do domínio principal e do
`www`, incluindo cache e cabeçalhos de segurança. Não é Cloudflare Pages:
não há `public/`, `_redirects`, `_headers` nem Wrangler neste projeto.

Os aliases antigos (por exemplo, `/historico/`, `/operadoras/` e
`/velocidade/`) são páginas HTML pequenas com redirecionamento. Elas são o
mecanismo de redirect compatível com o GitHub Pages e devem ser mantidas
enquanto os endereços antigos precisarem funcionar.

## Fluxo de publicação

1. Alterar a fonte e gerar a cópia de staging.
2. Publicar somente no staging e conferir no aparelho.
3. Com aprovação, publicar em produção mostrando antes a página de
   manutenção como raiz.
4. Publicar a atualização real, incluindo a raiz verdadeira.
5. Confirmar que o site real voltou e nunca deixá-lo parado na manutenção.

A publicação usa o envio de arquivos de texto do conector do GitHub
(`push-files`), com manifesto de caminhos. Arquivos binários, como os PNGs
de `assets/icons/`, não são enviados por esse caminho; ao criar ou trocar um
ícone, ele precisa ser enviado por uma rota que aceite binários antes de as
referências novas irem para produção.

## SEO

Por decisão do projeto, o `sitemap.xml` lista somente a página principal em
português e a versão `/en/`. As páginas internas usam `noindex, follow` e
não entram no sitemap. O `robots.txt` aponta para o sitemap e não bloqueia
`/assets/`.

## WebAssembly

O código Rust fica em `src/wasm/`; o navegador usa somente os artefatos em
`assets/wasm/`. Para recompilar, com Rust e `wasm-pack` instalados:

```bash
cd src/wasm
wasm-pack build --release --target no-modules --out-dir ../../assets/wasm/pkg
```

Depois, embuta o arquivo `.wasm` gerado em base64 no formato esperado por
`assets/wasm/velocidade_calc_b64.js` e confira a inicialização na página
principal. Se o WASM não carregar, o site usa o cálculo equivalente em
JavaScript.

## Firebase

A configuração web do Firebase aparece nas páginas que leem ou gravam dados.
Ela identifica o projeto; a autorização real fica nas regras do Realtime
Database e no Firebase Auth. Não coloque chaves privadas, contas de serviço
ou segredos neste repositório.

Ao revisar a segurança, confira periodicamente:

- restrição da chave web por referenciador HTTP no Google Cloud Console;
- domínios autorizados do Firebase Auth;
- regras do Realtime Database, sem leitura ou escrita pública irrestrita
  fora dos nós intencionalmente públicos.
