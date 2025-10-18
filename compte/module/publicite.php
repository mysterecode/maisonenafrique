<?php
$user_id = $_SESSION['user_id'];

// Fetch active ads where the listing is in the premium_listings table and not expired
$adQuery = "
SELECT l.id, l.prix, l.adresse, l.is_premium,
   pi.plan_name AS plan_name, pl.start_date, pl.end_date,
   DATEDIFF(pl.end_date, NOW()) AS days_remaining,
   CASE
   WHEN pl.payment_status = 'verified' THEN 'Active'
   WHEN pl.payment_status = 'rejected' THEN 'Rejeté'
   ELSE 'En attente de vérification'
   END AS statut,
   (SELECT image_url FROM listing_images WHERE listing_id = l.id AND image_order = 1 LIMIT 1) AS main_image,
   (SELECT COUNT(*) FROM listing_analytics
WHERE listing_id = l.id
AND interaction_type = 'impression'
AND view_date BETWEEN pl.start_date AND pl.end_date) AS total_impressions,
   (SELECT COUNT(*) FROM listing_analytics
WHERE listing_id = l.id
AND interaction_type = 'click'
AND view_date BETWEEN pl.start_date AND pl.end_date) AS total_clicks,
   (SELECT COUNT(*) FROM listing_analytics
WHERE listing_id = l.id
AND interaction_type = 'view'
AND view_date BETWEEN pl.start_date AND pl.end_date) AS total_views
FROM listings l
INNER JOIN premium_listings pl ON pl.listing_id = l.id
LEFT JOIN premium_plans pi ON pl.premium_plan_id = pi.id
WHERE l.email = (SELECT email FROM users WHERE id = ?)
AND l.statut = 'online'
AND (pl.end_date IS NULL OR pl.end_date >= NOW())
ORDER BY pl.start_date DESC";

$stmt = $connection->prepare($adQuery);
$stmt->bind_param("s", $user_id);
$stmt->execute();
$active_ads = $stmt->get_result();

// Set the number of ads to display per page
$adsPerPage = 10;

// Get the current page number from the URL, defaulting to 1 if not set
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $adsPerPage;

// Fetch all old ads from the database with pagination
$old_ads_query = "
SELECT l.id, l.prix, l.adresse, l.is_premium,
   pi.plan_name AS plan_name, pl.start_date, pl.end_date,
   DATEDIFF(pl.end_date, NOW()) AS days_remaining,
   CASE
   WHEN pl.payment_status = 'verified' THEN 'Active'
   WHEN pl.payment_status = 'rejected' THEN 'Rejeté'
   ELSE 'En attente de vérification'
   END AS statut,
   (SELECT image_url FROM listing_images WHERE listing_id = l.id AND image_order = 1 LIMIT 1) AS main_image,
   (SELECT COUNT(*) FROM listing_analytics
WHERE listing_id = l.id
AND interaction_type = 'impression'
AND view_date BETWEEN pl.start_date AND pl.end_date) AS total_impressions,
   (SELECT COUNT(*) FROM listing_analytics
WHERE listing_id = l.id
AND interaction_type = 'click'
AND view_date BETWEEN pl.start_date AND pl.end_date) AS total_clicks,
   (SELECT COUNT(*) FROM listing_analytics
WHERE listing_id = l.id
AND interaction_type = 'view'
AND view_date BETWEEN pl.start_date AND pl.end_date) AS total_views
FROM listings l
INNER JOIN premium_listings pl ON pl.listing_id = l.id
LEFT JOIN premium_plans pi ON pl.premium_plan_id = pi.id
WHERE l.email = (SELECT email FROM users WHERE id = ?)
AND l.statut = 'online'
AND pl.end_date < NOW()
ORDER BY pl.start_date DESC
LIMIT ? OFFSET ?";

$stmt = $connection->prepare($old_ads_query);
$stmt->bind_param("sii", $user_id, $adsPerPage, $offset);
$stmt->execute();
$old_ads_result = $stmt->get_result();

