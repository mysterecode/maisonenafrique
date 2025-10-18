<?php
// Start session and connect to the database
session_start();

require_once $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Check if the user is authenticated
if (!isset($_SESSION['user_id'])) {
    echo json_encode(['success' => false, 'error' => 'Unauthorized']);
    exit;
}

// Get the notification ID from the request
$data = json_decode(file_get_contents('php://input'), true);
$notificationId = $data['id'] ?? null;
$userId = $_SESSION['user_id'];

// Validate the input
if (!$notificationId) {
    echo json_encode(['success' => false, 'error' => 'Invalid notification ID']);
    exit;
}

// Prepare the query to update notification status
$sql = "UPDATE user_notifications SET status = 'read', read_at = NOW() WHERE id = ? AND (user_id = ? OR user_id IS NULL)";
$stmt = $connection->prepare($sql);
$stmt->bind_param('ii', $notificationId, $userId);
$success = $stmt->execute();
$stmt->close();

// Check if the update was successful
if ($success) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'error' => 'Failed to update notification']);
}
?>