<?php

session_start();

error_reporting(E_ALL);
ini_set('display_errors', 1);


include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$ipAddress = $_SERVER['REMOTE_ADDR'];
$userAgent = $_SERVER['HTTP_USER_AGENT'];

$propertyTypes = ['appartement', 'maison', 'villa', 'chambre', 'studio', 'penthouse', 'autre'];

$similarQuery = "SELECT listings.*, listing_images.image_url
                 FROM listings
                 LEFT JOIN listing_images ON listings.id = listing_images.listing_id AND listing_images.image_order = 1
                 WHERE listings.statut = 'online'
                 ORDER BY RAND()
                 LIMIT 4";
                 
    $stmtSimilar = $connection->prepare($similarQuery);
    $stmtSimilar->execute();
    $similarResult = $stmtSimilar->get_result();


    // Store similar listings in an array
    while ($row = $similarResult->fetch_assoc()) {
        $similarListings[] = $row;
    }

    // Close the similar listings result set
    $stmtSimilar->close();
    

function formatPriceWithCurrency($price, $countryCode) {
    // Define the currency symbol based on the country code
    $currencySymbols = [
        'mauritanie' => 'UM',  // Replace with the actual currency symbol for Mauritania
        'congo' => 'FCFA',      // Replace with the actual currency symbol for Congo
        'cameroun' => 'FCFA',   // Replace with the actual currency symbol for Cameroon
        'niger' => 'XOF',      // Replace with the actual currency symbol for Niger
        'mali' => 'XOF',       // Replace with the actual currency symbol for Mali
        'cotedivoire' => 'XOF', // Replace with the actual currency symbol for Côte d'Ivoire
        'senegal' => 'XOF',     // Replace with the actual currency symbol for Senegal
    ];

    $currencySymbol = $currencySymbols[$countryCode] ?? '';

    // Format the price with a space for every three digits
    $formattedPrice = number_format($price, 0, ',', ' ');

    return '<span class="proprety-price">'.$formattedPrice . '</span> <span class="currency">' . $currencySymbol . '</span>';
}

?>
<!DOCTYPE html>
<html lang="fr">
<head>
<title>Achat et Location de Biens Immobiliers en Afrique | Maison en Afrique</title>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="Explorez Maison en Afrique pour trouver votre prochaine propriété. Découvrez une vaste sélection d'appartements, chambres, maisons et villas à vendre ou à louer sur le continent africain.">
<meta property="og:type" content="website">
<meta property="og:url" content="https://www.maisonenafrique.com/">
<meta property="og:title" content="Achat et Location de Biens Immobiliers en Afrique | Maison en Afrique">
<meta property="og:description" content="Explorez Maison en Afrique pour trouver votre prochaine propriété. Découvrez une vaste sélection d'appartements, chambres, maisons et villas à vendre ou à louer sur le continent africain.">
<meta property="og:image" content="https://www.maisonenafrique.com/assets/web-img/meta-img.jpg">
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:url" content="https://www.maisonenafrique.com/">
<meta name="twitter:title" content="Achat et Location de Biens Immobiliers en Afrique | Maison en Afrique">
<meta name="twitter:description" content="Explorez Maison en Afrique pour trouver votre prochaine propriété. Découvrez une vaste sélection d'appartements, chambres, maisons et villas à vendre ou à louer sur le continent africain.">
<meta name="twitter:image" content="https://www.maisonenafrique.com/assets/web-img/meta-img.jpg">
<?php 
$v_index = "index, follow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';  
?>
<link type="text/css" rel=stylesheet href=/assets/css/proprety-cardv1.css>
<link rel=stylesheet type="text/css" href=/assets/css/indexv7.css>
</head>
<body>
<?php 
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; 
?>
<div class=recherche>
<h1 class=quote>
Découvrir un lieu vous aimerez vivre en afrique.
</h1>
<p class="intro-text">
Trouvez la propriété idéale pour votre style de vie, que vous cherchiez une maison familiale, un appartement moderne ou un terrain paisible. Commencez votre recherche dès maintenant!
</p><br>
<form class="rch" id="searchForm" action="annonce/">
<div class="toggle-buttons">
<input type="radio" name="typedeplan" id="achat" value="achat">
<label for="achat">Acheter</label>
<input type="radio" name="typedeplan" id="louer" value="louer">
<label for="louer">Louer</label>
<input type="radio" name="typedeplan" id="explore" value="explore">
<label for="explore">Explorer</label>
</div>
<div class="srch-in-ctn">
<div class="rch-src">
<input type="text" name="search" id="search" placeholder="Entrez une adresse, un quartier, une ville ou un pays">
</div>
<div class="src-btn">
<button type="submit" aria-label="rechercher" class="recherchebutton">
<i class="fas fa-search"></i>
<span class="hidden">rechercher</span>
</button>
</div>
</div>
</form>
</div>
<script>
  document.querySelectorAll('input[name="typedeplan"]').forEach((radio) => {
      radio.addEventListener("change", function () {
          const form = document.getElementById("searchForm");
          if (this.value === "explore") {
              form.action = "https://explore.maisonenafrique.com";
          } else {
              form.action = "annonce/";
          }
      });
  });

    window.addEventListener('resize', function() {
        var introText = document.querySelector('.intro-text');
        if (window.innerWidth <= 500) {
            introText.textContent = "Voyagez, trouvez la propriété de vos rêves, immergez-vous dans la richesse culturelle.";
        } else {
            introText.textContent = "Trouvez la propriété idéale pour votre style de vie, que vous cherchiez une maison familiale, un appartement moderne ou un terrain paisible. Commencez votre recherche dès maintenant!";
        }
    });

    window.dispatchEvent(new Event('resize'));
