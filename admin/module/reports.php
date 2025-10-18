<?php
// Database connection
require $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Pagination variables
$limit = 10;
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$offset = ($page - 1) * $limit;

// Fetch notifications for the notification history with pagination
$sql = "SELECT * FROM user_notifications ORDER BY created_at DESC LIMIT $limit OFFSET $offset";
$notifications = mysqli_query($connection, $sql);

// Fetch total notifications count for pagination
$countResult = mysqli_query($connection, "SELECT COUNT(*) AS total FROM user_notifications");
$totalNotifications = mysqli_fetch_assoc($countResult)['total'];
$totalPages = ceil($totalNotifications / $limit);

// Handle notification sending to all users
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['notification_message'])) {
$message = mysqli_real_escape_string($connection, $_POST['notification_message']);
$link = mysqli_real_escape_string($connection, $_POST['notification_link']);

// Insert notification for each user
$userQuery = mysqli_query($connection, "SELECT id FROM users");
while ($user = mysqli_fetch_assoc($userQuery)) {
$userId = $user['id'];
$insertQuery = "INSERT INTO user_notifications (user_id, type, message, link)
VALUES ($userId, 'News_Announcement', '$message', '$link')";
mysqli_query($connection, $insertQuery);
}

echo "<script>alert('Notification sent to all users.'); window.location.href='';</script>";
}
?>
<h2>Reports - Notifications</h2>
<div class="send-notification">
<h3>Send Notification to All Users</h3>
<form method="POST">
<label for="notification_message">Notification Message:</label>
<textarea id="notification_message" name="notification_message" rows="4" required></textarea>
<label for="notification_link">Link (optional):</label>
<input type="text" id="notification_link" name="notification_link" placeholder="/path/to/page">
<button type="submit">Send Notification</button>
</form>
</div>
<div class="notification-container">
<h3>Notification History</h3>
<div class="table-ctn">
<table>
<thead>
<tr>
<th>Message</th>
<th>Status</th>
<th>Link</th>
<th>Created At</th>
</tr>
</thead>
<tbody>
<?php while ($notification = mysqli_fetch_assoc($notifications)) { ?>
<tr>
<td><?php echo htmlspecialchars($notification['message']); ?></td>
<td class="<?php echo strtolower($notification['status']); ?>">
<?php echo ucfirst($notification['status']); ?>
</td>
<td><?php echo $notification['link'] ? "<a href='" . htmlspecialchars($notification['link']) . "' target='_blank'>View</a>" : "N/A"; ?></td>
<td><?php echo date('d/m/Y H:i', strtotime($notification['created_at'])); ?></td>
</tr>
<?php } ?>
</tbody>
</table>
</div>
</div>
<div class="pagination-container">
<?php for ($i = 1; $i <= $totalPages; $i++) { ?>
<a href="?menu=reports&target=reports&page=<?php echo $i; ?>" class="<?php echo ($page === $i) ? 'active' : ''; ?>"><?php echo $i; ?></a>
<?php } ?>
</div>