<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:s="http://www.sitemaps.org/schemas/sitemap/0.9">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>
<xsl:template match="/">
<html lang="pt-BR">
<head>
<meta charset="utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1"/>
<title>Mapa do site — jonatasnapivosk.com.br</title>
<link rel="icon" href="/assets/icons/icon-192.png"/>
<style>
:root{color-scheme:dark}
*{box-sizing:border-box}
body{margin:0;background:#080d14;color:#e6edf5;font-family:system-ui,-apple-system,"Segoe UI",Roboto,Arial,sans-serif;line-height:1.5}
main{max-width:900px;margin:0 auto;padding:20px 16px 40px}
a{color:#38bdf8;text-decoration:none}
a:hover{text-decoration:underline}
.back{font-size:.9rem}
header{display:flex;gap:16px;align-items:flex-start;background:#0f1722;border:1px solid #1f2d3d;border-radius:14px;padding:18px;margin:14px 0}
header img{width:64px;height:64px;border-radius:14px;flex:0 0 64px}
header h1{margin:0;font-size:1.5rem;letter-spacing:-.01em}
header .site{color:#38bdf8;font-weight:600;margin:2px 0 6px}
header p.desc{margin:0;color:#7d91a6}
.count{color:#7d91a6;font-size:.9rem}
table{width:100%;border-collapse:collapse;background:#0f1722;border:1px solid #1f2d3d;border-radius:14px;overflow:hidden}
th,td{text-align:left;padding:12px 14px;border-bottom:1px solid #1f2d3d;vertical-align:top}
th{color:#7d91a6;font-size:.8rem;text-transform:uppercase;letter-spacing:.04em}
tr:last-child td{border-bottom:0}
td.nome{font-weight:700;white-space:nowrap}
td a{word-break:break-all}
footer{color:#7d91a6;font-size:.85rem;margin-top:16px}
@media (max-width:600px){
header{padding:14px}
header img{width:48px;height:48px;flex-basis:48px}
header h1{font-size:1.25rem}
table,thead,tbody,tr,td{display:block}
thead{display:none}
table{border:0;background:none}
tr{background:#0f1722;border:1px solid #1f2d3d;border-radius:12px;margin-bottom:10px;padding:10px 12px}
td{border:0;padding:2px 0}
td.nome{font-size:1rem}
}
</style>
</head>
<body>
<main>
<a class="back" href="/">← Voltar ao teste</a>
<header>
<img src="/assets/icons/icon-192.png" alt="Ícone do site" width="64" height="64"/>
<div>
<h1>Teste de Velocidade</h1>
<div class="site">jonatasnapivosk.com.br</div>
<p class="desc">Teste de velocidade da internet grátis: meça ping, download e upload, veja a qualidade da conexão e o resumo do teste.</p>
</div>
</header>
<p class="count">Mapa do site — <xsl:value-of select="count(s:urlset/s:url)"/> páginas</p>
<table>
<thead><tr><th>Página</th><th>Descrição</th><th>Endereço</th></tr></thead>
<tbody>
<xsl:for-each select="s:urlset/s:url">
<tr>
<td class="nome"><xsl:call-template name="nome"><xsl:with-param name="loc" select="s:loc"/></xsl:call-template></td>
<td><xsl:call-template name="desc"><xsl:with-param name="loc" select="s:loc"/></xsl:call-template></td>
<td><a href="{s:loc}"><xsl:value-of select="s:loc"/></a></td>
</tr>
</xsl:for-each>
</tbody>
</table>
<footer>Este é o arquivo sitemap.xml, usado pelos buscadores para encontrar as páginas do site.</footer>
</main>
</body>
</html>
</xsl:template>
<xsl:template name="nome">
<xsl:param name="loc"/>
<xsl:choose>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/'">Teste de velocidade da internet</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/provedores/'">Provedores</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/medicoes/'">Medições</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/estatisticas/'">Estatísticas</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/metodologia/'">Metodologia</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/servidores/'">Servidores</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/sobre/'">Sobre</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/suporte/'">Suporte</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/avaliacao/'">Avalie o site</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/termos-de-uso/'">Termos de Uso</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/politica-de-privacidade/'">Política de Privacidade</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/politica-de-cookies/'">Política de Cookies</xsl:when>
<xsl:otherwise><xsl:value-of select="$loc"/></xsl:otherwise>
</xsl:choose>
</xsl:template>
<xsl:template name="desc">
<xsl:param name="loc"/>
<xsl:choose>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/'">Teste de velocidade da internet grátis: meça ping, download e upload, veja a qualidade da conexão e o resumo do teste.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/provedores/'">Comparativo de provedores de internet com base nas medições reais feitas no site: download, upload, ping, jitter e ranking transparente.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/medicoes/'">Histórico de medições de velocidade já feitas no site, em tempo real.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/estatisticas/'">Estatísticas gerais da plataforma: total de medições, médias de download, upload e ping, operadoras, países e evolução diária, tudo com dados reais.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/metodologia/'">Como medimos a velocidade da internet, calculamos as médias e classificamos as operadoras: método do teste, critérios do ranking e limites dos dados.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/servidores/'">Os servidores que medem a sua conexão: Cloudflare e Measurement Lab (M-Lab), como o servidor é escolhido e o que cada um mede.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/sobre/'">Sobre o jonatasnapivosk.com.br: uma plataforma independente de medição de velocidade de internet, comparação de provedores e pesquisa de redes.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/suporte/'">Central de suporte do teste de velocidade: perguntas frequentes e como falar conosco.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/avaliacao/'">Avalie o teste de velocidade em 4 itens (Velocidade, Design, Facilidade de uso e Conteúdo) e veja a soma total das avaliações.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/termos-de-uso/'">Regras para utilizar o teste de velocidade da internet.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/politica-de-privacidade/'">Como tratamos as informações quando você usa o teste de velocidade.</xsl:when>
<xsl:when test="$loc='https://jonatasnapivosk.com.br/politica-de-cookies/'">Como usamos cookies e armazenamento local neste site.</xsl:when>
<xsl:otherwise>—</xsl:otherwise>
</xsl:choose>
</xsl:template>
</xsl:stylesheet>
