<?php
// Pagination setup
$itemsPerPage = 10;  // Define how many listings per page
$currentPage = isset($_GET['page']) ? (int)$_GET['page'] : 1;  // Current page, default to 1 if not set
$offset = ($currentPage - 1) * $itemsPerPage;  // Calculate the offset for the SQL query

// Query to get total number of listings with status 'offline' or 'paused'
$totalListingsQuery = "SELECT COUNT(*) as total FROM listings WHERE statut IN ('offline', 'paused')";
$totalListingsResult = mysqli_query($connection, $totalListingsQuery);
$totalListings = mysqli_fetch_assoc($totalListingsResult)['total'];
$totalPages = ceil($totalListings / $itemsPerPage);  // Calculate total pages

// Query to get listings with status 'offline' or 'paused', with pagination
$sql = "SELECT id, email, adresse, description, prix, chambre, sallebain, typeplan, typesejour, pays, ville, statut, date, url
FROM listings
WHERE statut IN ('offline', 'paused')
ORDER BY date DESC
LIMIT $itemsPerPage OFFSET $offset";

$result = mysqli_query($connection, $sql);
?>
<div class="listings-management">
<h2>Listings Management</h2>
<div class="table-ctn">
<table class="listings-table">
<thead>
<tr>
<th>View listings</th>
<th>Address</th>
<th>Status</th>
<th>User</th>
<th>Date Posted</th>
<th>Price</th>
<th>Actions</th>
</tr>
</thead>
<tbody>
<?php while ($row = mysqli_fetch_assoc($result)) { ?>
<tr>
<td><div class="view-listings-btn-container"><button onclick="openIframe('annonce.php?url=<?php echo htmlspecialchars($row['url']); ?>')" class="view-listings-btn">view</button></div></td>
<td><?php echo htmlspecialchars($row['adresse']); ?></td>
<td>
<span class="status <?php echo htmlspecialchars($row['statut']); ?>">
<?php echo ucfirst(htmlspecialchars($row['statut'])); ?>
</span>
</td>
<td><?php echo htmlspecialchars($row['email']); ?></td>
<td><?php echo htmlspecialchars($row['date']); ?></td>
<td><?php echo number_format($row['prix']); ?> FCFA</td>
<td>
<?php if ($row['statut'] == 'offline') { ?>
<button class="action-btn approve" onclick="updateStatus(<?php echo $row['id']; ?>, 'online')">Approve</button>
<button class="action-btn reject" onclick="openRejectionPopup(<?php echo $row['id']; ?>)">Reject</button>
<?php } else { ?>
<button class="action-btn paused" disabled>Paused</button>
<?php } ?>
</td>
</tr>
<?php } ?>
</tbody>
</table>
</div>
<div class="pagination">
<?php if ($currentPage > 1): ?>
<a href="?menu=listings&target=listings&page=<?php echo $currentPage - 1; ?>" class="pagination-btn">Previous</a>
<?php endif; ?>
<?php for ($page = 1; $page <= $totalPages; $page++): ?>
<a href="?menu=listings&target=listings&page=<?php echo $page; ?>" class="pagination-btn <?php echo $page == $currentPage ? 'active' : ''; ?>">
<?php echo $page; ?>
</a>
<?php endfor; ?>
<?php if ($currentPage < $totalPages): ?>
<a href="?menu=listings&target=listings&page=<?php echo $currentPage + 1; ?>" class="pagination-btn">Next</a>
<?php endif; ?>
</div>
</div>
<div id="rejection-popup" class="popup-overlay" style="display: none;">
<div class="popup-content">
<h3>Motif du rejet</h3>
<select id="rejection-reason">
<option value="">-- Sélectionnez un motif --</option>
<option value="La description de l'annonce ne respecte pas les directives de notre plateforme.">La description de l'annonce ne respecte pas les directives de notre plateforme.</option>
<option value="Les informations fournies ne sont pas complètes ou sont incorrectes.">Les informations fournies ne sont pas complètes ou sont incorrectes.</option>
<option value="Le prix indiqué est irréaliste et nécessite une révision.">Le prix indiqué est irréaliste et nécessite une révision.</option>
<option value="Les photos associées à l'annonce ne respectent pas nos normes de qualité.">Les photos associées à l'annonce ne respectent pas nos normes de qualité.</option>
<option value="Le type de bien indiqué ne correspond pas aux catégories acceptées.">Le type de bien indiqué ne correspond pas aux catégories acceptées.</option>
<option value="L'état du bien ne correspond pas à la description fournie.">L'état du bien ne correspond pas à la description fournie.</option>
<option value="La localisation du bien ne correspond pas à celle indiquée dans l'annonce.">La localisation du bien ne correspond pas à celle indiquée dans l'annonce.</option>
<option value="Le bien n'est plus disponible à la vente ou à la location.">Le bien n'est plus disponible à la vente ou à la location.</option>
<option value="L'annonce contient des informations personnelles non autorisées.">L'annonce contient des informations personnelles non autorisées.</option>
<option value="L'annonce fait la promotion de services illégaux ou dangereux.">L'annonce fait la promotion de services illégaux ou dangereux.</option>
<option value="Le titre de l'annonce est trompeur ou ne correspond pas au contenu de l'annonce.">Le titre de l'annonce est trompeur ou ne correspond pas au contenu de l'annonce.</option>
<option value="L'annonce contient des liens vers des sites externes non autorisés.">L'annonce contient des liens vers des sites externes non autorisés.</option>
<option value="L'annonce a été publiée par un compte utilisateur bloqué ou suspendu.">L'annonce a été publiée par un compte utilisateur bloqué ou suspendu.</option>
</select>
<button onclick="confirmRejection()" class=confirm-reject-btn>Confirmer</button>
<button onclick="closeRejectionPopup()" class=cancel-reject-btn>Annuler</button>
</div>
</div>
<div id="iframe-overlay" class="iframe-overlay" style="display: none;">
<div class="iframe-container">
<button class="close-iframe-btn" onclick="closeIframe()">×</button>
<iframe id="view-listings-iframe" src="" frameborder="0"></iframe>
</div>
</div>
<script>
function openIframe(url) {
document.getElementById("view-listings-iframe").src = url;
document.getElementById("iframe-overlay").style.display = "flex";
}

