<?php

session_start();

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

error_reporting(E_ALL);
ini_set('display_errors', 1);

$ipAddress = $_SERVER['REMOTE_ADDR'];
$userAgent = $_SERVER['HTTP_USER_AGENT'];

function logAnalytics($listingId, $interactionType, $connection) {

    $ipAddress = $_SERVER['REMOTE_ADDR'];
    $userAgent = $_SERVER['HTTP_USER_AGENT'];

    // Insert view or click into the listing_analytics table
    $analyticsQuery = "INSERT INTO listing_analytics (listing_id, interaction_type, ip_address, user_agent)
                       VALUES (?, ?, ?, ?)";
    $stmtAnalytics = $connection->prepare($analyticsQuery);
    $stmtAnalytics->bind_param("isss", $listingId, $interactionType, $ipAddress, $userAgent);
    $stmtAnalytics->execute();
    $stmtAnalytics->close();
}

// Function to generate a unique identifier
function generateUniqueID() {
    return md5(uniqid(rand(), true));
}

// Function to increment earnings
function incrementEarnings($connection, $table, $affiliateID, $column, $amount) {
    $updateEarningsQuery = "UPDATE $table SET $column = $column + $amount WHERE affiliate_id = $affiliateID";
    $connection->query($updateEarningsQuery);
}

// Function to format price with currency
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

    return $formattedPrice . ' ' . $currencySymbol;
}


function formatPriceWithCurrencySection($price, $countryCode, $section) {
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

    if($section=="main") return  $formattedPrice . '  <span class="currency-in">' . $currencySymbol . '</span>';
    elseif($section=="detail") return $formattedPrice . ' ' . $currencySymbol;
    else  return '<span class="proprety-price">'.$formattedPrice . '</span> <span class="currency">' . $currencySymbol . '</span>';

}


$url = isset($_GET['url']) ? $_GET['url'] : '';

$refUsername = null;


// If URL is provided
if (!empty($url)) {
    // Sanitize the URL to prevent SQL injection
    $sanitizedUrl = $connection->real_escape_string($url);

    // Check if the URL exists in the database
    $sql = "SELECT id FROM listings WHERE url = '$sanitizedUrl'";
    $result = $connection->query($sql);

    // If URL exists, fetch the ID
    if ($result->num_rows > 0) {
        $row = $result->fetch_assoc();
        $id = $row['id'];
    } else {
        // If URL doesn't exist, default ID to 1
        $id = 1;
    }
} else {
    // If URL is not provided, default ID to 1
    $id = 1;
}

$listingsExist = false;

