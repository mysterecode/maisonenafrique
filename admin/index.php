<?php
$menu = isset($_GET['menu']) ? $_GET['menu'] : "";
$target = isset($_GET['target']) ? $_GET['target'] : "";
?>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Panel Menu</title>
<meta name="robots" content="noindex, nofollow">
<link rel=icon href=/assets/icon/favicon.ico type=image/x-icon>
<link rel=apple-touch-icon sizes=180x180 href=/assets/icon/apple-touch-icon.png>
<link rel=icon type=image/png sizes=32x32 href=/assets/icon/favicon-32x32.png>
<link rel="stylesheet" href="index.css">
</head>
<body>
<button class="toggle-button" onclick="toggleSidebar()">☰</button>
<div class="sidebar" id="sidebar">
<div class="logo">Admin Panel</div>
<ul class="menu">
<li class="menu-item<?php echo $menu == "dashboard" ? " active " : "" ?>"><a href="?menu=dashboard">Dashboard</a></li>
<li class="menu-item<?php echo $menu == "listings" ? " active " : "" ?>"><a href="?menu=listings&target=listings">Listings</a></li>
<li class="menu-item<?php echo $menu == "users" ? " active " : "" ?>"><a href="?menu=users&target=users">Users</a></li>
<li class="menu-item<?php echo $menu == "payments" ? " active " : "" ?>"><a href="?menu=payments&target=payments">Payments</a></li>
<li class="menu-item<?php echo $menu == "reports" ? " active " : "" ?>"><a href="?menu=reports&target=reports">Reports</a></li>
</ul>
</div>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php'; ?>
<div class="dahsboard">
<div class="content">
<?php if(!$target) : ?>
<?php include 'module/dashboard.php' ?>
<?php elseif($target == "listings") : ?>
<?php include 'module/listings.php' ?>
<?php elseif($target == "users") : ?>
<?php include 'module/users.php' ?>
<?php elseif($target == "payments") : ?>
<?php include 'module/payments.php' ?>
<?php elseif($target == "reports") : ?>
<?php include 'module/reports.php' ?>
<?php else : ?>
<?php include 'module/dashboard.php' ?>
<?php endif; ?>
</div>
</div>
<script>
function toggleSidebar() {
const sidebar = document.getElementById("sidebar");
sidebar.classList.toggle("open");
}
</script>
</body>
</html>