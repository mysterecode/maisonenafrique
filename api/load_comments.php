<?php

// Include your database connection here
include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php'; // Make sure to replace this with your actual connection code

// Get the listing ID and offset from the request
$listing_id = $_GET['listing_id'];
$offset = isset($_GET['offset']) ? (int)$_GET['offset'] : 0;
$limit = 5;

// Prepare SQL statement to fetch reviews with pagination
$queryReviews = "SELECT * FROM user_reviews WHERE listing_id = ? ORDER BY id DESC LIMIT ?, ?";
$stmt = $connection->prepare($queryReviews);
$stmt->bind_param("iii", $listing_id, $offset, $limit);
$stmt->execute();
$resultReviews = $stmt->get_result();

$reviewsData = array();
while ($row = $resultReviews->fetch_assoc()) {
    $reviewsData[] = $row;
}

// Return data as JSON
echo json_encode($reviewsData);
$stmt->close();
$connection->close();
?>
