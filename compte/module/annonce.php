<?php
$user_id = $_SESSION['user_id'];
$addressFilter = isset($_GET['address']) ? $_GET['address'] : '';
$statusFilter = isset($_GET['status']) ? $_GET['status'] : 'all';
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;

$limit = 16;
$offset = ($page - 1) * $limit;

// Active listings query with filters
$listingsQuery = "SELECT l.id, l.prix, l.chambre, l.sallebain, l.adresse, li.image_url, l.is_premium, l.url,
                  l.statut, l.listing_date,
                  (SELECT COUNT(*) FROM listing_analytics WHERE listing_id = l.id AND interaction_type = 'view' ) AS total_visitors,
                  (SELECT COUNT(*) FROM listing_analytics WHERE listing_id = l.id AND DATE(view_date) = CURDATE() AND interaction_type = 'view' ) AS today_visitors
                  FROM listings l
                  LEFT JOIN listing_images li ON l.id = li.listing_id AND li.image_order = 1
                  WHERE l.email = (SELECT email FROM users WHERE id = ?)";

$countQuery = "SELECT COUNT(*)
                FROM listings l
                LEFT JOIN listing_images li ON l.id = li.listing_id AND li.image_order = 1
                WHERE l.email = (SELECT email FROM users WHERE id = ?)";

// Apply address filter if present
if ($addressFilter !== '') {

    $search = $addressFilter;

    $search = str_replace([',', '-', "'"], ' ', $search);

    // Split the search string into an array of keywords
    $keywords = explode(' ', $search);

    // Create an array to store individual LIKE conditions for each keyword
    $likeConditions = [];

    // Iterate through the keywords and create LIKE conditions
    foreach ($keywords as $keyword) {
        $likeConditions[] = "(adresse LIKE '%$keyword%' OR ville LIKE '%$keyword%' OR pays LIKE '%$keyword%')";
    }

    // Combine the LIKE conditions with OR
    $conditions[] = '(' . implode(' AND ', $likeConditions) . ')';


    $listingsQuery .= " AND " . implode(' AND ', $conditions);
    $countQuery .= " AND " . implode(' AND ', $conditions);
}

// Apply status filter if present
if ($statusFilter == 'active' || $statusFilter == 'inactive') {
    $statusFilter =  $statusFilter == 'active' ? 'online' : 'offline';
    $listingsQuery .= " AND l.statut = ?";
    $countQuery .= " AND l.statut = ?";
}

if($statusFilter == 'premium') {
    $listingsQuery .= ' AND is_premium >= 1';
    $countQuery .= ' AND is_premium >= 1';
}

$listingsQuery .= " ORDER BY l.is_premium DESC, l.id DESC LIMIT ? OFFSET ?";

$stmt = $connection->prepare($listingsQuery);

// Bind parameters dynamically
$params = [$user_id];
$params_total = [$user_id];

if ($statusFilter !== 'all' && $statusFilter !== 'premium') {
    $params[] = $statusFilter;
    $params_total[] = $statusFilter;
}

$params[] = $limit;
$params[] = $offset;
$stmt->bind_param(str_repeat("s", count($params)), ...$params);

$stmt->execute();
$active_listings = $stmt->get_result();

// Count total listings for pagination
$countStmt = $connection->prepare($countQuery);
$countStmt->bind_param(str_repeat("s", count($params_total)), ...$params_total);
$countStmt->execute();
$countResult = $countStmt->get_result();
$totalListings = $countResult->fetch_array()[0];
$totalPages = ceil($totalListings / $limit);
?>
<div class="dashboard">
<h2 class=a-title>Gérer les Annonces</h2>
<form method="GET" class="a-filters">
<input type="hidden" name=rel value=annonce>
<input type="text" name="address" placeholder="Rechercher par adresse..." value="<?php echo htmlspecialchars($addressFilter); ?>" autocomplete=address>
<select name="status">
<option value="all" <?php if ($statusFilter === 'all') echo 'selected'; ?>>Tous</option>
<option value="active" <?php if ($statusFilter === 'active') echo 'selected'; ?>>Actifs</option>
<option value="inactive" <?php if ($statusFilter === 'inactive') echo 'selected'; ?>>Inactifs</option>
<option value="premium" <?php if ($statusFilter === 'premium') echo 'selected'; ?>>Premium</option>
</select>
<button type="submit">Filtrer</button>
</form>
<div class="a-listings">
<?php if ($active_listings->num_rows > 0) : ?>
<?php while ($listing = $active_listings->fetch_assoc()) :

// Date calculations
$listingDate = new DateTime($listing['listing_date']);
$currentDate = new DateTime();
$activeDays = $currentDate->diff($listingDate)->days;
$formattedDate = date('d M Y', strtotime($listing['listing_date']));

// Status handling
$status = $listing['statut'];
$statusTranslation = '';
$statusClass = '';

switch ($status) {
    case 'online': $statusTranslation = 'En ligne'; $statusClass = 'status-online'; break;
    case 'offline': $statusTranslation = 'En cours de vérification'; $statusClass = 'status-offline'; break;
    case 'paused': $statusTranslation = 'Pause'; $statusClass = 'status-paused'; break;
    case 'rejected': $statusTranslation = 'Suspendue'; $statusClass = 'status-suspended'; break;
    default: $statusTranslation = 'Inconnu'; $statusClass = 'status-unknown';
}

