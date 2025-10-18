<?php
// Fetch user ID
$user_id = $_SESSION['user_id'];

// Define categories and their corresponding types
$categories = [
'all' => 'Tous',  // New option to show all notifications
'annonce' => ['Listing_Boosted', 'Listing_Rejected', 'Listing_Approved'],
'paiement' => ['Payment_Successful', 'Payment_Failed', 'Subscription_Expired', 'Subscription_Renewed'],
'utilisateur' => ['Password_Reset', 'Account_Suspended'],
'generale' => ['Website_Update', 'Promotion_Offer', 'News_Announcement'],
];

// Define display labels for categories
$categoryLabels = [
'all' => 'Tous',
'annonce' => 'Annonce',
'paiement' => 'Paiement',
'utilisateur' => 'Utilisateur',
'generale' => 'Générale',
];

// Count unread notifications for each category
$unreadCounts = [];

// Loop through each category to count unread notifications
foreach ($categories as $key => $types) {
if ($key === 'all') {
// Count all unread notifications for "Tous"
$sql = "SELECT COUNT(*) as unread_count FROM user_notifications WHERE (user_id = ? OR user_id IS NULL) AND status = 'unread'";
$stmt = $connection->prepare($sql);
$stmt->bind_param("i", $user_id);
} else {
// Count unread notifications for specific categories
$placeholders = implode(',', array_fill(0, count($types), '?'));
$sql = "SELECT COUNT(*) as unread_count FROM user_notifications WHERE (user_id = ? OR user_id IS NULL) AND status = 'unread' AND type IN ($placeholders)";
$stmt = $connection->prepare($sql);
$params = array_merge([$user_id], $types);
$stmt->bind_param("i" . str_repeat("s", count($types)), ...$params);
}

$stmt->execute();
$result = $stmt->get_result();
$unreadCounts[$key] = $result->fetch_assoc()['unread_count'];
$stmt->close();
}

// Fetch user notifications with pagination and type filtering
$notificationsPerPage = 10;
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $notificationsPerPage;
$typeFilter = isset($_GET['type']) ? $_GET['type'] : '';

$filterTypes = [];
if ($typeFilter !== 'all' && array_key_exists($typeFilter, $categories)) {
$filterTypes = $categories[$typeFilter];
}

// Query for notifications with pagination and type filter
$sql = "SELECT * FROM user_notifications WHERE (user_id = ? OR user_id IS NULL)";
$params = [$user_id];
$typesString = 'i';

if (!empty($filterTypes)) {
$placeholders = implode(',', array_fill(0, count($filterTypes), '?'));
$sql .= " AND type IN ($placeholders)";
$params = array_merge($params, $filterTypes);
$typesString .= str_repeat('s', count($filterTypes));
}

$sql .= " ORDER BY created_at DESC LIMIT ?, ?";
$params[] = $offset;
$params[] = $notificationsPerPage;
$typesString .= 'ii';

$stmt = $connection->prepare($sql);
$stmt->bind_param($typesString, ...$params);
$stmt->execute();
$result = $stmt->get_result();

// Define total notifications count for pagination
$totalNotificationsQuery = "SELECT COUNT(*) as total_count FROM user_notifications WHERE (user_id = ? OR user_id IS NULL)";
$paramsTotal = [$user_id];
$typesTotalString = 'i';

if (!empty($filterTypes)) {
$placeholders = implode(',', array_fill(0, count($filterTypes), '?'));
$totalNotificationsQuery .= " AND type IN ($placeholders)";
$paramsTotal = array_merge($paramsTotal, $filterTypes);
$typesTotalString .= str_repeat('s', count($filterTypes));
}

$stmtTotal = $connection->prepare($totalNotificationsQuery);
$stmtTotal->bind_param($typesTotalString, ...$paramsTotal);
$stmtTotal->execute();
$totalResult = $stmtTotal->get_result();
$totalNotifications = $totalResult->fetch_assoc()['total_count'];
$stmtTotal->close();

// Calculate total pages
$totalPages = ceil($totalNotifications / $notificationsPerPage);

$typeToCategory = [];
foreach ($categories as $category => $types) {
if ($category !== 'all') {
foreach ($types as $type) {
$typeToCategory[$type] = $category;
}
}
}

