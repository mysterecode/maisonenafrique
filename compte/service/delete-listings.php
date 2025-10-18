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

// Retrieve the product ID from the request
$productId = isset($_POST['id']) ? $_POST['id'] : '';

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


// Check if the listing belongs to the logged-in user
$checkOwnershipQuery = "SELECT email FROM listings WHERE id = ?";
$stmtCheckOwnership = $connection->prepare($checkOwnershipQuery);
$stmtCheckOwnership->bind_param("i", $productId);
$stmtCheckOwnership->execute();
$stmtCheckOwnership->bind_result($listingEmail);
$stmtCheckOwnership->fetch();
$stmtCheckOwnership->close();

if ($loggedInUserEmail != $listingEmail) {
    die("Unauthorized access to delete listing");
}

$imageQuery = "SELECT image_url FROM listing_images WHERE listing_id = ?";
$stmt = $connection->prepare($imageQuery);
$stmt->bind_param("s", $productId);
$stmt->execute();
$stmt->bind_result($imageUrl);

// Fetch all image URLs into an array
$imageUrls = array();
while ($stmt->fetch()) {
    $imageUrls[] = $imageUrl;
}

$stmt->close();

$deleteImagesStmt = $connection->prepare("DELETE FROM listing_images WHERE listing_id = ?");
$deleteImagesStmt->bind_param("s", $productId);

if ($deleteImagesStmt->execute()) {
    // Delete successful

    // Delete each image
    foreach ($imageUrls as $imageUrl) {
        deleteImage(getAbsolutePath($imageUrl));
    }

} else {
    // Delete failed
    echo "Error deleting product: " . $deleteStmt->error;
}

$deleteImagesStmt->close();

$deleteAnalyticsQuery = "DELETE FROM listing_analytics WHERE listing_id = ?";
$deleteFavoritesQuery = "DELETE FROM favorites WHERE listing_id = ?";
$deleteEquipmentsQuery = "DELETE FROM listing_equipments WHERE listing_id = ?";
$deleteLocationsQuery = "DELETE FROM listing_locations WHERE listing_id = ?";
$deleteSEOInfoQuery = "DELETE FROM listing_seo_info WHERE listing_id = ?";
$deletePremiumQuery = "DELETE FROM premium_listings WHERE listing_id = ?";
$deleteReviewsQuery = "DELETE FROM user_reviews WHERE listing_id = ?";
$deleteListingQuery = "DELETE FROM listings WHERE id = ?";

$queries = [
    $deleteAnalyticsQuery, $deleteFavoritesQuery, $deleteEquipmentsQuery,
    $deleteLocationsQuery, $deleteSEOInfoQuery, $deletePremiumQuery, $deleteReviewsQuery,
    $deleteListingQuery
];

// Execute all deletions
foreach ($queries as $query) {
    $stmt = $connection->prepare($query);
    $stmt->bind_param("i", $productId);
    $stmt->execute();
    $stmt->close();
}

echo "Listing and all associated data deleted successfully";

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