if (!empty($id)) {

$query = "SELECT l.*, loc.latitude as location_latitude, loc.longitude as location_longitude, v.latitude as city_latitude, v.longitude as city_longitude
          FROM listings l
          LEFT JOIN listing_locations loc ON l.id = loc.listing_id
          LEFT JOIN ville v ON l.ville_id = v.id
          WHERE l.id = ? AND l.statut = 'online'";

$stmt = $connection->prepare($query);
$stmt->bind_param("i", $id);
$stmt->execute();
$result = $stmt->get_result();

    // Check if the listing exists
if ($result->num_rows > 0) {
    $listingsExist = true;
    
    
    // Example usage: Log a view for each property displayed
    logAnalytics($id, 'view', $connection);

    if (isset($_GET['action']) && $_GET['action'] == 'click') {
        logAnalytics($id, 'click', $connection);
    }
    
    // Fetch listing details
    $listingData = $result->fetch_assoc();

    $similarQuery = "
    SELECT listings.*, listing_images.image_url
    FROM listings
    LEFT JOIN listing_images ON listings.id = listing_images.listing_id AND listing_images.image_order = 1
    WHERE listings.statut = 'online'
    AND listings.ville = ?
    AND listings.pays = ?
    AND listings.typeBien = ?
    AND listings.typeplan = ?
    AND listings.id != ?
    ORDER BY RAND()
    LIMIT 4
    ";

    $stmtSimilar = $connection->prepare($similarQuery);
    $stmtSimilar->bind_param("ssssi", $listingData['ville'], $listingData['pays'], $listingData['typeBien'], $listingData['typeplan'], $id);
    $stmtSimilar->execute();
    $similarResult = $stmtSimilar->get_result();

    // Store similar listings in an array
    while ($row = $similarResult->fetch_assoc()) {
        $similarListings[] = $row;
    }

    // Close the similar listings result set
    $stmtSimilar->close();

    $imageQuery = "SELECT * FROM listing_images WHERE listing_id = ? ORDER BY image_order";
    $stmtImages = $connection->prepare($imageQuery);
    $stmtImages->bind_param("i", $id);
    $stmtImages->execute();
    $resultImages = $stmtImages->get_result();

    // Check if there are images for the listing
    if ($resultImages->num_rows > 0) {
        // Store image URLs in the array
        while ($imageData = $resultImages->fetch_assoc()) {
            $imageUrl = $imageData['image_url'];
            $imageOrder = $imageData['image_order'];

            $imageUrls[$imageOrder] = $imageUrl;
        }
    }

    // Close the images result set
    $stmtImages->close();

    if (isset($_SESSION['user_id'])) {
        // Check if the listing ID exists in the user's favorites
        $userId = $_SESSION['user_id'];
        $checkFavoriteQuery = "SELECT * FROM favorites WHERE user_id = ? AND listing_id = ?";
        $checkStmt = $connection->prepare($checkFavoriteQuery);
        $checkStmt->bind_param("ii", $userId, $id);
        $checkStmt->execute();
        $checkResult = $checkStmt->get_result();

        // If the listing ID exists in favorites, set $favorite to true
        $favorite = $checkResult->num_rows > 0;

        // Close the check result set
        $checkStmt->close();
    }else{
        $favorite = false;
    }


    $typePlanText = $listingData['typeplan'];


    $title= $listingData['typeBien'] . " à " . $typePlanText . " à " .$listingData['adresse'] . " - " .$listingData['ville'] . ", " . $listingData['pays'];

     $metaDescription = '';
    if ($listingData['typeBien'] === 'chambre') {
        if ($listingData['typesejour'] === 'mensuel') {
            $formattedPrice = formatPriceWithCurrencySection($listingData['prix'], $listingData['pays'], "detail");
            $metaDescription = "Chambre à louer à {$listingData['adresse']}, {$listingData['pays']} : à partir de {$formattedPrice} par mois. Consultez nos offres de chambres à louer en Afrique sur Maison en Afrique.";
        } else {
            $metaDescription = "Chambre à louer à {$listingData['adresse']}, {$listingData['pays']} : meublée, équipée, proche des commodités. Trouvez votre chambre de rêve sur Maison en Afrique.";
        }
    } else if ($listingData['typeBien'] === 'appartement'){
        $metaDescription = "Location d'un magnifique appartement à {$listingData['adresse']}, {$listingData['pays']}. Découvrez ce bien d'exception avec {$listingData['chambre']} chambre(s) et {$listingData['sallebain']} salle(s) de bain. Trouvez votre appartement idéal, un véritable havre de paix, sur Maison en Afrique.";
    }else if ($listingData['typeBien'] === 'villa'){
        $metaDescription = "$typePlanText d'une somptueuse villa à {$listingData['adresse']}, {$listingData['pays']}. Découvrez cette demeure d'exception avec {$listingData['chambre']} chambre(s) et {$listingData['sallebain']} salle(s) de bain. Vivez le luxe et le confort dans cette villa unique, disponible sur Maison en Afrique.";
    }else{
        $metaDescription = "$typePlanText d'une superbe {$listingData['typeBien']} à {$listingData['adresse']}, {$listingData['pays']}. Profitez de {$listingData['chambre']} chambre(s) et {$listingData['sallebain']} salle(s) de bain. Découvrez le confort et le charme de cette propriété exceptionnelle sur Maison en Afrique.";

    }

    // Check if the $id exists in the listing_seo_info table
$seoInfoQuery = "SELECT * FROM listing_seo_info WHERE listing_id = ?";
$seoInfoStmt = $connection->prepare($seoInfoQuery);
$seoInfoStmt->bind_param("i", $id);
$seoInfoStmt->execute();
$seoInfoResult = $seoInfoStmt->get_result();

if ($seoInfoResult->num_rows > 0) {
    // If the $id exists, fetch the SEO info
    $seoInfoData = $seoInfoResult->fetch_assoc();

    // Update $title and $metaDescription
    $title = $seoInfoData['custom_title'] ?? $title; // If custom title exists, use it; otherwise, keep the original title
    $metaDescription = $seoInfoData['meta_description'] ?? $metaDescription; // If custom meta description exists, use it; otherwise, keep the original meta description
}

$seoInfoStmt->close();

    $queryEquipments = "SELECT e.name, e.icon
    FROM listing_equipments le
    JOIN equipments e ON le.equipment_id = e.id
    WHERE le.listing_id = ?";
    $stmt = $connection->prepare($queryEquipments);
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $resultEquipments = $stmt->get_result();

    // Vérifiez s'il y a des équipements associés à l'annonce
    if ($resultEquipments->num_rows > 0) {
        $listingEquipmentsData = array();
        // Stocker les équipements dans un tableau
        while ($row = $resultEquipments->fetch_assoc()) {
            $listingEquipmentsData[] = $row;
        }
    }

    $queryAdvantages = "SELECT locations.name, locations.city, location_advantages.icon_class, location_advantages.description
                    FROM locations
                    INNER JOIN location_advantages ON locations.id = location_advantages.location_id
                    WHERE locations.id = (SELECT location_id FROM listings WHERE id = ?)";
    $stmt = $connection->prepare($queryAdvantages);
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $resultAdvantages = $stmt->get_result();

    if ($resultAdvantages->num_rows > 0) {
        $locationAdvantagesData = array();
        while ($row = $resultAdvantages->fetch_assoc()) {
        $locationAdvantagesData[] = $row;
        }
    }


    $typePlan = $listingData['typeplan'];
    $typeSejour = $listingData['typesejour'];
}


// Close the database connection
$stmt->close();

}

