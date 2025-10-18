<!DOCTYPE html>
<html lang="fr">
<head>
<?php
$v_index = "noindex, nofollow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';
?>
<title>Signaler un Problème | Maison en Afrique - Assistance et Support</title>
<meta name="description" content="Rencontrez-vous un problème sur Maison en Afrique ? Utilisez notre formulaire de signalement pour nous faire part de toute difficulté liée à nos services, annonces ou fonctionnalités. Nous sommes là pour vous aider et améliorer votre expérience.">
</head>
<body>
<?php
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php';
?>
<main>
    <div class="error-container">
        <div class="error-box">
            <h1 class="error-title">Signaler un Problème</h1>
            
            <form id="problem-form" onsubmit="submitProblem(event)">
                <div class="form-group">
                    <input type="email" id="email" name="email" placeholder="Saisissez votre email..." required>
                </div>
                
                <div class="form-group">
                    <input type="text" id="title" name="title" placeholder="Saisissez le titre..." required>
                </div>
                
                <div class="form-group">
                    <textarea id="description" name="description" placeholder="Veuillez décrire le problème que vous rencontrez..." rows="6" required></textarea>
                </div>
                
                <div class="form-group">
                    <button type="submit" id="submit">
                        <span class="button-text">Envoyer</span>
                        <span class="loading-icon" id="loading-icon"></span>
                    </button>
                </div>
                
                <div id="message"></div>
            </form>
        </div>
    </div>
</main>

<style>
    main {
        font-family: 'Lato', sans-serif;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        background-color: #f9f9f9;
    }

    .error-container {
        display: flex;
        justify-content: center;
        align-items: center;
        width: 100%;
    }

    .error-box {
        background: #ffffff;
        border-radius: 8px;
        padding: 40px 20px;
        width: 100%;
        max-width: 400px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    .error-title {
        font-size: 26px;
        color: #00308F;
        margin-bottom: 20px;
    }

    .form-group {
        margin-bottom: 15px;
        width: 100%;
    }

    input, textarea {
        width: -webkit-fill-available;
        padding: 12px 16px;
        font-size: 16px;
        border: 1px solid #dde3ec;
        border-radius: 5px;
        outline: none;
        background-color: #fafafa;
        transition: border-color 0.2s;
    }

    input:focus, textarea:focus {
        border-color: #00308F;
    }

    textarea {
        resize: vertical;
        font-size: 16px;
    }

    #submit {
        width: -webkit-fill-available;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        background-color: #6a64f1;
        color: #ffffff;
        padding: 12px 20px;
        font-size: 16px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        transition: background-color 0.2s;
    }

    #submit:hover {
        background-color: #5a54e1;
    }

    .button-text {
        display: inline-block;
    }

    .loading-icon {
        width: 16px;
        height: 16px;
        border: 3px solid #ffffff;
        border-top: 3px solid transparent;
        border-radius: 50%;
        margin-left: 8px;
        animation: spin 1s linear infinite;
        display: none;
    }

    #submit.loading .button-text {
        display: none;
    }

    #submit.loading .loading-icon {
        display: inline-block;
    }

    #message {
        margin-top: 15px;
        font-size: 14px;
        color: red;
    }

    #message.success {
        color: green;
    }

    @keyframes spin {
        to { transform: rotate(360deg); }
    }

    @media (max-width: 768px) {
        .error-box {
            width: 90%;
        }
    }
</style>
<script defer>
function submitProblem(event) {
    event.preventDefault();

    const emailInput = document.getElementById("email");
    const titleInput = document.getElementById("title");
    const descriptionInput = document.getElementById("description");
    const messageBox = document.getElementById("message");
    const submitButton = document.getElementById("submit");

    const email = emailInput.value.trim();
    const title = titleInput.value.trim();
    const description = descriptionInput.value.trim();

    if (title.length < 8) {
        messageBox.textContent = "Veuillez saisir un titre d'au moins 10 caractères.";
        messageBox.classList.remove("success");
        return;
    }
    if (description.length < 30) {
        messageBox.textContent = "Veuillez fournir une description de votre problème d'au moins 30 caractères.";
        messageBox.classList.remove("success");
        return;
    }

    submitButton.textContent = "Envoi...";
    submitButton.classList.add("loading");

    fetch("service/report.php", {
        method: "POST",
        headers: { "Content-Type": "application/x-www-form-urlencoded" },
        body: new URLSearchParams({ email: email, titre: title, description: description })
    })
    .then(response => response.text())
    .then(data => {
        submitButton.textContent = "Envoyé !";
        submitButton.classList.remove("loading");
        submitButton.classList.add("sent");

        messageBox.textContent = data;
        messageBox.classList.add("success");
    })
    .catch(error => {
        console.error("Erreur:", error);
        messageBox.textContent = "Une erreur s'est produite. Veuillez réessayer.";
        messageBox.classList.remove("success");
    });
}

document.getElementById("problem-form").addEventListener("submit", submitProblem);
</script>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>