$count_old_ads_query = "
SELECT count(*) as total
FROM listings l
INNER JOIN premium_listings pl ON pl.listing_id = l.id
LEFT JOIN premium_plans pi ON pl.premium_plan_id = pi.id
WHERE l.email = (SELECT email FROM users WHERE id = ?)
AND l.statut = 'online'
AND pl.end_date < NOW()";

$stmt = $connection->prepare($count_old_ads_query);
$stmt->bind_param("s", $user_id);
$stmt->execute();

// Fetch the result as an associative array
$result = $stmt->get_result()->fetch_assoc();

// Access the 'total' column
$total_ads = $result['total'];

$totalPages = ceil($total_ads / $adsPerPage);
?>
<div class="pub-dashboard">
<h2 class="pub-dashboard-title">Gérer les Publicités</h2>
<div class="pub-cards">
<div class="pub-card pub-overview-card">
<h3><i class="fa-solid fa-bullhorn"></i> Aperçu des Campagnes Actuelles</h3>
<div class="pub-ad-table-ctn">
<table class="pub-ad-table">
<thead>
<tr>
<th>Statut</th>
<th>ID</th>
<th>Image</th>
<th>Adresse</th>
<th>Prix</th>
<th>Plan</th>
<th>Début</th>
<th>Fin</th>
<th>Impressions</th>
<th>Clics</th>
<th>Visites</th>
<th>Engagement</th>
<th>Action</th>
</tr>
</thead>
<tbody>
<?php if ($active_ads->num_rows > 0) : ?>
<?php while ($ad = $active_ads->fetch_assoc()) : ?>
<?php
$engagement = ($ad['total_impressions'] > 0) ? ($ad['total_clicks'] / $ad['total_impressions']) * 100 : 0;
$statutColor = ($ad['statut'] == 'Active') ? 'color: #28a745;' :
               (($ad['statut'] == 'Rejeté') ? 'color: #dc3545;' : 'color: #ffc107;');