</script>
<div class="abt-us-section" id="about-section">
<h2 class="main-title">La plateforme de référence pour l'immobilier en Afrique</h2>
<div class="about-details">
<div class="about-point">
<h3><i class="fa-solid fa-house"></i> Large choix de biens</h3>
<p>Explorez un vaste catalogue d’annonces pour acheter, vendre ou louer partout en Afrique.</p>
</div>
<div class="about-point">
<h3><i class="fa-solid fa-key"></i> Simplicité d'utilisation</h3>
<p>Publiez ou trouvez des biens en quelques clics grâce à notre interface intuitive et claire.</p>
</div>
<div class="about-point">
<h3><i class="fa-solid fa-headset"></i> Service client dédié</h3>
<p>Bénéficiez d’un accompagnement personnalisé avec un service client toujours à l’écoute.</p>
</div>
<div class="about-point">
<h3><i class="fa-solid fa-check"></i> Fiabilité garantie</h3>
<p>Des annonces vérifiées et des transactions transparentes pour une expérience sans souci.</p>
</div>
</div>
</div>
<section id="espace-agences" class="modern-section">
<div class="container">
<h2 class="section-title">Espace Agences</h2>
<p class="section-description">
Gestion Immobilière Simplifiée pour Agences
</p>
<div class="features">
<div class="feature">
<i class="fa-solid fa-globe feature-icon"></i>
<div class="feature-desc">
<h3>Mini-sites Personnalisés</h3>
<p>Créez un site vitrine en ligne pour vos biens.</p>
</div>
</div>
<div class="feature">
<i class="fa-solid fa-users feature-icon"></i>
<div class="feature-desc">
<h3>Gestion des Locataires</h3>
<p>Centralisez vos locataires et contrats efficacement.</p>
</div>
</div>
<div class="feature">
<i class="fa-solid fa-file-signature feature-icon"></i>
<div class="feature-desc">
<h3>Contrats Automatisés</h3>
<p>Simplifiez les signatures avec des contrats automatiques.</p>
</div>
</div>
</div>
<a href="https://agence.maisonenafrique.com" class="cta-btn" target=_blank rel="nofollow">Découvrir plus</a>
</div>
</section>
<br><br>
<h2 class="section-title">Explorez les propriétés par pays</h2>
<p class="main-desc">Découvrez des propriétés dans plusieurs pays africains. Cliquez sur un pays pour explorer les annonces spécifiques à cette région.</p>
<br><br>
<div class="scroll-container">
<button class="scroll-btn left" aria-label="Scroll Left"><i class="fas fa-chevron-left"></i></button>
<div class=s-container id=p-sg-container>
<a href="annonce/?pays=sn" aria-label=senegal>
<div class="s-o-pays large">
<img src=/assets/web-img/senegal.webp alt="Senegal Image" loading=lazy>
<div class=caption-titre>Sénégal</div>
<div class=caption>Explorer</div>
</div>
</a>
<div>
<a href="annonce/?pays=ci" aria-label="cote d'ivoire">
<div class="s-o-pays medium m-b">
<img src=/assets/web-img/cotedivoire.webp alt="Côte d'Ivoire Image" loading=lazy>
<div class=caption-titre>Côte d'Ivoire</div>
<div class=caption>Explorer</div>
</div>
</a>
<a href="annonce/?pays=cm" aria-label=cameroun>
<div class="s-o-pays medium">
<img src=/assets/web-img/cameroun.webp alt="Cameroun Image" loading=lazy>
<div class=caption-titre>Cameroun</div>
<div class=caption>Explorer</div>
</div>
</a>
</div>
<div>
<a href="annonce/?pays=cd" aria-label=congo>
<div class="s-o-pays medium m-b">
<img src=/assets/web-img/congo.webp alt="Congo Image" loading=lazy>
<div class=caption-titre>Congo(RDC)</div>
<div class=caption>Explorer</div>
</div>
</a>
<a href="annonce/?pays=mr" aria-label=mauritanie>
<div class="s-o-pays medium">
<img src=/assets/web-img/mauritanie.webp alt="Mauritanie Image" loading=lazy>
<div class=caption-titre>Mauritanie</div>
<div class=caption>Explorer</div>
</div>
</a>
</div>
<a href="annonce/?pays=ne" aria-label=niger>
<div class="s-o-pays large">
<img src=/assets/web-img/niger.webp alt="Niger Image" loading=lazy>
<div class=caption-titre>Niger</div>
<div class=caption>Explorer</div>
</div>
</a>
<div>
<a href="annonce/?pays=ml" aria-label=mali>
<div class="s-o-pays medium m-b">
<img src=/assets/web-img/mali.webp alt="Mali Image" loading=lazy>
<div class=caption-titre>Mali</div>
<div class=caption>Explorer</div>
</div>
</a>
<a href=annonce/ aria-label="tous les pays" class="s-o-pays medium">
<div class="s-o-pays medium caption-no-image">
<p>Découvrez des propriétés uniques à travers l'Afrique. Explorez des opportunités exclusives dans chaque pays et trouvez votre maison idéale.</p>
<span>Parcourir tous les pays &nbsp; <i class="fas fa-globe-africa"></i></span>
</div>
</a>
</div>
</div>
<button class="scroll-btn right" aria-label="Scroll Right"><i class="fas fa-chevron-right"></i></button>
</div>
<script>
const scrollContainer=document.getElementById("p-sg-container"),scrollBtnLeft=document.querySelector(".scroll-btn.left"),scrollBtnRight=document.querySelector(".scroll-btn.right");function handleScroll(){let l=scrollContainer.scrollWidth,t=scrollContainer.clientWidth,e=scrollContainer.scrollLeft;e>0?scrollBtnLeft.classList.remove("hidden"):scrollBtnLeft.classList.add("hidden"),l-t-e>0?scrollBtnRight.classList.remove("hidden"):scrollBtnRight.classList.add("hidden")}scrollContainer.addEventListener("scroll",handleScroll),handleScroll(),scrollBtnLeft.addEventListener("click",()=>{scrollContainer.scrollBy({left:-300,behavior:"smooth"})}),scrollBtnRight.addEventListener("click",()=>{scrollContainer.scrollBy({left:300,behavior:"smooth"})});
</script>
<br><br>
<h2 class="section-title">Découvrez Nos Services Immobiliers</h2>
<p class="main-desc">Découvrez des propriétés dans plusieurs pays africains. Cliquez sur un pays pour explorer les annonces spécifiques à cette région.</p>
<br>
<div class=option>
<div class=optioncl>
<i class="fas fa-key" style=font-size:60px;color:#2156fa></i>
<h3>Achetez votre chez-vous</h3>
<p>Trouvez votre chez-vous avec une expérience photo immersive et un large choix de biens uniques</p>
<a href="annonce/?typeplan=Acheter" class="option-btn" aria-label=achat rel=nofollow>En savoir plus</a>
</div>
<div class=optioncl>
<i class="fas fa-home" style=font-size:60px;color:#2156fa></i>
<h3>Louez votre espace idéal</h3>
<p>Découvrez un vaste choix de biens à louer pour tous vos besoins. Créez votre chez-vous temporaire avec facilité</p>
<a href="annonce/?typeplan=Louer"  class="option-btn" aria-label=louer rel=nofollow>En savoir plus</a>
</div>
<div class=optioncl>
<i class="fas fa-bullhorn" style=font-size:60px;color:#2156fa></i>
<h3>Vendez votre propriété avec nous</h3>
<p>Attirez les acheteurs avec des photos attrayantes et une description détaillée de votre propriété.</p>
<a href=compte/publier-une-annonce.php  class="option-btn" aria-label="publier une annonce">Publier une annonce</a>
</div>
</div>
<br>
<h2 class="section-title">Propriétés en vedette</h2>
<p class="main-desc">Découvrez une sélection des meilleures propriétés disponibles aujourd'hui, choisies pour leur valeur, emplacement et qualité.</p>
<br><br>
<div class="s-container">
<?php foreach ($similarListings as $row): ?>
<?php

