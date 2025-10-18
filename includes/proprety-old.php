echo '
<a href="logement/' . $row['url'] . '">
<div class="proprety">
<img class="proprety-image" src="' . $row['image_url'] . '" alt="Image de l\'annonce" loading="lazy">
<span class="proprety-image-typeplan">' . ($row['typeplan'] === 'louer' ? 'Location' : 'Vente') . '</span>';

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

        echo '<i class="fas fa-heart proprety-favorite-icon ' . ($favorite ? 'red' : '') . '" id="proprety_id_' . $listingId . '"  onclick="addToFavorites(' . $listingId . '); event.preventDefault();"  aria-label="Ajouter aux favoris"></i>';
    } else {
        echo '<i class="fas fa-heart proprety-favorite-icon" id="proprety_id_' . $row['id'] . '" onclick="toggleLoginContainer(); event.preventDefault();"  aria-label="Ajouter aux favoris"></i>';
    }

    echo '<div class="proprety-info">
<span class="info-type">' . $row['typeBien'] . ' à ' . $row['ville'] . '</span><br>
<span class="proprety-price">' . formatPriceWithCurrency($row['prix'], strtolower($row['pays'])) . '</span>
<span class="address">' . htmlspecialchars($row['adresse']) . '</span>
<table class="property-table">
<tr>';
if ($row['typeBien'] !== 'terrain') {
echo'
<td><i class="fas fa-bed"></i> ' . $row['chambre'] . ' <br> Chambre</td>
<td><i class="fas fa-bath"></i> ' . $row['sallebain'] . ' <br> Salle de bain</td>
';
}
echo '<td>' . ($row['superficie'] == 0 ? "--" : '<i class="fas fa-ruler icon-in"></i>' . $row['superficie'] . ' m2') .'<br> Superficie</td>
</tr>
</table>
</div>
</div>
</a>';