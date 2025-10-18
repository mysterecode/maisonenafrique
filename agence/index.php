<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agence Maison en Afrique - Bientôt Disponible</title>
    <link rel="icon" href="compte-icon.png" type="image/png">
    <meta name="robots" content="noindex, nofollow">
    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Arial', sans-serif;
        }

        body, html {
            height: 100%;
            background-color: #e3f2fd;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #2c3e50;
            overflow-x: hidden;
        }

        .container {
            text-align: center;
            max-width: 800px;
            width: calc(100% - 40px);
            padding: 50px;
            background: #ffffff;
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.2);
            border-radius: 12px;
            position: relative;
            overflow: hidden;
            animation: fadeIn 1s ease-out;
        }

        h1 {
            font-size: 2.5em;
            margin-bottom: 20px;
            font-weight: bold;
            color: #1565c0;
        }

        p {
            font-size: 1.2em;
            line-height: 1.6;
            color: #616161;
            margin-bottom: 30px;
        }

        .cta-button {
            display: inline-block;
            padding: 12px 30px;
            background-color: #1565c0;
            color: #ffffff;
            font-size: 1.1em;
            font-weight: 600;
            border-radius: 30px;
            text-decoration: none;
            transition: background-color 0.3s, transform 0.2s;
        }

        .cta-button:hover {
            background-color: #0d47a1;
            transform: translateY(-3px);
        }

        .circle {
            position: absolute;
            background: rgba(21, 101, 192, 0.15);
            border-radius: 50%;
            opacity: 0.5;
            pointer-events: none;
        }

        .circle-1 {
            width: 200px;
            height: 200px;
            top: -50px;
            left: -50px;
            animation: float 6s infinite ease-in-out;
        }

        .circle-2 {
            width: 250px;
            height: 250px;
            bottom: -100px;
            right: -100px;
            animation: float 8s infinite ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
        }

        @media (max-width: 600px) {
            h1 { font-size: 2em; }
            p { font-size: 1em; }
            .cta-button { font-size: 1em; padding: 10px 20px; }
            .circle-1, .circle-2 {
                display: none;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Bienvenue à l'Agence</h1>
        <p>Nous sommes en train de préparer notre plateforme pour vous aider à gérer vos besoins immobiliers de manière efficace. Restez à l'écoute!</p>
        <a href="mailto:contact@maisonenafrique.com" class="cta-button">Contactez-nous</a>
    </div>
    <div class="circle circle-1"></div>
    <div class="circle circle-2"></div>
</body>
</html>