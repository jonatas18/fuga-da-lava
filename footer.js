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

// Tudo que precisa ser carregado aparece gradualmente (fade-in):
// a página inteira ao abrir, e cada bloco carregado do Firebase
// (histórico, indicadores da avaliação, ranking e estatísticas)
// na primeira vez que o conteúdo chega. Atualizações depois disso
// não repetem a animação.
(function(){
  try{
    var st=document.createElement("style");
    st.textContent="@keyframes fadeIn{from{opacity:0;transform:translateY(6px)}to{opacity:1;transform:translateY(0)}}.fade-load{animation:fadeIn .7s ease both}";
    document.head.appendChild(st);
    function fade(el){
      if(!el||el.__faded)return;
      el.__faded=true;
      el.classList.add("fade-load");
      // O fill "both" da animação deixa o transform:translateY(0) aplicado
      // para sempre; qualquer transform (mesmo 0) faz o elemento virar o
      // bloco de contenção dos descendentes position:fixed, o que quebra a
      // centralização de modais dentro dele. Remove a classe quando a
      // animação termina: o estado natural (opacidade 1, sem transform) é
      // idêntico ao estado final da animação, então nada muda no visual.
      el.addEventListener("animationend",function h(){
        el.removeEventListener("animationend",h);
        el.classList.remove("fade-load");
      });
    }
    function fadeMain(){
      var m=document.querySelector("main");
      if(m)fade(m);
    }
    if(document.readyState==="loading"){
      document.addEventListener("DOMContentLoaded",fadeMain);
    }else{
      fadeMain();
    }
    var sels=["#hist","#dist","#aspavg","#rankTable","#stats"];
    var done={};
    function check(){
      var allDone=true;
      for(var i=0;i<sels.length;i++){
        var sel=sels[i];
        if(done[sel])continue;
        var el=document.querySelector(sel);
        if(!el){allDone=false;continue;}
        var has=false;
        if(el.children&&el.children.length>0)has=true;
        else if(el.textContent&&el.textContent.trim()!==""&&el.textContent.trim()!=="–"&&el.textContent.indexOf("Carregando")<0)has=true;
        if(has){fade(el);done[sel]=true;}
        else{allDone=false;}
      }
      return allDone;
    }
    if(check())return;
    if(!("MutationObserver" in window))return;
    var obs=new MutationObserver(function(){
      if(check()){try{obs.disconnect();}catch(e){}}
    });
    obs.observe(document.body,{childList:true,subtree:true,characterData:true});
    setTimeout(function(){try{obs.disconnect();}catch(e){}},60000);
  }catch(e){}
})();

