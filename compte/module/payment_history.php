<?php
$user_id = $_SESSION['user_id'];

$paymentQuery = "
    SELECT pl.transaction_number, pl.amount_paid, pl.payment_status, pl.start_date, pl.end_date,
   pi.plan_name
    FROM premium_listings pl
    LEFT JOIN premium_plans pi ON pl.premium_plan_id = pi.id
    WHERE pl.listing_id IN (SELECT id FROM listings WHERE email = (SELECT email FROM users WHERE id = ?))
    ORDER BY pl.start_date DESC";

$stmt = $connection->prepare($paymentQuery);
$stmt->bind_param("s", $user_id);
$stmt->execute();
$payment_history = $stmt->get_result();

$records_per_page = 10; // Set how many records per page
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1; // Current page number
$offset = ($page - 1) * $records_per_page;

$total_records_query = "
    SELECT COUNT(*) AS total
    FROM premium_listings pl
    WHERE pl.listing_id IN (SELECT id FROM listings WHERE email = (SELECT email FROM users WHERE id = ?))";

$stmt = $connection->prepare($total_records_query);
$stmt->bind_param("s", $user_id);
$stmt->execute();
$total_records_result = $stmt->get_result();
$total_records = $total_records_result->fetch_assoc()['total'];

// Calculate total pages
$totalPages = ceil($total_records / $records_per_page);
?>
<div class="pub-dashboard">
<h2 class="pub-dashboard-title">Historique de Paiement</h2>
<div class="pub-cards">
<div class="pub-card pub-overview-card">
<h3><i class="fa-solid fa-receipt"></i> Historique des Transactions</h3>
<div class="pub-ad-table-ctn">
<table class="pub-ad-table">
<thead>
<tr>
<th>Numéro de Transaction</th>
<th>Plan</th>
<th>Date de Début</th>
<th>Date de Fin</th>
<th>Montant Payé</th>
<th>Statut</th>
</tr>
</thead>
<tbody>
<?php if ($payment_history->num_rows > 0) : ?>
<?php while ($payment = $payment_history->fetch_assoc()) : ?>
<tr>
<td><?php echo htmlspecialchars($payment['transaction_number']); ?></td>
<td><?php echo htmlspecialchars($payment['plan_name']); ?></td>
<td><?php echo $payment['start_date'] ? htmlspecialchars($payment['start_date']) : "-"; ?></td>
<td><?php echo $payment['end_date'] ?  htmlspecialchars($payment['end_date']) : "-"; ?></td>
<td><?php echo number_format($payment['amount_paid']); ?> FCFA</td>
<td><?php
switch ($payment['payment_status']) {
case 'verified':
    echo 'Vérifié';
    break;
case 'pending':
    echo 'En attente';
    break;
case 'rejected':
    echo 'Rejeté';
    break;
default:
    echo 'Inconnu';
} ?></td>
</tr>
<?php endwhile; ?>
<?php else : ?>
<tr>
<td colspan="6">Aucun historique de paiement trouvé.</td>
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
echo "<a href=?rel=payment_history&page=" . ($page - 1) . " class=\"pagination-link\">«</a>";
    }

    $activeClass = ($currentpage == 1) ? ' active' : '';

    // Always show link to the first page
    echo "<a href=?rel=payment_history&page=1 class=\"pagination-link".$activeClass."\">1</a>";

    // Display ellipsis if not on the first page
    if ($currentpage > 3) {
echo '<span class=pagination-link>...</span>';
    }


    for ($i = $currentpage - 1; $i <= ($currentpage + 2); $i++) {
if ($i > 1 && $i < $totalPages) { // Exclude page numbers 3 and 7
    $activeClass = ($currentpage == $i) ? ' active' : '';
    echo "<a href=?rel=payment_history&page=$i class=\"pagination-link".$activeClass."\">$i</a>";
}
    }

    // Display ellipsis if not on the last page
    if ($currentpage < $totalPages - 2) {
echo '<span class=pagination-link>...</span>';
    }

    $activeClass = ($currentpage == $totalPages) ? ' active' : '';

    if($totalPages > 1){

    // Always show link to the last page
    echo "<a href=?rel=payment_history&page=$totalPages class=\"pagination-link".$activeClass."\">$totalPages</a>";

    if ($page < $totalPages) {
echo "<a href=?rel=payment_history&page=" . ($page + 1) . " class=\"pagination-link".$activeClass."\">»</a>";
    }

    }

    echo '</div>';

}

?>
</div>
</div>
</div>