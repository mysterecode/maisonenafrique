<?php
$user_id = $_SESSION['user_id'] ?? null;

// Fetching user data from the database
$user = [
'full_name' => 'Nom complet non renseigné',
'email' => '',
'phone_number' => 'Téléphone non renseigné',
'address' => 'Adresse non renseignée',
'profile_picture' => 'avatar/default.jpeg' // Path to the default profile picture
];

if ($user_id) {
$query = "SELECT full_name, email, phone_number, address, profile_picture FROM users WHERE id = ?";
$stmt = $connection->prepare($query);
$stmt->bind_param("i", $user_id);
$stmt->execute();
$result = $stmt->get_result();
$db_user = $result->fetch_assoc();

// Set default values if fields are empty
$user['full_name'] = $db_user['full_name'] ?? $user['full_name'];
$user['email'] = $db_user['email'] ?? '';
$user['phone_number'] = $db_user['phone_number'] ?? $user['phone_number'];
$user['address'] = $db_user['address'] ?? $user['address'];
$user['profile_picture'] = !empty($db_user['profile_picture']) ? $db_user['profile_picture'] : $user['profile_picture'];
}
?>
<div class="account-page-container">
<!-- Sidebar for account options -->
<div class="account-sidebar">
<h2>Paramètres du Compte</h2>
<ul>
<li><a href="?rel=parametres&section=view" class="<?= ($_GET['section'] ?? '') === 'view' ? 'active' : ''; ?>">Voir le Profil</a></li>
<li><a href="?rel=parametres&section=edit" class="<?= ($_GET['section'] ?? '') === 'edit' ? 'active' : ''; ?>">Modifier le Profil</a></li>
<li><a href="?rel=parametres&section=delete" class="<?= ($_GET['section'] ?? '') === 'delete' ? 'active' : ''; ?>">Supprimer le Compte</a></li>
<li><a href="mot-de-passe-oublie.php" target="_blank">Mot de Passe</a></li>
</ul>
</div>

<!-- Main content area -->
<div class="account-content">
<?php
$section = $_GET['section'] ?? 'view';

if ($section === 'view') {
// Display user profile details
?>
<h3>Votre Profil</h3>
<div class="profile-details">
<img src="<?= htmlspecialchars($user['profile_picture']); ?>" alt="Photo de Profil" class="profile-picture">
<p><strong>Nom Complet:</strong> <?= htmlspecialchars($user['full_name']); ?></p>
<p><strong>Email:</strong> <?= htmlspecialchars($user['email']); ?></p>
<p><strong>Téléphone:</strong> <?= htmlspecialchars($user['phone_number']); ?></p>
<p><strong>Adresse:</strong> <?= htmlspecialchars($user['address']); ?></p>
</div>
<?php
} elseif ($section === 'edit') {
// Display edit form
?>
<h3>Modifier le Profil</h3>
<form id="edit-form" enctype="multipart/form-data" class="edit-form">
<label for="full_name">Nom Complet</label>
<input type="text" id="full_name" name="full_name" value="<?= htmlspecialchars($user['full_name']); ?>">
<label for="phone_number">Téléphone</label>
<input type="text" id="phone_number" name="phone_number" value="<?= htmlspecialchars($user['phone_number']); ?>">
<label for="address">Adresse</label>
<input type="text" id="address" name="address" value="<?= htmlspecialchars($user['address']); ?>">
<label for="profile_picture">Photo de Profil</label>
<input type="file" id="profile_picture" name="profile_picture">
<button type="button" class="save-button" onclick="submitForm()">Enregistrer les Modifications</button>
</form>
<div id="success-message" class="success-message hidden">
<p>Profil mis à jour avec succès !</p>
</div>
<script>
function submitForm() {
const form = document.getElementById('edit-form');
const formData = new FormData(form);

fetch('service/update_profile.php', {
method: 'POST',
body: formData
})
.then(response => response.json())
.then(data => {
if (data.success) {
document.getElementById('success-message').classList.remove('hidden');
setTimeout(() => {
document.getElementById('success-message').classList.add('hidden');
}, 3000);
} else {
alert('Erreur: ' + data.message);
}
})
.catch(error => {
console.error('Erreur:', error);
});
}
</script>
<?php
} elseif ($section === 'delete') {
// Display delete confirmation
?>
<h3>Supprimer le Compte</h3>
<p>Êtes-vous sûr de vouloir supprimer définitivement votre compte ? Cette action est irréversible.</p>
<form id="deleteAccountForm">
<button type="button" onclick="confirmDeletion()" class="delete-button">Confirmer la Suppression</button>
</form>
<div id="successMessageAcc" class="Accpopup-message">Votre demande de suppression de compte a été enregistrée. Votre compte sera supprimé dans 30 jours.</div>
<script>
function confirmDeletion() {
if (confirm("Confirmez-vous la suppression de votre compte ? Cette action est irréversible.")) {
fetch('service/delete_account.php', {
method: 'POST',
headers: { 'Content-Type': 'application/json' },
body: JSON.stringify({ deleteRequest: true })
})
.then(response => response.json())
.then(data => {
if (data.success) {
document.getElementById('successMessageAcc').style.display = 'block';
} else {
alert('Erreur : ' + data.message);
}
});
}
}
</script>
<?php
} else {
echo "<p>Choisissez une option de profil dans le menu.</p>";
}
?>
</div>
</div>