?>
<tr class="pub-ad-row">
<td style="<?php echo $statutColor; ?>"><?php echo htmlspecialchars($ad['statut']); ?></td>
<td><?php echo htmlspecialchars($ad['id']); ?></td>
<td>
<?php if ($ad['main_image']) : ?>
<img src="<?php echo htmlspecialchars($ad['main_image']); ?>" alt="Image de l'annonce" style="width: 50px; height: auto; border-radius: 8px;">
<?php else : ?>
<span>Aucune image</span>
<?php endif; ?>
</td>
<td><?php echo htmlspecialchars($ad['adresse']); ?></td>
<td><?php echo number_format($ad['prix']); ?> FCFA</td>
<td><?php echo htmlspecialchars($ad['plan_name']); ?></td>
<td><?php echo date('d/m/Y', strtotime($ad['start_date'])); ?></td>
<td><?php echo $ad['end_date'] ? date('d/m/Y', strtotime($ad['end_date'])) : "-"; ?></td>
<td><?php echo number_format($ad['total_impressions']); ?></td>
<td><?php echo number_format($ad['total_clicks']); ?></td>
<td><?php echo number_format($ad['total_views']); ?></td>
<td>
<div class="pub-engagement-bar">
<div class="pub-engagement-fill" style="width: <?php echo $engagement; ?>%;"></div>
</div>
<span><?php echo number_format($engagement, 2) . '%'; ?></span>
</td>
<td>
<a href="promo/?boost_annonce=<?php echo htmlspecialchars($ad['id']); ?>" class="promote-btn">Renouveler</a>
</td>
</tr>
<?php endwhile; ?>
<?php else : ?>
<tr>
<td colspan="11">Aucune publicité active trouvée.</td>
</tr>
<?php endif; ?>
</tbody>
</table>
</div>
</div>
<div class="pub-card pub-old-ads-card" id=pub-old-ads-card>
<h3><i class="fa-solid fa-history"></i> Annonces Archivées</h3>
<div class="pub-ad-table-ctn">
<table class="pub-ad-table">
<thead>
<tr>
<th>ID</th>
<th>Image</th>
<th>Adresse</th>
<th>Prix</th>
<th>Plan</th>
<th>Début</th>
<th>Fin</th>
<th>Impressions</th>
<th>Clics</th>
<th>Visites</th>
<th>Engagement</th>
<th>Action</th>
</tr>
</thead>
<tbody>
<?php if ($old_ads_result->num_rows > 0) : ?>
<?php while ($ad = $old_ads_result->fetch_assoc()) : ?>
<?php
$engagement = ($ad['total_impressions'] > 0) ? ($ad['total_clicks'] / $ad['total_impressions']) * 100 : 0;
?>
<tr class="pub-ad-row">
<td><?php echo htmlspecialchars($ad['id']); ?></td>
<td>    
<?php if ($ad['main_image']) : ?>
<img src="<?php echo htmlspecialchars($ad['main_image']); ?>" alt="Image de l'annonce" style="width: 50px; height: auto; border-radius: 8px;">
<?php else : ?>
<span>Aucune image</span>
<?php endif; ?>
</td>
<td><?php echo htmlspecialchars($ad['adresse']); ?></td>
<td><?php echo number_format($ad['prix']); ?> FCFA</td>
<td><?php echo htmlspecialchars($ad['plan_name']); ?></td>
<td><?php echo date('d/m/Y', strtotime($ad['start_date'])); ?></td>
<td><?php echo date('d/m/Y', strtotime($ad['end_date'])); ?></td>
<td><?php echo number_format($ad['total_impressions']); ?></td>
<td><?php echo number_format($ad['total_clicks']); ?></td>
<td><?php echo number_format($ad['total_views']); ?></td>
<td>
<div class="pub-engagement-bar">
<div class="pub-engagement-fill" style="width: <?php echo $engagement; ?>%;"></div>
</div>
<span><?php echo number_format($engagement, 2) . '%'; ?></span>
</td>
<td>
<a href="promo/?boost_annonce=<?php echo htmlspecialchars($ad['id']); ?>" class="promote-btn">Renouveler</a>
</td>
</tr>
<?php endwhile; ?>
<?php else : ?>
<tr>
<td colspan="10">Aucune annonce archivée trouvée.</td>
</tr>
<?php endif; ?>
</tbody>
</table>
</div>
<?php

$currentpage = $page;

if($totalPages > 1){

echo '<div class="pagination" id="pagination">';


if ($page > 1) {
echo "<a href=?rel=publicites&page=" . ($page - 1) . "#pub-old-ads-card class=\"pagination-link\">«</a>";
}

$activeClass = ($currentpage == 1) ? ' active' : '';

// Always show link to the first page
echo "<a href=?rel=publicites&page=1#pub-old-ads-card class=\"pagination-link".$activeClass."\">1</a>";

// Display ellipsis if not on the first page
if ($currentpage > 3) {
echo '<span class=pagination-link>...</span>';
}


for ($i = $currentpage - 1; $i <= ($currentpage + 2); $i++) {
if ($i > 1 && $i < $totalPages) { // Exclude page numbers 3 and 7
$activeClass = ($currentpage == $i) ? ' active' : '';
echo "<a href=?rel=publicites&page=$i#pub-old-ads-card class=\"pagination-link".$activeClass."\">$i</a>";
}
}

// Display ellipsis if not on the last page
if ($currentpage < $totalPages - 2) {
echo '<span class=pagination-link>...</span>';
}

$activeClass = ($currentpage == $totalPages) ? ' active' : '';

if($totalPages > 1){

// Always show link to the last page
echo "<a href=?rel=publicites&page=$totalPages#pub-old-ads-card class=\"pagination-link".$activeClass."\">$totalPages</a>";

if ($page < $totalPages) {
echo "<a href=?rel=publicites&page=" . ($page + 1) . "#pub-old-ads-card class=\"pagination-link".$activeClass."\">»</a>";
}

}

echo '</div>';

}

?>
</div>
</div>
</div>