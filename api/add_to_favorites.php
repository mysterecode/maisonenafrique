<?php
session_start();

// Check if the user is logged in
if (!isset($_SESSION['user_id'])) {
    echo "User not logged in";
    exit;
}


include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

// Get the user ID from the session
$userId = $_SESSION['user_id'];

// Get the listing ID from the AJAX request
$listingId = $_POST['listing_id'];

// Validate and sanitize input (add your own validation logic)
$userId = mysqli_real_escape_string($connection, $userId);
$listingId = mysqli_real_escape_string($connection, $listingId);

// Check if the listing is already in favorites
$sqlCheck = "SELECT * FROM favorites WHERE user_id = '$userId' AND listing_id = '$listingId'";
$resultCheck = $connection->query($sqlCheck);

if ($resultCheck->num_rows > 0) {
    // Listing is already in favorites
    echo "Listing already in favorites";
} else {
    // Insert into favorites table
    $sqlInsert = "INSERT INTO favorites (user_id, listing_id) VALUES ('$userId', '$listingId')";

    if ($connection->query($sqlInsert) === TRUE) {
        echo "Listing added to favorites";
    } else {
        echo "Error: " . $sqlInsert . "<br>" . $connection->error;
    }
}

// Close the database connection
$connection->close();
?>