?>
<!doctype html>
<html lang=fr>
<head>
<?php if ($listingsExist): ?>
<title><?php echo $title; ?></title>
<meta name=description content="<?php echo $metaDescription; ?>">
<?php
$v_index = "index, follow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
<meta property=og:title content="<?php echo $title; ?>">
<meta property=og:description content="<?php echo $metaDescription; ?>">
<meta property=og:image content="https://www.maisonenafrique.com<?php echo $imageUrls[1]; ?>">
<meta property=og:url content="https://www.maisonenafrique.com/annonce/<?php echo $url; ?>">
<meta name=twitter:card content=summary_large_image>
<meta name=twitter:title content="<?php echo $title; ?>">
<meta name=twitter:description content="<?php echo $metaDescription; ?>">
<meta name=twitter:image content="https://www.maisonenafrique.com<?php echo $imageUrls[1]; ?>">
<link type="text/css" rel=stylesheet href=/assets/css/proprety-cardv1.css>
<link rel=stylesheet  type="text/css" href=/assets/css/page-annonce.css>
<link rel=stylesheet type="text/css" href=/assets/css/sharev2.css defer>
<link rel=stylesheet type="text/css" href=/assets/css/img-previewv2.css defer>
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.7.1/dist/leaflet.css" />
<?php else: ?>
<title>Annonce non trouvée | Maison en Afrique</title>
<meta name="description" content="Désolé, l'annonce que vous recherchez n'a pas été trouvée sur Maison en Afrique. Explorez notre site pour découvrir d'autres propriétés disponibles à l'achat ou à la location en Afrique.">
<?php
$v_index = "noindex, follow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
<link rel=stylesheet  type="text/css" href=/assets/css/page-annonce.css>
<?php endif; ?>
</head>
<body>
<?php
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php';
?>
<?php if ($listingsExist): ?>
<div class="sub-menu-container" id="sub-menu-container">
<nav class="sub-menu">
<ul>
<li><a href="#desc-e">Description</a></li>
<li><a href="#detail-in">Vue d'Ensemble</a></li>
<?php if (!empty($listingEquipmentsData)): ?>
<li><a href="#equipment-section">Équipements</a></li>
<?php endif; ?>
<li><a href="#Localisation">Localisation</a></li>
<?php if (!empty($locationAdvantagesData)): ?>
<li><a href="#avantages">Avantages</a></li>
<?php endif; ?>
<?php if ($typePlan == 'location'): ?>
<li><a href="#review-container">Témoignages</a></li>
<?php endif; ?>
</ul>
</nav>
</div>
<div class="container f-c">
<div class=container-c>
<div class=option-container>
<div>
<a href="/annonce/?search=<?php echo $listingData['ville'] ?>" class="b-o-c p-add"><?php echo ucfirst($listingData['ville']) ?></a> &nbsp / &nbsp
<a href="/annonce/?search=<?php echo $listingData['ville'] ?>&typedebien=<?php echo $listingData['typeBien'] ?>" class="b-o-c p-add"><?php echo ucfirst($listingData['typeBien']) ?></a>
</div>
<div class=outil-btn-container>
<?php

if (isset($_SESSION['user_id'])) {
    // User is connected
    if($favorite){
    echo '<button class="b-o-c button save-button red" id="proprety_id_'.$id.'" onclick="addToFavorites('. $id .'); event.preventDefault();"  aria-label="Ajouter aux favoris"><i class="fas fa-heart icon-blue"></i><span class="button-text hidden">Favoris</span></button>';
    }else{
    echo '<button class="b-o-c button save-button" id="proprety_id_'.$id.'" onclick="addToFavorites('. $id .'); event.preventDefault();"  aria-label="Ajouter aux favoris"><i class="fas fa-heart icon-blue"></i><span class="button-text hidden">Ajouter aux favoris</span></button>';
    }
} else {
    // User is not connected
    echo '<button class="b-o-c button save-button" id="favoris-btn" onclick="toggleLoginContainer()"  aria-label="Ajouter aux favoris"><i class="fas fa-heart icon-blue"></i><span class="button-text hidden">Ajouter aux favoris</span></button>';
}
?>
<button class="b-o-c button share-button" onclick="share_social_media()"  aria-label="Partager sur les réseaux sociaux">
<i class="fas fa-share icon-blue"></i>
<span class="button-text hidden">Partager</span>
</button>
<a href=/compte/signaler-un-probleme.php class="b-o-c button report-button"  aria-label="Signaler un problème" rel=nofollow>
<i class="fas fa-flag icon-blue"></i>
<span class="button-text hidden">Signaler</span>
</a>
</div>
</div>
<div class="img-container f-c" id=img-container>
<div class=p-img <?php echo (count($imageUrls) < 3) ? 'style="width:100%"' : ''; ?>>
<img src="<?php echo $imageUrls[1]; ?>" alt="image de la propriété">
</div>
<?php if (count($imageUrls) >= 3): ?>
<div class="s-img">
<?php if (!empty($imageUrls[2])): ?><img class="s-img-f-i" src="<?php echo $imageUrls[2]; ?>" alt="image de la propriété" loading="lazy"><?php endif; ?>
<?php if (!empty($imageUrls[3])): ?><img class="s-img-f-s" src="<?php echo $imageUrls[3]; ?>" alt="image de la propriété" loading="lazy">
<?php endif; ?>
</div>
<?php endif; ?>
<div class=more-img>
<span class=image-icon><i class="fas fa-image"></i></span>
<span> <?php echo count($imageUrls); ?> <?php echo (count($imageUrls) === 1) ? 'image' : 'images'; ?></span>
</div>
</div>
<div class=i-container id=info-container>
<div class=d-container>
<div class="in-ctn">
<h2 class="main-title"><?php

