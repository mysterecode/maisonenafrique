<?php
// Define number of rows per page
$rows_per_page = 10;
$page = isset($_GET['page']) && is_numeric($_GET['page']) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $rows_per_page;

// Apply status filter
$status_filter = isset($_GET['status']) ? $_GET['status'] : 'all';
$status_condition = $status_filter !== 'all' ? "WHERE payment_status = '$status_filter'" : "";

// Count total rows for pagination
$count_sql = "SELECT COUNT(*) as total FROM premium_listings $status_condition";
$count_result = mysqli_query($connection, $count_sql);
$total_rows = mysqli_fetch_assoc($count_result)['total'];
$total_pages = ceil($total_rows / $rows_per_page);

// Fetch payment data with limit for pagination
$sql = "SELECT p.id, p.transaction_number, p.start_date, p.end_date, p.amount_paid, p.payment_status,
   pl.plan_name, pl.duration_days
FROM premium_listings p
JOIN premium_plans pl ON p.premium_plan_id = pl.id
$status_condition
ORDER BY p.start_date DESC
LIMIT $offset, $rows_per_page";
$result = mysqli_query($connection, $sql);
?>
<div class="payment-management">
<h2>Payments and Billing</h2>

<!-- Filter by Status -->
<div class="p-filter-container">
<label for="status">Filter by Status:</label>
<select id="status" onchange="filterStatus()" class="p-filter-select">
<option value="all" <?= $status_filter == 'all' ? 'selected' : '' ?>>All</option>
<option value="verified" <?= $status_filter == 'verified' ? 'selected' : '' ?>>Verified</option>
<option value="pending" <?= $status_filter == 'pending' ? 'selected' : '' ?>>Pending</option>
<option value="rejected" <?= $status_filter == 'rejected' ? 'selected' : '' ?>>Rejected</option>
</select>
</div>
<div class="table-ctn">
<table class="payments-table">
<thead>
<tr>
<th>Transaction #</th>
<th>Plan</th>
<th>Amount Paid</th>
<th>Start Date</th>
<th>End Date</th>
<th>Status</th>
<th>Actions</th>
</tr>
</thead>
<tbody>
<?php while ($payment = mysqli_fetch_assoc($result)) { ?>
<tr>
<td><?php echo htmlspecialchars($payment['transaction_number']); ?></td>
<td><?php echo htmlspecialchars($payment['plan_name'] . " (" . $payment['duration_days'] . " days)"); ?></td>
<td><?php echo number_format($payment['amount_paid']) . " FCFA"; ?></td>
<td><?php echo date('d/m/Y', strtotime($payment['start_date'])); ?></td>
<td><?php echo $payment['end_date'] ? date('d/m/Y', strtotime($payment['end_date'])) : "N/A"; ?></td>
<td>
<span class="status <?php echo strtolower($payment['payment_status']); ?>">
<?php echo htmlspecialchars(ucfirst($payment['payment_status'])); ?>
</span>
</td>
<td>
<?php if ($payment['payment_status'] === 'pending') { ?>
<button class="action-btn approve" onclick="updatePaymentStatus(<?php echo $payment['id']; ?>, 'verified')">Approve</button>
<button class="action-btn reject" onclick="updatePaymentStatus(<?php echo $payment['id']; ?>, 'rejected')">Reject</button>
<?php } ?>
</td>
</tr>
<?php } ?>
</tbody>
</table>
</div>
<br>
<div class="pagination">
<?php if ($page > 1): ?>
<a href="?menu=payments&target=payments&status=<?= $status_filter ?>&page=<?= $page - 1 ?>" class="pagination-link">Previous</a>
<?php endif; ?>
<?php for ($i = 1; $i <= $total_pages; $i++): ?>
<a href="?menu=payments&target=payments&status=<?= $status_filter ?>&page=<?= $i ?>" class="pagination-link <?= $i == $page ? 'active' : '' ?>">
<?= $i ?>
</a>
<?php endfor; ?>
<?php if ($page < $total_pages): ?>
<a href="?menu=payments&target=payments&status=<?= $status_filter ?>&page=<?= $page + 1 ?>" class="pagination-link">Next</a>
<?php endif; ?>
</div>
</div>
<script>
function filterStatus() {
const status = document.getElementById("status").value;
window.location.href = `?menu=payments&target=payments&status=${status}`;
}

function updatePaymentStatus(paymentId, newStatus) {
fetch('service/update_payment_status.php', {
method: 'POST',
headers: {
'Content-Type': 'application/json'
},
body: JSON.stringify({ id: paymentId, status: newStatus })
})
.then(response => response.json())
.then(data => {
if (data.success) {
alert('Payment status updated successfully.');
location.reload();
} else {
alert('Failed to update payment status.');
}
})
.catch(error => console.error('Error:', error));
}
</script>