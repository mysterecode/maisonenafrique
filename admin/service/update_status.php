<?php
// Database connection
require $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php'; // Assuming this file sets up $connection

// Get JSON data from POST request
$data = json_decode(file_get_contents("php://input"), true);

if (isset($data['id'], $data['status'])) {
    $listingId = (int) $data['id'];
    $newStatus = $data['status'];
    $reason = isset($data['reason']) ? $data['reason'] : null;

    // Update the listing status
    $updateListingQuery = "UPDATE listings SET statut = ? WHERE id = ?";
    $stmt = $connection->prepare($updateListingQuery);
    $stmt->bind_param("si", $newStatus, $listingId);

    if ($stmt->execute()) {
        $stmt->close();

        // If the new status is 'rejected' or 'approved', send a notification to the user
        if ($newStatus == 'rejected' || $newStatus == 'online') {
            // Get listing details and user's email
            $getListingQuery = "SELECT email, adresse FROM listings WHERE id = ?";
            $stmt = $connection->prepare($getListingQuery);
            $stmt->bind_param("i", $listingId);
            $stmt->execute();
            $result = $stmt->get_result();
            $listing = $result->fetch_assoc();
            $stmt->close();

            if ($listing) {
                // Find user ID by email
                $userQuery = "SELECT id FROM users WHERE email = ?";
                $stmt = $connection->prepare($userQuery);
                $stmt->bind_param("s", $listing['email']);
                $stmt->execute();
                $result = $stmt->get_result();
                $user = $result->fetch_assoc();
                $stmt->close();

                if ($user) {
                    $userId = $user['id'];

                    // Define notification type and message
                    $notificationType = ($newStatus == 'rejected') ? 'Listing_Rejected' : 'Listing_Approved';
                    $message = ($newStatus == 'rejected') ?
                        "Votre annonce pour « {$listing['adresse']} » a été rejetée pour le motif suivant : $reason" :
                        "Votre annonce pour « {$listing['adresse']} » a été approuvée et est maintenant en ligne.";

                    // Insert notification
                    $insertNotificationQuery = "INSERT INTO user_notifications (user_id, type, message) VALUES (?, ?, ?)";
                    $stmt = $connection->prepare($insertNotificationQuery);
                    $stmt->bind_param("iss", $userId, $notificationType, $message);
                    $stmt->execute();
                    $stmt->close();
                }
            }
        }

        // Return success response
        echo json_encode(['success' => true]);
    } else {
        // Return error response if update fails
        echo json_encode(['success' => false, 'error' => 'Failed to update listing status.']);
    }
} else {
    // Return error response for invalid input
    echo json_encode(['success' => false, 'error' => 'Invalid input data.']);
}

$connection->close();
?>