$typeplan = $listingData['typeplan'];

echo ucfirst($typeplan); // Output the generated value

?> <?php echo htmlspecialchars($listingData['typeBien']); ?> à <?php echo htmlspecialchars($listingData['adresse']); ?></h2>
<span class="price-in"><?php $similarListingPrice = $listingData['prix'];
$countryCode = strtolower($listingData['pays']);
$formattedPrice = formatPriceWithCurrencySection($similarListingPrice, $countryCode, "main");
echo $formattedPrice;

$typePlan = $listingData['typeplan'];
$typeSejour = $listingData['typesejour'];

if ($typePlan == 'location' && $typeSejour == 'journalier') {
    echo '<span class="tp-sj"> / jour </span>';
} elseif ($typePlan == 'location' && $typeSejour == 'mensuel') {
    echo '<span class="tp-sj"> / mois </span>';
}
?> <br></span>
<br>
<?php if ($listingData['typeBien'] !== 'terrain'): ?>
<i class="fas fa-bed icon-in"></i> <?php echo htmlspecialchars($listingData['chambre']); ?> chambre &nbsp &nbsp
<i class="fas fa-bath icon-in"></i> <?php echo htmlspecialchars($listingData['sallebain']); ?> salle de bain &nbsp &nbsp
<?php endif; ?>
<i class="fas fa-ruler icon-in"></i> <?php
$superficie = $listingData['superficie'];
echo  $listingData['superficie'] == 0 ? 'N/A' : htmlspecialchars($superficie) . " m²"; ?><br>
</div>
<br>
<section class=desc-e id=desc-e>
<h2>Description</h2>
<div id="longDescription" class="long-description">
<p><?php echo nl2br(htmlspecialchars($listingData['description'])); ?></p>
</div>
<button onclick="toggleDescription()" id="readMoreButton" class="read-more-btn"><i class="fa-solid fa-angle-down"></i> <span id="toggleButtonDesc">Afficher plus</span></button>
</section>
<script>function toggleDescription(){var t=document.getElementById("longDescription"),e=document.getElementById("toggleButtonDesc");t.classList.contains("show-more")?(t.classList.remove("show-more"),e.textContent="Afficher plus"):(t.classList.add("show-more"),e.textContent="Afficher moins")}let p=document.querySelector(".long-description p");p.scrollHeight<=210&&(document.getElementById("readMoreButton").style.display="none");</script>
<section class="detail-in" id="detail-in">
<h2>Vue d'Ensemble</h2>
<table>
<thead><tr><th><i class="fa-solid fa-house icon-blue"></i>  Un aperçu intérieur</th></tr></thead>
<tbody>
<tr class="f-c"><td class="wd-m">Type<span class=h-m> de Propriété</span> : <?php echo htmlspecialchars($listingData['typeBien']); ?></td><td class="wd-m">superficie : <?php echo $listingData['superficie'] == 0 ? 'N/A' : htmlspecialchars($superficie) . " m²"; ?></td></tr>
<?php if ($listingData['typeBien'] !== 'terrain'): ?>
<tr class="f-c"><td class="wd-m">But : <?php echo htmlspecialchars($listingData['typeplan']); ?></td>
<?php if ($listingData['typeBien'] !== 'terrain' && $listingData['typeBien'] !== 'entrepot'): ?>
<td class="wd-m">Meublé : <span><?php echo $listingData['meuble'] == 1 ? 'Oui' : 'Non'; ?></span></td>
<?php endif; ?>
</tr>
<?php endif; ?>
</tbody>
</table>
<br>
<table>
<thead><tr><th><i class="fa-solid fa-clipboard-check icon-blue"></i> Statut</th></tr></thead>
<tbody><tr><td>Publié le : <?php echo htmlspecialchars($listingData['date']); ?></td></tr></tbody>
</table>
</section>
<?php if (!empty($listingEquipmentsData)): ?>
<section class="equipment-section" id="equipment-section">
<h2>Équipements de la Propriété</h2>
<div class="equipement-container">
<?php foreach ($listingEquipmentsData as $equipment) {?>
<div class="equipement-c">
<span><i class="fas <?php echo htmlspecialchars($equipment['icon']); ?>"></i></span>
<span><?php echo htmlspecialchars($equipment['name']); ?></span>
</div>
<?php } ?>
</section>
<?php endif; ?>
<?php
// Check if the listing has a defined location or fallback to city location
$latitude = !empty($listingData['location_latitude']) ? $listingData['location_latitude'] : $listingData['city_latitude'];
$longitude = !empty($listingData['location_longitude']) ? $listingData['location_longitude'] : $listingData['city_longitude'];
$hasLocation = !empty($latitude) && !empty($longitude);
$locsetcity = empty($listingData['location_latitude']) && empty($listingData['location_longitude']);

