<!DOCTYPE html>
<html lang="fr">
<head>
<title>Mot de passe oublié</title>
<meta name="description" content="Réinitialisez facilement votre mot de passe pour accéder à votre compte. Suivez les étapes simples pour récupérer votre mot de passe et continuer à utiliser nos services">
<?php 
$v_index = "noindex, nofollow";
include $_SERVER['DOCUMENT_ROOT'] . '/includes/head-link.php';  
?>
<link rel="stylesheet" href="/assets/css/forget-pass.css">
</head>
<body>
<?php 
session_start();
include $_SERVER['DOCUMENT_ROOT'] . '/includes/header.php'; 
?>
<div class=changePassword>
<div class=changePasswordsubdiv>
<h1 class=changePasswordsubdivTitle>Mot de passe oublié</h1>
<div id=email-section>
<label for=email>Email:</label><br>
<input type=email id=email name=email required><br><br>
<button onclick=sendOTP() id=send-button>Envoyer le code OTP</button>
<div id=count-down-msg></div>
</div>
<br>
<div id=otp-section>
<label for=otp>Entrez le code OTP :</label> <br>
<input id=otp required>
</div>
<br>
<div id=password-section>
<label for=new-password>Nouveau mot de passe :</label> <br>
<input type=password id=new-password required><br><br>
<label for=confirm-password>Confirmez le mot de passe :</label><br>
<input type=password id=confirm-password required><br><br>
<button id=updatePassword onclick=updatePassword()>Mettre à jour le mot de passe</button>
</div>
<br>
<div id=message></div>
</div>
</div>
<script defer>

function sendOTP() {
  var email = document.getElementById('email').value;

  if (email === "") {
    document.getElementById('message').innerHTML = "Veuillez entrer votre adresse e-mail.";
    return;
  }

  // Disable button and start countdown
  document.getElementById('send-button').disabled = true;
  startCountdown(30);

  document.getElementById('send-button').innerHTML = "Envoyé";

  var xhr = new XMLHttpRequest();
  xhr.open("POST", "service/update_password.php", true);
  xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
  xhr.onreadystatechange = function() {
    if (xhr.readyState === 4 && xhr.status === 200) {
      console.log(xhr.responseText); 
      try {
        var response = JSON.parse(xhr.responseText);
        console.log(response); 
        document.getElementById('message').innerHTML = response.message;
         if (response.success) {
          // Nothing to change here 
        }
      } catch (error) {
        console.log(error);
      }
    }
  };
  xhr.send("email=" + email);
}

function startCountdown(seconds) {
  var countdownElement = document.getElementById('count-down-msg');
  countdownElement.innerHTML = "Renvoyer le code dans " + seconds + " secondes";

  var intervalId = setInterval(function() {
    seconds--;
    countdownElement.innerHTML = "Renvoyer le code dans " + seconds + " secondes";
    if (seconds === 0) {
      clearInterval(intervalId);
      countdownElement.innerHTML = "";
      document.getElementById('send-button').disabled = false;
      document.getElementById('send-button').innerHTML = "Envoyer le code OTP";
    }
  }, 1000);
}

  
  function updatePassword() {
      var otp = document.getElementById('otp').value;
      var newPassword = document.getElementById('new-password').value;
      var confirmPassword = document.getElementById('confirm-password').value;
  
      if (otp === "" || newPassword === "" || confirmPassword === "") {
          document.getElementById('message').innerHTML = "Veuillez entrer le code OTP, le nouveau mot de passe et la confirmation du mot de passe.";
          return;
      }

     if (newPassword !== confirmPassword) {
        document.getElementById('message').innerHTML = "Le nouveau mot de passe et la confirmation du mot de passe ne correspondent pas.";
      return;
      }
  
    if (newPassword.length < 8) {
        document.getElementById('message').innerHTML = "Le mot de passe doit comporter au moins 8 caractères.";
        return;
    }
    
      var xhr = new XMLHttpRequest();
      xhr.open("POST", "service/update_password.php", true);
      xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
      xhr.onreadystatechange = function() {
          if (xhr.readyState === 4 && xhr.status === 200) {
              var response = JSON.parse(xhr.responseText);
              document.getElementById('message').innerHTML = response.message;
              
            if (response.success) {
                var button = document.getElementById('updatePassword');
                button.innerHTML = 'Mise à jour réussie';
                button.disabled = true;

            setTimeout(function() {
                document.getElementById('message').innerHTML = "Redirection en cours...";
        
                  setTimeout(function() {
                    window.location.href = "/";
                }, 5000);
            }, 2000); 
            }
          }
      };
      xhr.send("otp=" + otp + "&newPassword=" + newPassword + "&confirmPassword=" + confirmPassword);
  }  
      
</script>
<?php include $_SERVER['DOCUMENT_ROOT'] . '/includes/footer.php'; ?>
</body>
</html>