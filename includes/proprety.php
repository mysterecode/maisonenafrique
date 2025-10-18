<?php
$is_premium = $row['is_premium'];

$check_premium = '';
if ($is_premium == 4) {
    $check_premium = 'diamond-card';
    $premium_label = 'Diamond';
    $premium_badge = 'diamond-badge';
} elseif ($is_premium == 3) {
    $check_premium = 'platinum-card';
    $premium_label = 'Platinum';
    $premium_badge = 'platinum-badge';
} elseif ($is_premium == 2) {
    $check_premium = 'gold-card';
    $premium_label = 'Gold';
    $premium_badge = 'gold-badge';
} elseif ($is_premium == 1) {
    $check_premium = 'premium-card';
    $premium_label = 'Premium';
    $premium_badge = 'premium-badge';
}

$pro = "";

if($check_premium) $pro = " pro";

echo
'<a href="/annonce/'.  $row['url'] .'?action=click" class="real-estate-card '. $check_premium . $pro . '">
<div class="property-image-container">
<img src="' . $row['image_url'] . '" alt="Property Image" class="property-image" loading="lazy" decoding="async">';

if (isset($_SESSION['user_id'])) {
    $userId = isset($_SESSION['user_id']) ? $_SESSION['user_id'] : null;
    $listingId = $row['id'];

    // Check if the listing is already in favorites for the current user
    $favoriteQuery = "SELECT * FROM favorites WHERE user_id = ? AND listing_id = ?";
    $stmtFavorite = $connection->prepare($favoriteQuery);
    $stmtFavorite->bind_param("ii", $userId, $listingId);
    $stmtFavorite->execute();
    $favoriteResult = $stmtFavorite->get_result();
    $favorite = $favoriteResult->num_rows > 0;

    $stmtFavorite->close();

    echo '<button class="favorite-button '. ($favorite ? 'red' : '').'" id="proprety_id_' . $listingId . '" onclick="addToFavorites(' . $listingId . '); event.preventDefault();" aria-label="Ajouter aux favoris"><i class="fas fa-heart"></i></button>';
} else {
    echo '<button class="favorite-button" id="proprety_id_' . $row['id'] . '" onclick="toggleLoginContainer(); event.preventDefault();" aria-label="Ajouter aux favoris"><i class="fas fa-heart"></i></button>';
}

echo'
<div class="sale-rent-label">' . ucfirst($row['typeplan']) . '</div>';
if ($is_premium) echo '<div class="badge '. $premium_badge .'">' . $premium_label . '</div>';
echo'
</div>
<div class="property-info">
<h2 class="property-title">' . $row['typeBien'] . ' à ' . $row['ville'] . '</h2>
<span class="property-price">' . formatPriceWithCurrency($row['prix'], strtolower($row['pays'])) . '</span>
<p class="property-location">' . htmlspecialchars($row['adresse']) . '</p>
<div class="property-features">';
if ($row['typeBien'] !== 'terrain') { 
echo'<span><i class="fas fa-bed"></i> ' . $row['chambre'] . ' Chambre'. ($row['chambre'] > 1 ? '' : '').'</span>';
echo'<span><i class="fas fa-bath"></i> ' . $row['sallebain'] . ' Salle'.($row['sallebain'] > 1 ? "" : ""). ' de bain</span>';
} 
echo'<span><i class="fas fa-expand"></i> '.($row['superficie'] == 0 ? "--" : $row['superficie']).'m²</span>
</div>
</div>
</a>
';
?>