if ($hasLocation) {
?>
<script src="https://unpkg.com/leaflet@1.7.1/dist/leaflet.js"></script>
<section class="map-section" id="Localisation">
<h2>Localisation de la Propriété</h2>
<div id="map"></div>
</section>
<script>
    document.addEventListener("DOMContentLoaded", function() {
        var latitude = <?php echo $latitude; ?>;
        var longitude = <?php echo $longitude; ?>;

        if (latitude && longitude) {
            var map = L.map('map').setView([latitude, longitude], 13);

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                maxZoom: 18,
                attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors'
            }).addTo(map);

            var marker = L.marker([latitude, longitude]).addTo(map)
                .bindPopup("<b>Localisation de la propriété</b><br><?php echo $listingData['ville']; ?>.")
                .openPopup();
        } else {
            console.error("Latitude or longitude is not set correctly.");
        }
    })
</script>
<?php if($locsetcity) echo "<p>L'agent n'a pas précisé la localisation exacte de cette propriété. Veuillez le contacter pour plus d'informations.</p>";
}
?>
<?php if (!empty($locationAdvantagesData)): ?>
<section class="avantages" id="avantages">
<h2>Avantages de <?php echo htmlspecialchars($locationAdvantagesData[0]['name']); ?>, <?php echo htmlspecialchars($locationAdvantagesData[0]['city']); ?></h2>
<p>Voici quelques éléments qui rendent l'emplacement à <?php echo htmlspecialchars($locationAdvantagesData[0]['name']); ?> attrayant :</p>
<div class="avantage-container">
<?php foreach ($locationAdvantagesData as $advantage): ?>
<div class="avantage-item">
<div class="icon-box">
<i class="fas <?php echo htmlspecialchars($advantage['icon_class']); ?>"></i>
</div>
<div class="text-box">
<p><?php echo htmlspecialchars($advantage['description']); ?></p>
</div>
</div>
<?php endforeach; ?>
</div>
</section>
<?php endif; ?>
<script src="/assets/js/jquery.js"></script>
<?php if ($typePlan == 'location'): ?>
<section id="review-container">
<h2>Avis des utilisateurs</h2>
<div class="review-card-container" id="reviews-container">
</div>
<div class="load-btn-ctn">
<button id="load-more-button">Charger plus d'avis</button>
</div>
<div id="no-reviews-placeholder" class="no-content-container">
<div class="no-content-icon">
<i class="fas fa-comment-alt"></i>
</div>
<p class="no-content-message">Soyez le premier à laisser un avis sur cette location!</p>
</div>
<div class=review-form-container>
<h2>Laisser un avis</h2>
<div class=rating-star-form>
<i class="fas fa-star" data-star-value=1></i>
<i class="fas fa-star" data-star-value=2></i>
<i class="fas fa-star" data-star-value=3></i>
<i class="fas fa-star" data-star-value=4></i>
<i class="fas fa-star" data-star-value=5></i>
</div>
<div class=review-form>
<input id=review-title placeholder="En quelques mots, résumez votre expérience">
<textarea id=review-text placeholder="Décrivez votre expérience en détail. Qu'avez-vous aimé ? Qu'est-ce qui pourrait être amélioré ? Donnez des conseils aux autres utilisateurs."></textarea>
<button id=submit-review>Soumettre l'avis</button>
<div id=loading-indicator style=display:none>
<div id=loading-icon>
<i class="fas fa-spinner fa-spin"></i> </div>
<span>Envoi en cours...</span>
</div>
</div>
</div>
</section>
<script>
let offset = 0;
const limit = 5;

const reviewsContainer = document.getElementById('reviews-container');
const noReviewsPlaceholder = document.getElementById('no-reviews-placeholder');

function loadComments() {
    const listingId = <?php echo json_encode($id); ?>;

    fetch(`/api/load_comments.php?listing_id=${listingId}&offset=${offset}`)
        .then(response => response.json())
        .then(data => {
            if (data.length > 0) {
                noReviewsPlaceholder.style.display = 'none';
                data.forEach(review => {
                    const reviewCard = document.createElement('div');
                    reviewCard.classList.add('review-card');

                    const rating = document.createElement('span');
                    rating.classList.add('star-rating');
                    rating.innerHTML = `${review.rating} <i class="fas fa-star"></i>`;

                    const postedDate = document.createElement('span');
                    postedDate.classList.add('posted-date');
                    postedDate.innerText = review.posted_date;

                    const title = document.createElement('h3');
                    title.innerText = review.title;

                    const comment = document.createElement('p');
                    comment.innerText = review.comment;

                    reviewCard.appendChild(rating);
                    reviewCard.appendChild(postedDate);
                    reviewCard.appendChild(title);
                    reviewCard.appendChild(comment);

                    reviewsContainer.appendChild(reviewCard);
                });

                offset += limit;
            } else {
                document.getElementById('load-more-button').style.display = 'none';
            }
        })
        .catch(error => console.error('Error loading comments:', error));
}

loadComments();

document.getElementById('load-more-button').addEventListener('click', loadComments);

