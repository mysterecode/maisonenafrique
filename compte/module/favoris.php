<?php

$user_id = $_SESSION['user_id'];

// Pagination settings
$propertiesPerPage = 15;
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $propertiesPerPage;


// Fetch user properties with pagination
$sql = "SELECT listings.*, listing_images.image_url
        FROM favorites
        INNER JOIN listings ON favorites.listing_id = listings.id
        LEFT JOIN listing_images ON listings.id = listing_images.listing_id AND listing_images.image_order = 1
        WHERE favorites.user_id = ?
        ORDER BY favorites.id DESC
        LIMIT ?, ?";

$stmt = $connection->prepare($sql);
$stmt->bind_param("iii", $user_id, $offset, $propertiesPerPage);
$stmt->execute();
$result = $stmt->get_result();

?>
<div class="pub-dashboard">
<div class="pub-cards">
<div class="pub-card pub-overview-card">
<h3>Ma Sélection de Biens Préférés</h3>
<div class=proprety-container>
<?php if ($result->num_rows > 0): ?>
<?php while ($row = $result->fetch_assoc()): ?>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/proprety.php'; ?>
<?php endwhile; ?>
<?php else: ?>
<div class="no-favorites">
<i class="fa-solid fa-heart-broken"></i>
<h2>Aucune propriété favorite trouvée.</h2>
<p>Commencez à explorer nos annonces et ajoutez vos favoris pour les retrouver facilement.</p>
<a href="/annonce/" class="btn btn-primary">Voir toutes les annonces</a>
</div>
<?php endif; ?>
</div>
<?php

// Pagination controls
$totalPropertiesQuery = "SELECT count(*) as total
                        FROM favorites
                        INNER JOIN listings ON favorites.listing_id = listings.id
                        LEFT JOIN listing_images ON listings.id = listing_images.listing_id AND listing_images.image_order = 1
                        WHERE favorites.user_id = ?";
$totalStmt = $connection->prepare($totalPropertiesQuery);
$totalStmt->bind_param("i", $user_id);
$totalStmt->execute();
$totalResult = $totalStmt->get_result();
$totalProperties = $totalResult->fetch_assoc()['total'];
$totalPages = ceil($totalProperties / $propertiesPerPage);


$currentpage = $page;

if($totalPages > 1){

echo '<div class="pagination" id="pagination">';


    if ($page > 1) {
        echo "<a href=?rel=favoris&page=" . ($page - 1) . " class=\"pagination-link\">«</a>";
    }

    $activeClass = ($currentpage == 1) ? ' active' : '';

    // Always show link to the first page
    echo "<a href=?rel=favoris&page=1 class=\"pagination-link".$activeClass."\">1</a>";

    // Display ellipsis if not on the first page
    if ($currentpage > 3) {
        echo '<span class=pagination-link>...</span>';
    }


    for ($i = $currentpage - 1; $i <= ($currentpage + 2); $i++) {
        if ($i > 1 && $i < $totalPages) { // Exclude page numbers 3 and 7
            $activeClass = ($currentpage == $i) ? ' active' : '';
            echo "<a href=?rel=favoris&page=$i class=\"pagination-link".$activeClass."\">$i</a>";
        }
    }

    // Display ellipsis if not on the last page
    if ($currentpage < $totalPages - 2) {
        echo '<span class=pagination-link>...</span>';
    }

    $activeClass = ($currentpage == $totalPages) ? ' active' : '';

    if($totalPages > 1){

    // Always show link to the last page
    echo "<a href=?rel=favoris&page=$totalPages class=\"pagination-link".$activeClass."\">$totalPages</a>";

    if ($page < $totalPages) {
        echo "<a href=?rel=favoris&page=" . ($page + 1) . " class=\"pagination-link".$activeClass."\">»</a>";
    }

    }

    echo '</div>';

}

$stmt->close();
$totalStmt->close();
?>
</div>
</div>
</div>
<style>
@media (max-width:768px){.pub-dashboard {padding: 0;}.real-estate-card {width: -webkit-fill-available}}
</style>
<script src="https://code.jquery.com/jquery-3.6.4.min.js" defer></script>
<script>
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