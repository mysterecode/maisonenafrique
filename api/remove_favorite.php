<?php
session_start();

// Check if the user is logged in
if (!isset($_SESSION['user_id'])) {
    echo "User not logged in";
    exit;
}

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Check if the user is logged in
if (isset($_SESSION['user_id'])) {
    // Get user_id from the session
    $user_id = $_SESSION['user_id'];

    // Get listing_id from the request
    $listing_id = $_POST['listing_id'];

    // Perform the removal operation (replace 'favorites' with your actual table name)
    $query = "DELETE FROM favorites WHERE user_id = ? AND listing_id = ?";
    $stmt = $connection->prepare($query);
    $stmt->bind_param("ii", $user_id, $listing_id);

    if ($stmt->execute()) {
        echo "Listing removed from favorites successfully";
    } else {
        echo "Error removing listing from favorites: " . $stmt->error;
    }

    $stmt->close();
} else {
    echo "User not logged in";
}

$connection->close();
?>