$(document).ready(function(){$(".rating-star-form .fas.fa-star").click(function(){var a;a=$(this),$(".rating-star-form .fas.fa-star").removeClass("selected"),a.addClass("selected"),a.prevAll(".fas.fa-star").addClass("selected"),$(".rating-star-form .fas.fa-star").attr("data-selected","false"),a.attr("data-selected","true")}),$("#submit-review").click(function(a){a.preventDefault();var e=$("#review-title").val(),t=$("#review-text").val(),s=$('.rating-star-form .fas.fa-star[data-selected="true"]').data("star-value");if(!e||!t||!s){alert("Veuillez remplir tous les champs du formulaire.");return}$("#loading-indicator").show(),$.ajax({type:"POST",url:"/annonce/submit-comment.php",data:{listing_id:<?php echo $id; ?>,title:e,text:t,rating:s},success:function(a){$("#loading-indicator").hide();var r=`<div class="review-card"><span class="star-rating"><span>${s}</span> <i class="fas fa-star"></i></span><span class="posted-date">${new Date().toISOString().slice(0,10)}</span><h3>${e}</h3><p>${t}</p></div>`;$(".review-card-container").append(r),noReviewsPlaceholder.style.display = 'none',$("#review-title").val(""),$("#review-text").val(""),$(".rating-star-form .fas.fa-star").removeClass("selected").attr("data-selected","false")},error:function(a,e,t){try{var s=JSON.parse(a.responseText).message;alert(s)}catch(r){alert("Une erreur est survenue lors de l'envoi de votre avis.")}$("#loading-indicator").hide()}})})});</script>
<?php endif; ?>
</div>
<div class="contact-form-container <?php echo $listingData['accepts_email'] ? 'full_contact' : ''; ?>" id="contact-form-container">
<button class="close-contact-form-btn" id="close-contact-form-btn">&times;</button>
<h2>Contacter l'agent</h2>
<p>Pour toute question concernant nos propriétés, n'hésitez pas à contacter cet agent immobilier.</p>
<div class="contact-info">
<?php
// Assuming you have fetched data and stored it in $listingData variable
$countryCodes = [
    'mauritanie' => '222',  // Replace with the actual country code for Mauritania
    'congo' => '243',       // Replace with the actual country code for Congo
    'cameroun' => '237',    // Replace with the actual country code for Cameroon
    'niger' => '227',       // Replace with the actual country code for Niger
    'mali' => '223',        // Replace with the actual country code for Mali
    'cotedivoire' => '225', // Replace with the actual country code for Côte d'Ivoire
    'senegal' => '221',     // Replace with the actual country code for Senegal
];

    // Assuming $listingData['pays'] contains the country from the 'pays' column
    $country = strtolower($listingData['pays']);

    // Check if the country has a corresponding country code
    if (isset($countryCodes[$country])) {
        $whatsappLink = "https://wa.me/{$countryCodes[$country]}{$listingData['whatsapp']}?text=Salut%20!%20Je%20suis%20intéressé%20par%20votre%20annonce%20:%20Lien%20de%20l'annonce%20https://www.maisonenafrique.com/annonce/{$listingData['url']}";
    } else {
        // Handle the case where the country code is not defined
        $whatsappLink = "#";
    }

?>
<a href="<?php echo htmlspecialchars($whatsappLink); ?>"   class="whatsapp-button" target="_blank" rel=nofollow><i class="fab fa-whatsapp"></i><span>Contacter par WhatsApp</span></a>
<?php if ($listingData['telephone'] != "781610147") : ?>
<button class="phone-button" id="numero"><i class="fas fa-phone"></i><span>Appeler l'agent</span></button>
<?php endif; ?>
<?php if ($listingData['accepts_email']) : ?>
<a href="mailto:<?php echo htmlspecialchars($listingData['email']); ?>?subject=<?php echo urlencode('Intéressé(e) par votre annonce sur Maison en Afrique'); ?>&body=<?php echo urlencode("Bonjour,\n\nJe suis intéressé(e) par votre annonce sur le site Maison en Afrique.\n\nJe souhaiterais avoir plus d'informations sur [spécifier ce qui vous intéresse, par exemple : la disponibilité, le prix, les détails du quartier, etc.].\n\nLien de l'annonce : https://www.maisonenafrique.com/annonce/{$listingData['url']}\n\nN'hésitez pas à me contacter si vous avez des questions ou souhaitez organiser une visite.\n\nMerci pour votre temps et votre considération."); ?>" class="email-button">
<i class="fas fa-envelope"></i><span>Envoyer un email</span>
</a>
<?php endif; ?>
</div>
<?php if ($listingData['id'] < 339 || $listingData['id'] > 343) : ?>
<p class="disclaimer">Cet agent immobilier n'est pas affilié à notre site web.</p>
<?php else : ?>
<p class="disclaimer">Cet agent immobilier fait partie de l'équipe Maison en Afrique.</p>
<?php endif; ?>
</div>
</div>
<?php
$phoneNumber = htmlspecialchars($listingData['whatsapp']);
$countryCode = isset($countryCodes[$country]) ? $countryCodes[$country] : '';
$country = strtolower($listingData['pays']);

