<?php
// Define pagination variables
$items_per_page = 10;
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $items_per_page;

// Check for deletion request filter
$filter_deletion = isset($_GET['filter_deletion']) && $_GET['filter_deletion'] == '1';

// Base SQL query
$sql = "SELECT id, email, full_name, phone_number, join_date, profile_picture,
   CASE
   WHEN deletion_requested_at IS NOT NULL THEN 'Suspended'
   ELSE 'Active'
   END AS status
FROM users";

// Modify query if filter is applied
if ($filter_deletion) {
$sql .= " WHERE deletion_requested_at IS NOT NULL";
}

// Add order and pagination
$sql .= " ORDER BY join_date DESC LIMIT $items_per_page OFFSET $offset";
$result = mysqli_query($connection, $sql);

// Count total number of users for pagination
$count_sql = "SELECT COUNT(*) AS total FROM users";
if ($filter_deletion) {
$count_sql .= " WHERE deletion_requested_at IS NOT NULL";
}
$count_result = mysqli_query($connection, $count_sql);
$total_users = mysqli_fetch_assoc($count_result)['total'];
$total_pages = ceil($total_users / $items_per_page);
?>
<div class="user-management">
<h2>User Management</h2>
<br>
<form method="get" action="?menu=users&target=users">
<label>
<input type="hidden" name="menu" value=users>
<input type="hidden" name="target" value=users>
<input type="checkbox" name="filter_deletion" value="1" <?php echo $filter_deletion ? 'checked' : ''; ?>>
Show only users with deletion requests
</label>
<button type="submit" class="action-btn approve">Apply Filter</button>
</form>
<div class="table-ctn">
<table class="users-table">
<thead>
<tr>
<th>Profile</th>
<th>Username</th>
<th>Email</th>
<th>Phone Number</th>
<th>Status</th>
<th>Signup Date</th>
</tr>
</thead>
<tbody>
<?php while ($user = mysqli_fetch_assoc($result)) { ?>
<tr>
<td>
<img src="<?php echo htmlspecialchars($user['profile_picture'] ?? '/compte/avatar/default.jpeg'); ?>"
 alt="Profile Picture" class="profile-picture">
</td>
<td><?php echo htmlspecialchars($user['full_name'] ?? 'N/A'); ?></td>
<td><?php echo htmlspecialchars($user['email']); ?></td>
<td><?php echo htmlspecialchars($user['phone_number'] ?? 'N/A'); ?></td>
<td>
<span class="status <?php echo strtolower($user['status']); ?>">
<?php echo htmlspecialchars($user['status']); ?>
</span>
</td>
<td><?php echo htmlspecialchars(date('d/m/Y', strtotime($user['join_date']))); ?></td>
</tr>
<?php } ?>
</tbody>
</table>
</div>
<div class="pagination">
<?php if ($page > 1) { ?>
<a href="?menu=users&target=users&page=<?php echo $page - 1; ?>&filter_deletion=<?php echo $filter_deletion ? '1' : '0'; ?>">&laquo; Previous</a>
<?php } ?>
<?php for ($i = 1; $i <= $total_pages; $i++) { ?>
<a href="?menu=users&target=users&page=<?php echo $i; ?>&filter_deletion=<?php echo $filter_deletion ? '1' : '0'; ?>"
   class="<?php echo $i == $page ? 'active' : ''; ?>"><?php echo $i; ?></a>
<?php } ?>
<?php if ($page < $total_pages) { ?>
<a href="?menu=users&target=users&page=<?php echo $page + 1; ?>&filter_deletion=<?php echo $filter_deletion ? '1' : '0'; ?>">Next &raquo;</a>
<?php } ?>
</div>
</div>