$listing_imp_id = $row['id'];
$insert_sql = "INSERT INTO listing_analytics (listing_id, interaction_type, ip_address, user_agent) 
                   VALUES ('$listing_imp_id', 'impression', '$ipAddress', '$userAgent')";

if (!$connection->query($insert_sql)) {
    die('Error inserting impression: ' . $connection->error);
}

include $_SERVER['DOCUMENT_ROOT'] . '/includes/proprety.php'; ?>
<?php endforeach; ?>
</div>
<br><br><br>
<section id="explorer" class="explore-section">
<div class="explore-container">
<h3 class="explore-title">Explorer (Prochainement)</h3>
<p class="explore-description">
Découvrez bientôt les quartiers, attractions, restaurants et plus encore dans toute l'Afrique.
</p>
<div class="explore-cta-container">
<a href="https://explore.maisonenafrique.com/" class="explore-cta-btn" target=_blank>Restez à l'écoute</a>
</div>
</div>
</section>
<section id="blog-ressources" class="blog-section">
<div class="container">
<h3 class="blog-title">Blog & Ressources Immobilières</h3>
<p class="blog-description">
Découvrez des conseils, guides et actualités pour mieux comprendre le marché immobilier et faire les bons choix.
</p>
<div class="blog-articles">
<?php