// Function to format phone number based on country
function formatPhoneNumber($number, $country) {
    switch ($country) {
        case "senegal":
            return "+221 " . substr($number, 0, 2) . " " . substr($number, 2, 3) . " " . substr($number, 5, 2) . " " . substr($number, 7, 2);
        case "congo":
            return "+243 " . substr($number, 0, 3) . " " . substr($number, 3, 2) . " " . substr($number, 5, 2) . " " . substr($number, 7, 2);
        case "cameroun":
            return "+237 " . substr($number, 0, 3) . " " . substr($number, 3, 2) . " " . substr($number, 5, 2) . " " . substr($number, 7, 2);
        case "mauritanie":
            return "+222 " . substr($number, 0, 2) . " " . substr($number, 2, 2) . " " . substr($number, 4, 2) . " " . substr($number, 6, 2);
        case "cotedivoire":
            return "+225 " . substr($number, 0, 2) . " " . substr($number, 2, 2) . " " . substr($number, 4, 2) . " " . substr($number, 6, 4);
        case "mali":
            return "+223 " . substr($number, 0, 2) . " " . substr($number, 2, 2) . " " . substr($number, 4, 2) . " " . substr($number, 6, 2);
        case "niger":
            return "+227 " . substr($number, 0, 3) . " " . substr($number, 3, 2) . " " . substr($number, 5, 2) . " " . substr($number, 7, 2);
        default:
            return $number; // No specific formatting for other countries
    }
}

// Format the phone number
$formattedPhoneNumber = formatPhoneNumber($phoneNumber, $country);
?>
<?php if (!$listingData['is_premium'] &&!empty($similarListings)): ?>
<div class=o-container id=proprety-container>
<h2>Propriétés similaires que vous pourriez aimer</h2>
<div class=proprety-container>
<?php foreach ($similarListings as $row): ?>
<?php

$listing_imp_id = $row['id'];
$insert_sql = "INSERT INTO listing_analytics (listing_id, interaction_type, ip_address, user_agent)
                   VALUES ('$listing_imp_id', 'impression', '$ipAddress', '$userAgent')";

if (!$connection->query($insert_sql)) {
    die('Error inserting impression: ' . $connection->error);
}

?>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/proprety.php'; ?>
<?php endforeach; ?>
</div>
</div>
<?php endif; ?>
</div>
</div>
</div>
<div class="preview-img-container f-c" id=preview-img-container>
<div class=preview-img id=preview-img>
<div class=galerie-titre>
<h2>Galerie d'Images </h2>
</div>
<button class="close-button f-c" id=close-preview-image>
<span>&times;</span>
</button>
<div class=galerie-container>
<div class=galerie>
<?php foreach ($imageUrls as $imageUrl): ?>
<div class="galerie-img">
<img src="<?php echo $imageUrl; ?>" alt="" loading="lazy">
</div>
<?php endforeach; ?>
</div>
</div>
</div>
</div>
<div class=popupImgcontainer id=popupContainer>
<div class=closePopupImg>
<button class="close-button f-c" id=close-popup>
<span>&times;</span>
</button>
</div>
<div class="popupImg f-c">
<div class="popupImg-l f-c">
<button class=nav-button-p id=prev-button>&lt;</button>
</div>
<div class="popupImg-c f-c">
<img src="" alt="Image de l'annonce" loading="lazy">
</div>
<div class="popupImg-r f-c">
<button class=nav-button-p id=next-button>&gt;</button>
</div>
</div>
</div>
<div class=share_social_media id=share_social_media>
<div class=social_media_div id=share_sc_url>
<div class=social_media_div_title>
<h2 class=heading_content style=margin-left:20px>Partager</h2>
<span class=close_social_media onclick=share_social_media()>&times;</span>
</div>
<hr style="border:1px solid #ccc">
<div>Partagez cette annonce via</div><br>
<div class=sh-social-icon-c>
<a href="https://www.facebook.com/sharer/sharer.php?u=https://www.maisonenafrique.com/annonce/<?php echo $url; ?>" class=social_media_link rel=nofollow target=_blank>
<div class=social_media_el>
<i class="fab fa-facebook"></i>
<span class="sm_txt hidden">Facebook</span>
</div>
</a>
<a href="https://twitter.com/share?url=https://www.maisonenafrique.com/annonce/<?php echo $url; ?>" class=social_media_link rel=nofollow target=_blank>
<div class=social_media_el>
<i class="fab fa-twitter"></i>
<span class="sm_txt hidden">Twitter</span>
</div>
</a>
<a href="https://wa.me/?text=https://www.maisonenafrique.com/annonce/<?php echo $url; ?>" class=social_media_link rel=nofollow target=_blank>
<div class=social_media_el>
<i class="fab fa-whatsapp"></i>
<span class="sm_txt hidden">Whatsapp</span>
</div>
</a>
<a href="https://t.me/share/url?url=https://www.maisonenafrique.com/annonce/<?php echo $url; ?>" class=social_media_link rel=nofollow target=_blank>
<div class=social_media_el>
<i class="fab fa-telegram"></i>
<span class="sm_txt hidden">Telegram</span>
</div>
</a>
</div>
<br>
<span class=sm_txt style=display:flex>Lien vers la page &nbsp;</span>
<div class=page_link id=page-link-c>
<span id=page_url_link>https://www.maisonenafrique.com/annonce/<?php echo $url; ?></span>
<i class="fa fa-clone" id=copy-p-u-l-icon></i>
</div>
</div>
</div>
<div class="fixed-bottom-bar">
<?php if ($listingData['telephone'] != "781610147") : ?>
<button id="show-contact-form-btn">Contacter l'agent</button>
<?php else: ?>
<a href="<?php echo htmlspecialchars($whatsappLink); ?>" class="whatsapp-button" target="_blank" rel=nofollow style="width:calc(100% - 80px)"><i class="fab fa-whatsapp" style="font-size: 20px;"></i><span>Contacter par WhatsApp</span></a>
<?php endif; ?>
</div>
<script>
$(document).ready(function(){

$("#show-contact-form-btn").click(function(){
  $("#contact-form-container").css("display", "flex").fadeIn();
});

$("#close-contact-form-btn").click(function(){
  $("#contact-form-container").fadeOut(function(){
    $(this).css("display", "none");
  });
});

});

