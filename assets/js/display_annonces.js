const productContainer=document.getElementById("productcontainer"),productsPerPage=15,pagination=document.getElementById("pagination");let product_list="";function fetchProducts(){fetch("/products.php").then(t=>t.json()).then(t=>{generateProductHTML(t)}).catch(t=>{console.error("Error fetching products:",t)})}function generateProductHTML(t){productContainer.innerHTML="";let n=Math.ceil(t.length/15); pagination.innerHTML=createPagination(n,1),display_product(1,t),product_list=t,window.onload=function(){if(window.innerWidth<=768){var o;for(o=0;o<4;o++)(adsbygoogle=window.adsbygoogle||[]).push({})}}}function display_product(t, n) {
  const startIndex = (t - 1) * productsPerPage;
  const endIndex = startIndex + productsPerPage - 1;

  let productHTML = '';
  let adCounter = 0;
  let m = 1;

  for (let i = startIndex; i <= endIndex && i < n.length; i++) {
    const product = n[i];
    const productHTMLSnippet = generateSingleProductHTML(product);

    productHTML += productHTMLSnippet;

    if (m % 3 === 0 && adCounter < 4 && window.innerWidth <= 768) {
      productHTML += generateAdHTML();
      adCounter++;
    }
    m++;
  }

  productContainer.innerHTML = productHTML;
  displayCurrencySymbol();
  formatPriceElements();
}
function generateSingleProductHTML(t){let{id:n,image1:e,prix:c,chambre:i,sallebain:r,adresse:a,typeplan:s,pays:o,typeBien:d}=t;return`<a rel="nofollow" href="/annoncesn.php?id=${n}" class="productlink"><div class="product" id="${n}" data-status="${s}" value="${o}"><div class="image"><img src="${e}" alt=""></div><div class="productel"><div class="prix"><span class="valeurprice">${c}</span><span class="currency" style="font-size:14px"></span></div><div class="chambre"><span>${i} ch | ${r} sdb | ${d}</span></div><div class="location"><span>${a}</span></div></div></div></a>`}function switch_page(t,n){createPagination(t,n),display_product(n,product_list),window.scrollTo(0,0);if(window.innerWidth<=768){var o;for(o=0;o<4;o++)(adsbygoogle=window.adsbygoogle||[]).push({})}}function generateAdHTML(){return`
    <div class="ad-container-mobile" style="width:100%;">
      <!-- annonce display 1 -->
      <ins class="adsbygoogle"
           style="display:block"
           data-ad-client="ca-pub-9025639858611853"
           data-ad-slot="1686969570"
           data-ad-format="auto"
           data-full-width-responsive="true"></ins>
    </div>

  `}function createPagination(a,i){let e="<ul>",n,l=i-1,t=i+1;if(i>1&&(e+='<li class="page-item previous no"><a rel="nofollow" onclick="switch_page('+a+', '+(i-1)+')">&lt;</a></li>'),a<6)for(let c=1;c<=a;c++)e+='<li class="'+(n=i==c?"active":"no")+'"><a rel="nofollow" onclick="switch_page('+a+', '+c+')">'+c+"</a></li>";else{i>2&&(e+='<li class="no page-item"><a rel="nofollow" onclick="switch_page('+a+', 1)">1</a></li>',i>3&&(e+='<li class="out-of-range"><a rel="nofollow" onclick="switch_page('+a+','+(i-2)+')">...</a></li>')),1===i?t+=2:2===i&&(t+=1),i===a?l-=2:i===a-1&&(l-=1);for(let o=l;o<=t;o++)0===o&&(o+=1),!(o>a)&&(e+='<li class="page-item '+(n=i==o?"active":"no")+'"><a rel="nofollow" onclick="switch_page('+a+', '+o+')">'+o+"</a></li>");i<a-1&&(i<a-2&&(e+='<li class="out-of-range"><a rel="nofollow" onclick="switch_page('+a+','+(i+2)+')">...</a></li>'),e+='<li class="page-item no"><a rel="nofollow" onclick="switch_page('+a+', '+a+')">'+a+"</a></li>")}return i<a&&(e+='<li class="page-item next no"><a rel="nofollow" onclick="switch_page('+a+', '+(i+1)+')">&gt;</a></li>'),e+="</ul>",document.getElementById("pagination").innerHTML=e,e}function displayCurrencySymbol(){let e=document.querySelectorAll(".product");e.forEach(e=>{let t=e.querySelector(".currency"),r=e.getAttribute("value");t.textContent="mauritanie"===r?"MRU":"XOF"})}function formatPriceElements(){document.querySelectorAll(".valeurprice").forEach(e=>{let t=parseInt(e.textContent);e.textContent=t.toString().replace(/\B(?=(\d{3})+(?!\d))/g," ")})}fetchProducts();