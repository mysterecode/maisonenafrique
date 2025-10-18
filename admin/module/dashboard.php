<?php
// module/dashboard.php

// Initialize variables for metrics
$totalListings = 0;
$activeListings = 0;
$pendingListings = 0;
$userCount = 0;
$premiumListings = 0;

// Fetch Key Metrics
// Total Listings
$query = "SELECT COUNT(*) as total FROM listings";
$result = mysqli_query($connection, $query);
$totalListings = mysqli_fetch_assoc($result)['total'];

// Active Listings
$query = "SELECT COUNT(*) as active FROM listings WHERE statut = 'online'";
$result = mysqli_query($connection, $query);
$activeListings = mysqli_fetch_assoc($result)['active'];

// Pending/Rejected Listings
$query = "SELECT COUNT(*) as pending FROM listings WHERE statut IN ('offline', 'rejected')";
$result = mysqli_query($connection, $query);
$pendingListings = mysqli_fetch_assoc($result)['pending'];

// User Count
$query = "SELECT COUNT(*) as users FROM users";
$result = mysqli_query($connection, $query);
$userCount = mysqli_fetch_assoc($result)['users'];

// Premium Listings
$query = "SELECT COUNT(*) as premium FROM listings WHERE is_premium >= 1";
$result = mysqli_query($connection, $query);
$premiumListings = mysqli_fetch_assoc($result)['premium'];

// Fetch Data for Charts
$newListingsPerWeek = [];
$userSignupsPerWeek = [];
$premiumPurchasesPerWeek = [];

// Function to get data grouped by week
function getWeeklyData($connection, $table, $dateColumn, $condition = "") {
$query = "SELECT YEARWEEK($dateColumn, 1) as yearweek, COUNT(*) as count
  FROM $table
  WHERE 1=1 $condition
  GROUP BY yearweek
  ORDER BY yearweek ASC";
$result = mysqli_query($connection, $query);
$data = [];
while ($row = mysqli_fetch_assoc($result)) {
$data[] = $row;
}
return $data;
}

// New Listings Per Week
$newListingsData = getWeeklyData($connection, 'listings', 'date');
foreach ($newListingsData as $row) {
$yearweek = $row['yearweek'];
$count = $row['count'];
$newListingsPerWeek[$yearweek] = $count;
}

// User Signups Per Week
$userSignupsData = getWeeklyData($connection, 'users', 'join_date');
foreach ($userSignupsData as $row) {
$yearweek = $row['yearweek'];
$count = $row['count'];
$userSignupsPerWeek[$yearweek] = $count;
}

// Premium Purchases Per Week
$premiumPurchasesData = getWeeklyData($connection, 'premium_listings', 'start_date', "AND payment_status = 'verified'");
foreach ($premiumPurchasesData as $row) {
$yearweek = $row['yearweek'];
$count = $row['count'];
$premiumPurchasesPerWeek[$yearweek] = $count;
}

// Function to format yearweek to a readable date range
function formatYearWeek($yearweek) {
$year = substr($yearweek, 0, 4);
$week = substr($yearweek, 4, 2);
$dto = new DateTime();
$dto->setISODate($year, $week);
$start = $dto->format('M d');
$dto->modify('+6 days');
$end = $dto->format('M d');
return "$start - $end";
}

// Prepare Labels and Data for Charts
$labels = [];
$newListingsCounts = [];
$userSignupsCounts = [];
$premiumPurchasesCounts = [];

$allYearWeeks = array_unique(array_merge(array_keys($newListingsPerWeek), array_keys($userSignupsPerWeek), array_keys($premiumPurchasesPerWeek)));
sort($allYearWeeks);

foreach ($allYearWeeks as $yearweek) {
$labels[] = formatYearWeek($yearweek);
$newListingsCounts[] = isset($newListingsPerWeek[$yearweek]) ? $newListingsPerWeek[$yearweek] : 0;
$userSignupsCounts[] = isset($userSignupsPerWeek[$yearweek]) ? $userSignupsPerWeek[$yearweek] : 0;
$premiumPurchasesCounts[] = isset($premiumPurchasesPerWeek[$yearweek]) ? $premiumPurchasesPerWeek[$yearweek] : 0;
}
?>
<div class="dashboard-container">
<h2>Tableau de Bord</h2>
<div class="metrics">
<div class="metric-card">
<h3>Total Annonces</h3>
<p><?php echo htmlspecialchars($totalListings); ?></p>
</div>
<div class="metric-card">
<h3>Annonces Actives</h3>
<p><?php echo htmlspecialchars($activeListings); ?></p>
</div>
<div class="metric-card">
<h3>Annonces en Attente/Rejetées</h3>
<p><?php echo htmlspecialchars($pendingListings); ?></p>
</div>
<div class="metric-card">
<h3>Nombre d'Utilisateurs</h3>
<p><?php echo htmlspecialchars($userCount); ?></p>
</div>
<div class="metric-card">
<h3>Annonces Premium</h3>
<p><?php echo htmlspecialchars($premiumListings); ?></p>
</div>
</div>
<div class="charts">
<div class="chart-container">
<h3>Nouvelles Annonces par Semaine</h3>
<canvas id="newListingsChart"></canvas>
</div>
<div class="chart-container">
<h3>Inscription des Utilisateurs par Semaine</h3>
<canvas id="userSignupsChart"></canvas>
</div>
<div class="chart-container">
<h3>Achat de Plans Premium par Semaine</h3>
<canvas id="premiumPurchasesChart"></canvas>
</div>
</div>
</div>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
function createChart(ctx, label, data, borderColor, backgroundColor) {
return new Chart(ctx, {
type: 'line',
data: {
labels: <?php echo json_encode($labels); ?>,
datasets: [{
label: label,
data: data,
borderColor: borderColor,
backgroundColor: backgroundColor,
fill: true,
tension: 0.3,
pointRadius: 3,
pointBackgroundColor: borderColor
}]
},
options: {
responsive: true,
maintainAspectRatio: false,
plugins: {
legend: {
display: false
}
},
scales: {
x: {
ticks: {
maxRotation: 90,
minRotation: 45
}
},
y: {
beginAtZero: true
}
}
}
});
}
const ctxNewListings = document.getElementById('newListingsChart').getContext('2d');
createChart(ctxNewListings, 'Nouvelles Annonces', <?php echo json_encode($newListingsCounts); ?>, '#42a5f5', 'rgba(66, 165, 245, 0.2)');

const ctxUserSignups = document.getElementById('userSignupsChart').getContext('2d');
createChart(ctxUserSignups, 'Inscription des Utilisateurs', <?php echo json_encode($userSignupsCounts); ?>, '#66bb6a', 'rgba(102, 187, 106, 0.2)');

const ctxPremiumPurchases = document.getElementById('premiumPurchasesChart').getContext('2d');
createChart(ctxPremiumPurchases, 'Achat de Plans Premium', <?php echo json_encode($premiumPurchasesCounts); ?>, '#ffa726', 'rgba(255, 167, 38, 0.2)');
</script>