const scrollTrigger = 450,
header = document.getElementById("header"),
subMenuContainer = document.getElementById("sub-menu-container"),
contactForm = document.getElementById("contact-form-container"),
subMenuItems = document.querySelectorAll(".sub-menu a");
let lastScrollPosition = 0, addheight = 0;

function handleScrollBehavior() {
let e = window.scrollY || window.pageYOffset,
    t = window.innerWidth,
    o = header.offsetHeight + subMenuContainer.offsetHeight,
    l = window.innerHeight,
    s = document.querySelectorAll("section"),
    i = null;

for (let a = 0; a < s.length; a++) {
  let r = s[a],
      c = r.offsetTop - o + l - 130 - (t < 1000 ? 250 : 0) - addheight,
      f = c + r.offsetHeight;
  if (e >= c && e < f) {
    i = r;
    break;
  }
}

subMenuItems.forEach(e => {
  e.classList.remove("active");
  s.forEach(n => {
    if (n.classList.remove("active"),
        i && e.hash === "#" + i.getAttribute("id") &&
        (e.classList.add("active"),
        i.classList.add("active"),
        t <= 850)) {
      let o = e.offsetLeft,
          l = subMenuContainer.offsetWidth,
          s = o - (l - e.offsetWidth) / 2;
      if ((o < subMenuContainer.scrollLeft || o + e.offsetWidth > subMenuContainer.scrollLeft + l)) {
        subMenuContainer.scrollTo({ left: s, behavior: "smooth" });
      }
    }
  });
});

if (t <= 1000) {
  subMenuContainer.style.display = "none";
} else {
  e >= 450 ? subMenuContainer.style.display = "flex" : subMenuContainer.style.display = "none";
}

if (e >= 450 && t > 1000) {
  header.style.display = "none";
  contactForm.style.top = "";
  e < lastScrollPosition ? (header.style.display = "flex", subMenuContainer.style.top = "", contactForm.style.top = "130px") : (subMenuContainer.style.top = "0", contactForm.style.top = "");
} else {
  header.style.display = "flex";
  subMenuContainer.style.display = "none";
}

lastScrollPosition = e;
}

function handleSubMenuClick(e) {
e.preventDefault();
let t = e.target.getAttribute("href"),
    n = document.querySelector(t);
if (n) {
  let o = n.offsetTop,
      l = document.getElementById("header").offsetHeight,
      s = document.getElementById("sub-menu-container").offsetHeight,
      i = window.scrollY || window.pageYOffset,
      a = window.innerHeight;
  let newPosition = o + (a - 130 - l - s);

  window.innerWidth > 1000 ? (header.style.display === "none" && (i > newPosition ? newPosition -= 60 : newPosition += 60)) : newPosition -= 380;

  window.scrollTo({ top: newPosition, behavior: "smooth" });
}
}

window.innerWidth < 1000 && (addheight = 130);
window.addEventListener("scroll", () => { handleScrollBehavior(); });
window.addEventListener("resize", () => { handleScrollBehavior(); });
subMenuItems.forEach(e => { e.addEventListener("click", handleSubMenuClick); });
</script>
<?php else: ?>
<div class="container f-c">
<div class="error-container">
  <div class="error-content">
    <h2>Propriété non trouvée</h2>
    <p>Cette annonce est en cours de validation ou n'est plus disponible pour le moment. Nous vous invitons à découvrir d'autres propriétés.</p>
    <a class="error-button" href="/annonce/">Explorer nos annonces</a>
  </div>
</div>
</div>
<?php endif; ?>
<script src="/assets/js/page_annonce.js" defer></script>
<script defer>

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

document.getElementById("login-container").addEventListener("click",function(e){e.target.closest(".login")||toggleLoginContainer()});let phoneNumber = '<?php echo $formattedPhoneNumber; ?>';<?php if ($listingData['telephone'] != "781610147") : ?>document.getElementById("numero").addEventListener("click",function(){this.innerText===phoneNumber?window.location.href="tel:+"+phoneNumber.replace(/\D/g,""):this.innerText=phoneNumber});<?php endif; ?>
</script>
<footer>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php';  ?>
</body>
</html>
<?php
$connection->close();
?>