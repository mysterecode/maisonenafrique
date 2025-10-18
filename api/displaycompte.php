<?php
session_start();

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

$email = isset($_GET['email']) ? $_GET['email'] : '';

$query = "SELECT * FROM listings WHERE (email = ?)";
$paramTypes = "s";
$params = array($email);

// Add ORDER BY clause to sort the results in descending order by the primary key column
$query .= " ORDER BY id DESC";


// Prepare the statement
$stmt = $connection->prepare($query);

// Bind the parameters
$stmt->bind_param($paramTypes, ...$params);

// Execute the query
$stmt->execute();

// Get the result
$result = $stmt->get_result();

// Fetch the data into an associative array
$data = array();
while ($row = $result->fetch_assoc()) {
    // Remove backslashes from the image paths
    $row['image1'] = stripslashes($row['image1']);
    $row['image2'] = stripslashes($row['image2']);
    $row['image3'] = stripslashes($row['image3']);
    $row['image4'] = stripslashes($row['image4']);
    $row['image5'] = stripslashes($row['image5']);

    $data[] = $row;
}

// Return the data as JSON with proper image paths
header('Content-Type: application/json');
echo json_encode($data, JSON_UNESCAPED_SLASHES);

// Close the prepared statement
$stmt->close();
$connection->close();
?>
