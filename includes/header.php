<?php

// Function to get a cookie
function get_cookie($name) {
    if(isset($_COOKIE[$name])) {
        return $_COOKIE[$name];
    }
    return null;
}

// Retrieve country from session or cookie
if(isset($_SESSION['selected_country'])) {
    $selected_country = $_SESSION['selected_country'];
} else {
    $selected_country = get_cookie('selected_country');
}

?>
<header id=header>
<div class="logo-s f-c">
<div class=logo-c>
<a href=/ class="logo f-c">
<div><img src=/assets/icon/favicon-32x32.png alt=logo width=32 height=32></div>
<h1 class=logo-nm>Maison en Afrique</h1>
</a>
</div>
</div>
<div class=menu-toggle>
<i class="fas fa-bars"></i>
</div>
<div class="menu f-c">
<nav>
<ul class="menu-list menu-sub f-c">
<li class=dropdown>
<a class=drp-main href="/annonce/?typeplan=Acheter">Acheter un bien</a>
<i class="fa-solid fa-angle-down icn-drp"></i>
<div class=dropdown-content>
<ul class=drp-ct-lst>
<li><a href="/annonce/?typeplan=Acheter&typedebien=appartement">Appartements à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=villa">Villas à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=maison">Maisons à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=studio">Studios à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=penthouse">Penthouses à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=terrain">Terrains à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=bureau">Bureaux à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=commerce">Commerces à vendre</a></li>
<li><a href="/annonce/?typeplan=Acheter&typedebien=entrepot">Entrepôts à vendre</a></li>
</ul>
</div>
</li>
<li class=dropdown>
<a href="/annonce/?typeplan=Louer">Louer un bien</a>
<i class="fa-solid fa-angle-down icn-drp"></i>
<div class=dropdown-content>
<ul class=drp-ct-lst>
<li><a href="/annonce/?typeplan=Louer&typedebien=appartement">Appartements à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=villa">Villas à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=chambre">Chambres à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=maison">Maisons à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=studio">Studios à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=penthouse">Penthouses à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=terrain">Terrains à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=bureau">Bureaux à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=commerce">Commerces à louer</a></li>
<li><a href="/annonce/?typeplan=Louer&typedebien=entrepot">Entrepôts à louer</a></li>
</ul>
</div>
</li>
<li class=dropdown>
<a class=drp-main href=//agence.maisonenafrique.com rel="nofollow">Espace Pro - Agences</a>
<i class="fa-solid fa-angle-down icn-drp"></i>
<div class=dropdown-content>
<ul class=drp-ct-lst>
<li><a href=//agence.maisonenafrique.com rel="nofollow">Créer une agence</a></li>
<li><a href=//agence.maisonenafrique.com rel="nofollow">Gérer mon agence</a></li>
<li><a href=//agence.maisonenafrique.com rel="nofollow">Voir toutes les agences</a></li>
</ul>
</div>
</li>
<li class=dropdown>
<a class=drp-main href=https://explore.maisonenafrique.com rel="nofollow">Découvrir</a>
<i class="fa-solid fa-angle-down icn-drp"></i>
<div class=dropdown-content>
<ul class=drp-ct-lst>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Villes</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Attractions et Lieux</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Restaurants et Cafés</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Hôtels et Hébergements</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Centres Commerciaux</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Transports</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Événements Locaux</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Communautés</a></li>
<li><a href=https://explore.maisonenafrique.com rel="nofollow">Écoles et Universités</a></li>
</ul>
</div>
</li>
<li class=dropdown>
<a class=drp-main href=/compte/contact.php rel="nofollow">Notre expertise</a>
<i class="fa-solid fa-angle-down icn-drp"></i>
<div class=dropdown-content>
<ul class=drp-ct-lst>
<li><a href=/compte/contact.php?service=vente rel="nofollow">Confiez-nous la vente de votre bien</a></li>
<li><a href=/compte/contact.php?service=location rel="nofollow">Confiez-nous la location de votre bien</a></li>
<li><a href=/compte/contact.php?service=evaluation rel="nofollow">Évaluation gratuite de votre bien</a></li>
<li><a href=/compte/contact.php?service=conseils rel="nofollow">Conseils immobiliers personnalisés</a></li>
</ul>
</div>
</li>
</ul>
</nav>
<div class="menu-sub f-c cn-ctn">
<div><a href=/compte/publier-une-annonce.php class=pb-annonce-btn>Créer une annonce</a></div>
<?php

if (isset($_SESSION['user_id'])) {
    // User is connected
    echo '<div><a href="/compte/" rel=nofollow>Mon compte</a></div>';
} else {
    // User is not connected
    echo '<div><button onclick="toggleLoginContainer()">Connexion</button></div>';
}
?>
</div>
</div>
<div class=country-select>
<div class=selected-country>
<i class="fas fa-globe"></i>
<span class="slc-lbl">Pays</span>
</div>
<div class=dropdown-ctr-content>
<div class=dropdown-poption data-value=mauritania data-flag=mr data-name=Mauritanie>
<img class=h-ctr-flag src=/assets/web-img/flag/mr.svg alt="Drapeau de la Mauritanie"> <span>Mauritanie</span>
</div>
<div class=dropdown-poption data-value=senegal data-flag=sn data-name=Sénégal>
<img class=h-ctr-flag src=/assets/web-img/flag/sn.svg alt="Drapeau du Sénégal"> <span>Sénégal</span>
</div>
<div class=dropdown-poption data-value=congo data-flag=cd data-name=Congo>
<img class=h-ctr-flag src=/assets/web-img/flag/cd.svg alt="Drapeau du Congo"> <span>Congo</span>
</div>
<div class=dropdown-poption data-value=mali data-flag=ml data-name=Mali>
<img class=h-ctr-flag src=/assets/web-img/flag/ml.svg alt="Drapeau du Mali"> <span>Mali</span>
</div>
<div class=dropdown-poption data-value=niger data-flag=ne data-name=Niger>
<img class=h-ctr-flag src=/assets/web-img/flag/ne.svg alt="Drapeau du Niger"> <span>Niger</span>
</div>
<div class=dropdown-poption data-value=cote_divoire data-flag=ci data-name="Côte d'Ivoire">
<img class=h-ctr-flag src=/assets/web-img/flag/ci.svg alt="Drapeau de la Côte d'Ivoire"> <span>Côte d'Ivoire</span>
</div>
<div class=dropdown-poption data-value=cameroun data-flag=cm data-name=Cameroun>
<img class=h-ctr-flag src=/assets/web-img/flag/cm.svg alt="Drapeau du Cameroun"> <span>Cameroun</span>
</div>
</div>
</div>
</header>
<script src="/assets/js/header.js"></script>
<?php include $_SERVER["DOCUMENT_ROOT"] . "/includes/login-form.php"; ?>