const productContainer=document.getElementById("productcontainer"),productsPerPage=15,pagination=document.getElementById("pagination");let product_data="";function fetchProductsbycountry(){fetch(`/annonce/products.php?pays=${document.getElementById("country").value}`).then(e=>e.json()).then(e=>{generateProductHTML(e)}).catch(e=>{console.error("Error fetching products:",e)})}function generateProductHTML(e){productContainer.innerHTML="";let a=Math.ceil(e.length/15);display_product(1,e),pagination.innerHTML=createPagination(a,1),product_data=e;window.onload=function(){if(window.innerWidth<=500){var o;for(o=0;o<4;o++)(adsbygoogle=window.adsbygoogle||[]).push({})}}}function display_product(a,e){let s=(a-1)*productsPerPage,n=s+productsPerPage-1,i="",t=0,d=1;for(let l=s;l<=n&&l<e.length;l++){let c=e[l],r=generateSingleProductHTML(c);i+=r,d%3==0&&t<4&&window.innerWidth<=500&&(i+=generateAdHTML(),t++),d++}productContainer.innerHTML=i,displayCurrencySymbol(),formatPriceElements()}function generateSingleProductHTML(a){let{id:e,image1:s,prix:n,chambre:i,sallebain:t,adresse:d,typeplan:l,pays:c,typeBien:r}=a;return`
    <a href="/annoncesn.php?id=${e}">
    <div class="product" data-status="${l}" value="${c}">
      <div class="image">
        <img src="${s}" alt="">
      </div>
      <div class="productel">
        <div class="prix">
            <span class="valeurprice">${n}</span>
            <span class="currency" style="font-size:14px"></span>
        </div>
        <div class="chambre">
            <span>${i} ch | ${t} sdb | ${r}</span>
        </div>
        <div class="location">
            <span>${d}</span>
        </div>
      </div>
    </div>
  </a>
    `}function generateAdHTML(){return`
<div class="ad-container-mobile" style="width:100%;margin-bottom:10px">
      <!-- annonce display 1 -->
      <ins class="adsbygoogle"
           style="display:block"
           data-ad-client="ca-pub-9025639858611853"
           data-ad-slot="1686969570"
           data-ad-format="auto"
           data-full-width-responsive="true"></ins>
    </div>

  `}function Page_change(e,a){createPagination(e,a),display_product(a,product_data),window.scrollTo(0,0);if(window.innerWidth<=500){var o;for(o=0;o<4;o++)(adsbygoogle=window.adsbygoogle||[]).push({})}}function createPagination(e,a){let t="<ul>",n,o=a-1,l=a+1;if(a>1&&(t+='<li class="page-item previous no"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages, '+(a-1)+')">&lt;</a></li>'),e<6)for(let c=1;c<=e;c++)t+='<li class="'+(n=a==c?"active":"no")+'"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages, '+c+')">'+c+"</a></li>";else{a>2&&(t+='<li class="no page-item"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages, 1)">1</a></li>',a>3&&(t+='<li class="out-of-range"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages,'+(a-2)+')">...</a></li>')),1===a?l+=2:2===a&&(l+=1),a===e?o-=2:a===e-1&&(o-=1);for(let i=o;i<=l;i++)0===i&&(i+=1),!(i>e)&&(t+='<li class="page-item '+(n=a==i?"active":"no")+'"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages, '+i+')">'+i+"</a></li>");a<e-1&&(a<e-2&&(t+='<li class="out-of-range"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages,'+(a+2)+')">...</a></li>'),t+='<li class="page-item no"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages, pages)">'+e+"</a></li>")}return a<e&&(t+='<li class="page-item next no"><a href="javascript:void(0);" rel="nofollow" onclick="Page_change(pages, '+(a+1)+')">&gt;</a></li>'),t+="</ul>",document.getElementById("pagination").innerHTML=t,t}function displayCurrencySymbol(){let e=document.getElementsByClassName("product");for(let a=0;a<e.length;a++){let t=e[a],n=t.querySelector(".currency");n&&(n.textContent="XOF")}}function formatPriceElements(){let e=document.querySelectorAll(".valeurprice");e.forEach(e=>{let a=parseInt(e.textContent),t=a.toString().replace(/\B(?=(\d{3})+(?!\d))/g," ");e.textContent=t})}fetchProductsbycountry();