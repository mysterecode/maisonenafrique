<?php
session_start();
include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$user_id = $_SESSION['user_id'] ?? null;
$response = ['success' => false];

if ($user_id) {
    // Record deletion request date and set listings to paused
    $deletionDate = date('Y-m-d H:i:s');
    $connection->begin_transaction();

    try {
        // Set deletion request date
        $stmt = $connection->prepare("UPDATE users SET deletion_requested_at = ? WHERE id = ?");
        $stmt->bind_param("si", $deletionDate, $user_id);
        $stmt->execute();

        // Pause all listings
        $stmt = $connection->prepare("UPDATE listings SET statut = 'paused' WHERE email = (select email from users where id = ?)");
        $stmt->bind_param("i", $user_id);
        $stmt->execute();

        $connection->commit();
        $response['success'] = true;
    } catch (Exception $e) {
        $connection->rollback();
        $response['message'] = "Erreur lors de la demande de suppression.";
    }
}

echo json_encode($response);
?>