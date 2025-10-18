<?php
session_start();
include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$data = json_decode(file_get_contents("php://input"), true);
$user_id = $_SESSION['user_id'] ?? null;
$response = ['success' => false];

if ($user_id) {
    $connection->begin_transaction();

    try {
        // Remove deletion request
        $stmt = $connection->prepare("UPDATE users SET deletion_requested_at = NULL WHERE id = ?");
        $stmt->bind_param("i", $user_id);
        $stmt->execute();

        // Set listings to offline
        $stmt = $connection->prepare("UPDATE listings SET statut = 'offline' WHERE email = (select email from users where id = ?)");
        $stmt->bind_param("i", $user_id);
        $stmt->execute();

        $connection->commit();
        $response['success'] = true;
    } catch (Exception $e) {
        $connection->rollback();
        $response['message'] = "Erreur lors de l'annulation de la suppression de compte.";
    }
}

echo json_encode($response);
?>