?><div class="notification-menu">
<?php foreach ($categories as $key => $types): ?>
<a href="?rel=alertes&type=<?= htmlspecialchars($key); ?>" class="<?= ($typeFilter === $key) ? 'active' : ''; ?>"><?= htmlspecialchars($categoryLabels[$key]); ?><?php if ($unreadCounts[$key] > 0): ?><span class="nt-badge" id="nt-badge-<?= htmlspecialchars($key); ?>"><?= $unreadCounts[$key]; ?></span><?php endif; ?></a>
<?php endforeach; ?>
</div>
<div class="notification-list">
<?php if ($result->num_rows > 0): ?>
<?php while ($row = $result->fetch_assoc()): ?>
<?php
// Determine the category based on the notification type
$categoryKey = isset($typeToCategory[$row['type']]) ? $typeToCategory[$row['type']] : 'all';
?>
<div class="notification-item <?= ($row['status'] === 'unread') ? 'unread' : 'read'; ?>" id="notification-<?= $row['id']; ?>">
<p><?= htmlspecialchars($row['message']); ?></p>
<span><?= date('d M Y, H:i', strtotime($row['created_at'])); ?></span>
<?php if (!empty($row['link'])): ?>
<a href="<?= htmlspecialchars($row['link']); ?>" class="notification-link">Voir Détails</a>
<?php endif; ?>
<?php if ($row['status'] === 'unread'): ?>
<button onclick="mark_as_read(<?= $row['id']; ?>, '<?= htmlspecialchars($categoryKey); ?>')" class="mark-read">Marquer comme Lu</button>
<?php endif; ?>
</div>
<?php endwhile; ?>
<?php else: ?>
<p>Aucune notification trouvée.</p>
<?php endif; ?>
</div>
<script>
function mark_as_read(notificationId, categoryKey) {
fetch('service/update_notification_status.php', {
method: 'POST',
headers: { 'Content-Type': 'application/json' },
body: JSON.stringify({ id: notificationId })
})
.then(response => response.json())
.then(data => {
if (data.success) {
const notificationElement = document.getElementById('notification-' + notificationId);
notificationElement.classList.remove('unread');
notificationElement.classList.add('read');
const markReadButton = notificationElement.querySelector('.mark-read');
if (markReadButton) markReadButton.remove();

const categoryMainBadge = document.getElementById('nt-badge-all');
if (categoryMainBadge) {
let CtMaincount = parseInt(categoryMainBadge.textContent, 10);
if (CtMaincount > 1) {
categoryMainBadge.textContent = CtMaincount - 1;
} else {
categoryMainBadge.remove();
}
}

const categoryBadge = document.getElementById('nt-badge-' + categoryKey);
if (categoryBadge) {
let count = parseInt(categoryBadge.textContent, 10);
if (count > 1) {
categoryBadge.textContent = count - 1;
} else {
categoryBadge.remove();
}
}

const mainBadge = document.getElementById('alerte-badge');
if (mainBadge) {
let mainCount = parseInt(mainBadge.textContent, 10);
if (mainCount > 1) {
mainBadge.textContent = mainCount - 1;
} else {
mainBadge.remove();
}
}
} else {
alert('Erreur lors de la mise à jour de la notification.');
}
})
.catch(error => console.error('Erreur:', error));
}
</script>
<?php

$page_url = "rel=alertes&type=".htmlspecialchars($typeFilter)."&";

$currentpage = $page;

if($totalPages > 1){

echo '<div class="pagination" id="pagination">';


if ($page > 1) {
echo "<a href=?" . $page_url ."page=" . ($page - 1) . " class=\"pagination-link\">«</a>";
}

$activeClass = ($currentpage == 1) ? ' active' : '';

// Always show link to the first page
echo "<a href=?" . $page_url ."page=1 class=\"pagination-link".$activeClass."\">1</a>";

// Display ellipsis if not on the first page
if ($currentpage > 3) {
echo '<span class=pagination-link>...</span>';
}


for ($i = $currentpage - 1; $i <= ($currentpage + 2); $i++) {
if ($i > 1 && $i < $totalPages) { // Exclude page numbers 3 and 7
$activeClass = ($currentpage == $i) ? ' active' : '';
echo "<a href=?" . $page_url ."page=$i class=\"pagination-link".$activeClass."\">$i</a>";
}
}

// Display ellipsis if not on the last page
if ($currentpage < $totalPages - 2) {
echo '<span class=pagination-link>...</span>';
}

$activeClass = ($currentpage == $totalPages) ? ' active' : '';

if($totalPages > 1){

// Always show link to the last page
echo "<a href=?" . $page_url ."page=$totalPages class=\"pagination-link".$activeClass."\">$totalPages</a>";

if ($page < $totalPages) {
echo "<a href=?" . $page_url ."page=" . ($page + 1) . " class=\"pagination-link".$activeClass."\">»</a>";
}

}

echo '</div>';

}

?>