$q = "SELECT * FROM blog_posts ORDER BY id DESC LIMIT 3";
// Fetch blog posts
$query = $connection->prepare($q);
$query->execute(); 
$blogs_result = $query->get_result();

// Store similar listings in an array
while ($row = $blogs_result->fetch_assoc()) {
    $blogs[] = $row;
}
?>
<?php foreach ($blogs as $blog): ?>
<article class="blog-card">
<img src="<?= htmlspecialchars($blog['image_url']) ?>" alt="<?= htmlspecialchars($blog['title']) ?>" class="blog-image">
<h4 class="blog-article-title"><?= htmlspecialchars($blog['title']) ?></h4>
<p class="blog-date">Publié le <?= date('d M Y', strtotime($blog['publish_date'])) ?></p>
<p class="blog-summary"><?= htmlspecialchars($blog['summary']) ?></p>
<a href="/blog/<?= htmlspecialchars($blog['cta_link']) ?>" class="blog-cta">Lire plus</a>
</article>
<?php endforeach; ?>
</div>
<a href="/blog" class="blog-cta-btn" target=_blank>Voir tous les articles</a>
</div>
</section>
<section id="newsletter-signup" class="newsletter-section">
<div class="newsl-container">
<h3 class="newsletter-title">Inscrivez-vous à notre Newsletter</h3>
<p class="newsletter-description">
Recevez les dernières mises à jour sur l'immobilier, des offres exclusives et des conseils d'experts directement dans votre boîte mail.
</p>    
<p id="success-message">
<i class="fa-solid fa-circle-check"></i> 
Merci pour votre inscription !
</p>
<form id="newsletter-form" class="newsletter-form">
<input type="email" name="email" id="newsl-email-input" class="newsl-email-input" placeholder="Entrez votre email" required>
<button type="submit" class="newsl-cta-btn">S'inscrire</button>
</form>
<p class="privacy-note">Nous respectons votre vie privée. Pas de spam, juste des infos utiles.</p>
</div>
</section>
<script>
  document.getElementById("newsletter-form").addEventListener("submit", function (e) {
    e.preventDefault(); 

    const emailInput = document.getElementById("newsl-email-input").value;

    if (!emailInput || !/^\S+@\S+\.\S+$/.test(emailInput)) {
      alert("Veuillez entrer une adresse e-mail valide.");
      return;
    }

    const formData = new FormData();
    formData.append("email", emailInput);

    fetch("/api/newsletter_signup.php", {
      method: "POST",
      body: formData,
    })
      .then(response => response.json())
      .then(data => {
        if (data.success) {
          document.getElementById("newsletter-form").style.display = "none"; 
          document.getElementById("success-message").style.display = "block"; 
        } else {
          alert(data.message || "Erreur lors de l'inscription. Veuillez réessayer.");
        }
      })
      .catch(error => console.error("Erreur:", error));
  });

function addToFavorites(id) {
  $.ajax({
    type: "POST",
    url: "/api/add_to_favorites.php",
    data: { listing_id: id },
    success: function (response) {
      console.log(response);

      if (response === "Listing added to favorites") {
        $("#proprety_id_" + id).addClass("red");
      } else {
        removeFromFavorites(id);
      }
    },
  });
}

function removeFromFavorites(id) {
  $.ajax({
    type: "POST",
    url: "/api/remove_favorite.php",
    data: { listing_id: id },
    success: function (response) {
      if (response === "Listing removed from favorites successfully") {
        $("#proprety_id_" + id).removeClass("red");
      }
    },
  });
}

</script>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>
<?php 
$connection->close();
?>