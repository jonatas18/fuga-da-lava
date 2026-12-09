// Rodapé: o link da página atual não recarrega a página.
// Em vez disso, rola a página para o topo gradualmente.
// Na página principal, o link "Teste de velocidade" rola para o topo.
(function(){
  try{
    function norm(p){
      p = (p || "").replace(/\/index\.html$/, "/");
      if (p === "") p = "/";
      return p;
    }
    var here = norm(window.location.pathname);
    var links = document.querySelectorAll(".foot nav a");
    links.forEach(function(a){
      var href = a.getAttribute("href");
      if (!href || href.charAt(0) !== "/") return;
      if (norm(href) === here) {
        a.addEventListener("click", function(e){
          e.preventDefault();
          window.scrollTo({top: 0, behavior: "smooth"});
        });
      }
    });
  }catch(e){}
})();

// Ao abrir uma página pelo rodapé (ou por qualquer link), ela começa no topo,
// e não na última rolagem. O navegador não restaura a rolagem anterior.
(function(){
  try{
    if ("scrollRestoration" in history) history.scrollRestoration = "manual";
  }catch(e){}
  function toTop(){
    try{
      if (!window.location.hash) window.scrollTo({top: 0, left: 0, behavior: "instant"});
    }catch(e){}
  }
  toTop();
  if (document.readyState === "complete") {
    toTop();
  } else {
    window.addEventListener("load", toTop);
  }
})();
