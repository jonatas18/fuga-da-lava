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