function closeIframe() {
document.getElementById("iframe-overlay").style.display = "none";
document.getElementById("view-listings-iframe").src = "";
}
</script>
<script>
function updateStatus(listingId, newStatus, reason = null) {
const postData = { id: listingId, status: newStatus };
if (reason) postData.reason = reason;

fetch('service/update_status.php', {
method: 'POST',
headers: { 'Content-Type': 'application/json' },
body: JSON.stringify(postData)
})
.then(response => response.json())
.then(data => {
if (data.success) {
alert('Statut de l\'annonce mis à jour.');
location.reload();
} else {
alert('Échec de la mise à jour du statut.');
}
})
.catch(error => console.error('Error:', error));
}

function openRejectionPopup(listingId) {
document.getElementById('rejection-popup').style.display = 'flex';
window.currentListingId = listingId;
}

function closeRejectionPopup() {
document.getElementById('rejection-popup').style.display = 'none';
}

function confirmRejection() {
const reason = document.getElementById('rejection-reason').value;
if (!reason) {
alert('Veuillez sélectionner un motif de rejet.');
return;
}
updateStatus(window.currentListingId, 'rejected', reason);
closeRejectionPopup();
}

function openIframe(url) {
document.getElementById("view-listings-iframe").src = url;
document.getElementById("iframe-overlay").style.display = "flex";
}

function closeIframe() {
document.getElementById("iframe-overlay").style.display = "none";
document.getElementById("view-listings-iframe").src = "";
}
</script>