// Premium handling
$is_premium = $listing['is_premium'];
$check_premium = $premium_label = '';

if ($is_premium == 4) { $check_premium = 'a-diamond-card'; $premium_label = 'Diamond'; }
elseif ($is_premium == 3) { $check_premium = 'a-platinum-card'; $premium_label = 'Platinum'; }
elseif ($is_premium == 2) { $check_premium = 'a-gold-card'; $premium_label = 'Gold'; }
elseif ($is_premium == 1) { $check_premium = 'a-premium-card'; $premium_label = 'Premium'; }
?>
<div class="a-listing <?php echo $check_premium; ?>">
<?php if ($is_premium > 0) : ?>
<span class="premium-label"><?php echo $premium_label; ?></span>
<?php endif; ?>
<div class="a-listing-main">
<img src="<?php echo htmlspecialchars($listing['image_url']); ?>" alt="Image de la propriété">
<div class="a-listing-info">
<h3><?php echo number_format($listing['prix']); ?> FCFA</h3>
<p><?php echo $listing['chambre']; ?> chambres, <?php echo $listing['sallebain']; ?> salles de bain</p>
<p><i class="fa-solid fa-location-dot icon-loc"></i> <?php echo htmlspecialchars($listing['adresse']); ?></p>
<p class="status <?php echo $statusClass; ?>"><?php echo ucfirst($statusTranslation); ?></p>
</div>
</div>
<div class="a-listing-bm">
<div class="a-listing-metrics">
<p><i class="fa fa-eye a-view-icon"></i> <?php echo $listing['total_visitors']; ?> visites | <?php echo $listing['today_visitors']; ?> aujourd'hui</p>
<p>Actif depuis: <?php echo $activeDays; ?> jours</p>
<p>Date d'ajout: <?php echo $formattedDate; ?></p>
</div>
<div class="a-listing-actions">
<?php if($status == 'rejected'): ?>
<button class="delete-proprety-btn" onclick='deleteProduct(<?php echo $listing['id']; ?>)'>Supprimer</button>
<?php else: ?><a href="/annonce/<?php echo $listing['url']; ?>" class="visit-btn">Consulter</a>
<?php if ($status == 'paused') : ?>
<button class="activate-btn" onclick='activatedProprety(<?php echo $listing['id']; ?>)'>Activer</button>
<?php elseif($is_premium < 1): ?>
<button class="deactivate-btn" onclick='ShowDeleteContainer(<?php echo $listing['id']; ?>)'>Désactiver</button>
<?php endif; ?>
<!--<a href="promo/?boost_annonce=<?php echo $listing['id']; ?>" class="promote-btn"><?php echo $is_premium > 0 ? 'Prolonger Boost' : 'Booster'; ?></a>-->
<button class="share-button" onclick=shareProperty('https://www.masionenafrique.com/annonce/<?php echo $listing['url']; ?>')><i class="fa-solid fa-paper-plane"></i></button>
<?php endif; ?>
</div>
</div>
</div>
<?php endwhile; ?>
<script src=/assets/js/compte.js></script>
<?php else : ?>
<div class="no-listings">
<i class="fa-solid fa-folder-open"></i>
<p>Vous n'avez actuellement aucune annonce active avec ces critères.</p>
<a href="publier-une-annonce.php" class="publish-btn">Publier une annonce</a>
</div>
<?php endif; ?>
</div>
<br>
<?php

$a_p_url = "rel=annonce&";

if($addressFilter) $a_p_url .= "address=" . urlencode($addressFilter) . "&";

if($statusFilter) $a_p_url .= "status=" . urlencode($statusFilter) . "&";

$currentpage = $page;

if($totalPages > 1){

echo '<div class="pagination" id="pagination">';


    if ($page > 1) {
        echo "<a href=?" .$a_p_url . "page=" . ($page - 1) . " class=\"pagination-link\">«</a>";
    }

    $activeClass = ($currentpage == 1) ? ' active' : '';

    // Always show link to the first page
    echo "<a href=?" .$a_p_url . "page=1 class=\"pagination-link".$activeClass."\">1</a>";

    // Display ellipsis if not on the first page
    if ($currentpage > 3) {
        echo '<span class=pagination-link>...</span>';
    }


    for ($i = $currentpage - 1; $i <= ($currentpage + 2); $i++) {
        if ($i > 1 && $i < $totalPages) { // Exclude page numbers 3 and 7
            $activeClass = ($currentpage == $i) ? ' active' : '';
            echo "<a href=?" .$a_p_url . "page=$i class=\"pagination-link".$activeClass."\">$i</a>";
        }
    }

    // Display ellipsis if not on the last page
    if ($currentpage < $totalPages - 2) {
        echo '<span class=pagination-link>...</span>';
    }

    $activeClass = ($currentpage == $totalPages) ? ' active' : '';

    if($totalPages > 1){

    // Always show link to the last page
    echo "<a href=?" .$a_p_url . "page=$totalPages class=\"pagination-link".$activeClass."\">$totalPages</a>";

    if ($page < $totalPages) {
        echo "<a href=?" .$a_p_url . "page=" . ($page + 1) . " class=\"pagination-link".$activeClass."\">»</a>";
    }

    }

    echo '</div>';

}

?>
</div>