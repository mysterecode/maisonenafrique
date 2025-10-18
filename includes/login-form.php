<div class=login-container id=login-container>
<div class=login>
<button class=close-login onclick=toggleLoginContainer()><span>&times;</span></button>
<div class=p-login>
<div class=lg-container id=lg-container>
<div class=login-titre><h2>Connexion</h2></div>
<div class=login-input>
<label for=login-email>Adresse Email :</label> <br>
<input type=email id=login-email placeholder=Email required> <br><br>
<label for=login-password>Mot de passe :</label><br>
<input type=password id=login-password placeholder="Mot de passe" required> <br>
<div class=f-passw><a href=/compte/mot-de-passe-oublie.php aria-label="mot de passe oublie" rel=nofollow>mot de passe oublié?</a></div><br>
<button class=login-btn id=log-in-btn onclick=loginUser()>Se connecter</button><br> <br>
<span class=connect-option>Envie de nous rejoindre ? <span class=blue id=create-account onclick=switchToSignup()>Créer un compte</span></span>
</div>
</div>
<div class=sp-container id=sp-container>
<div class=login-titre><h2>Inscription</h2></div>
<div class=login-input>
<label for=sign-up-mail>Adresse Email :</label> <br>
<input type=email id=sign-up-mail placeholder=Email required> <br><br>
<label for=sign-up-password>Mot de passe :</label><br>
<input type=password id=sign-up-password placeholder="Mot de passe" required> <br><br>
<label for=confirm-sign-up-password>Confirmer le Mot de passe :</label><br>
<input type=password id=confirm-sign-up-password placeholder="Mot de passe" required> <br><br>
<button class=login-btn id=sign-up-btn onclick=signupUser()>S'inscrire</button><br><br>
<span class=connect-option>Vous avez déjà un compte ? <span class=blue id=log-to-account onclick=switchToLogin()>Me connecter</span></span>
</div>
</div>
</div>
</div>
</div>
<script src="https://code.jquery.com/jquery-3.6.4.min.js" defer></script>
<script src="/assets/js/loginv2.js" defer></script>
<script defer>
  document.getElementById('login-container').addEventListener('click', function (event) {
        if (!event.target.closest('.login')) {
            toggleLoginContainer();
        }
    });
</script>