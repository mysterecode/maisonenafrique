<?php
session_start();

// Check if the user is logged in
if (!isset($_SESSION['user_id'])) {
    echo "User not logged in";
    exit;
}
error_reporting(E_ALL);
ini_set('display_errors', 1);

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$loggedInUserId = $_SESSION['user_id'];

// Retrieve the email of the currently logged-in user
$loggedInUserEmail = '';
$userResult = $connection->query("SELECT email FROM users WHERE id = $loggedInUserId");

if ($userResult->num_rows > 0) {
    $userRow = $userResult->fetch_assoc();
    $loggedInUserEmail = $userRow['email'];
} else {
    die("Error retrieving user information");
}

$listingsQuery = "SELECT id FROM listings WHERE email = ?";
$listingsStmt = $connection->prepare($listingsQuery);
$listingsStmt->bind_param("s", $loggedInUserEmail);
$listingsStmt->execute();
$listingsStmt->bind_result($listingId);

$listingIds = array();
while ($listingsStmt->fetch()) {
    $listingIds[] = $listingId;
}

$listingsStmt->close();

foreach ($listingIds as $listingId) {
$imageQuery = "SELECT image_url FROM listing_images WHERE listing_id = ?";
$stmt = $connection->prepare($imageQuery);
$stmt->bind_param("s", $listingId);
$stmt->execute();
$stmt->bind_result($imageUrl);

// Fetch all image URLs into an array
$imageUrls = array();
while ($stmt->fetch()) {
    $imageUrls[] = $imageUrl;
}

$stmt->close();

// Prepare the delete statement
$deleteStmt = $connection->prepare("DELETE FROM listings WHERE id = ?");
$deleteStmt->bind_param("s", $listingId);

if ($deleteStmt->execute()) {
    // Delete successful
    echo "Product deleted successfully";
} else {
    // Delete failed
    echo "Error deleting product: " . $deleteStmt->error;
}

$deleteImagesStmt = $connection->prepare("DELETE FROM listing_images WHERE listing_id = ?");
$deleteImagesStmt->bind_param("s", $listingId);

if ($deleteImagesStmt->execute()) {
    // Delete successful

    // Delete each image
    foreach ($imageUrls as $imageUrl) {
        deleteImage(getAbsolutePath($imageUrl));
    }

    echo " and images deleted successfully";
} else {
    // Delete failed
    echo "Error deleting product: " . $deleteStmt->error;
}

// Close the prepared statements
$deleteStmt->close();
$deleteImagesStmt->close();

}

$deleteFavoritesQuery = "DELETE FROM favorites WHERE user_id = ?";
$deleteFavoritesStmt = $connection->prepare($deleteFavoritesQuery);
$deleteFavoritesStmt->bind_param("i", $loggedInUserId);

if (!$deleteFavoritesStmt->execute()) {
    // Delete favorites failed
    echo "Error deleting user favorites: " . $deleteFavoritesStmt->error;
    $deleteFavoritesStmt->close();
    $connection->close();
    exit;
}

$deleteFavoritesStmt->close();

$deleteUserQuery = "DELETE FROM users WHERE id = ?";
$deleteUserStmt = $connection->prepare($deleteUserQuery);
$deleteUserStmt->bind_param("i", $loggedInUserId);

if ($deleteUserStmt->execute()) {
    echo "user deleted";
} else {
    // Delete failed
    echo "Error deleting user: " . $deleteUserStmt->error;
}

$deleteUserStmt->close();

$connection->close();

// Function to delete an image file
function deleteImage($imagePath) {
    if (!empty($imagePath)) {
        // Delete the image file from the folder
        if (file_exists($imagePath)) {
            unlink($imagePath);
        }
    }
}

// Function to get the absolute path of an image
function getAbsolutePath($relativePath) {
    $basePath = $_SERVER['DOCUMENT_ROOT'];
    return $basePath . $relativePath;
}

?>