<?php

session_start();

error_reporting(E_ALL);
ini_set('display_errors', 1);

// Include the database connection
include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Check if the user is logged in
if (!isset($_SESSION['user_id'])) {
    echo json_encode(["success" => false, "message" => "User not logged in"]);
    exit;
}

// Retrieve the listing ID from the request
$listing_id = isset($_POST['id']) ? intval($_POST['id']) : 0;

$loggedInUserId = $_SESSION['user_id'];

// Retrieve the email of the currently logged-in user
$loggedInUserEmail = '';
$userResult = $connection->prepare("SELECT email FROM users WHERE id = ?");
$userResult->bind_param("i", $loggedInUserId);
$userResult->execute();
$userResult->bind_result($loggedInUserEmail);
$userResult->fetch();
$userResult->close();

if (!$loggedInUserEmail) {
    echo json_encode(["success" => false, "message" => "Error retrieving user information"]);
    exit;
}

// Check if the listing belongs to the logged-in user
$checkOwnershipQuery = "SELECT email FROM listings WHERE id = ?";
$stmtCheckOwnership = $connection->prepare($checkOwnershipQuery);
$stmtCheckOwnership->bind_param("i", $listing_id);
$stmtCheckOwnership->execute();
$stmtCheckOwnership->bind_result($listingEmail);
$stmtCheckOwnership->fetch();
$stmtCheckOwnership->close();

if ($loggedInUserEmail != $listingEmail) {
    echo json_encode(["success" => false, "message" => "Unauthorized access to delete listing"]);
    exit;
}

// Process the deactivation request
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Check if the listing ID is valid
    if ($listing_id > 0) {
        // Prepare the SQL query to update the status
        $query = "UPDATE listings SET statut = 'offline' WHERE id = ?";
        $stmt = $connection->prepare($query);

        // Bind parameters and execute
        $stmt->bind_param("i", $listing_id);
        if ($stmt->execute()) {
            // Respond with success
            echo json_encode(["success" => true, "message" => "Listing successfully deactivated."]);
        } else {
            // Respond with an error
            echo json_encode(["success" => false, "message" => "Failed to deactivate listing."]);
        }

        // Close the statement
        $stmt->close();
    } else {
        echo json_encode(["success" => false, "message" => "Invalid listing ID."]);
    }
} else {
    echo json_encode(["success" => false, "message" => "Invalid request method."]);
}

// Close the database connection
$connection->close();
?>