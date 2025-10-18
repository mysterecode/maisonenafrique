<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Explore - Maison en Afrique</title>
    <link rel="icon" href="icon.png" type="image/png">
    <meta name="robots" content="noindex, nofollow">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        body, html {
            height: 100%;
            background: linear-gradient(145deg, #5a9dff, #ffc371);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #333;
            overflow: hidden;
        }

        .container {
            text-align: center;
            padding: 40px 30px;
            background: rgba(255, 255, 255, 0.85);
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            max-width: 450px;
            width: 90%;
            backdrop-filter: blur(8px);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .container:hover {
            transform: scale(1.03);
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
        }

        h1 {
            font-size: 2.4em;
            color: #00308F;
            margin-bottom: 15px;
            letter-spacing: 1px;
            animation: fadeInDown 1s ease;
        }

        p {
            font-size: 1.1em;
            color: #555;
            margin-bottom: 30px;
            line-height: 1.6;
            animation: fadeInUp 1.5s ease;
        }

        .icon {
            width: 80px;
            margin-bottom: 20px;
            animation: fadeIn 1.5s ease;
        }

        .pulse {
            display: inline-block;
            width: 15px;
            height: 15px;
            background-color: #00308F;
            border-radius: 50%;
            animation: pulse 1.2s infinite;
            position: relative;
        }

        .pulse::after {
            content: '';
            width: 100%;
            height: 100%;
            border-radius: 50%;
            position: absolute;
            top: 0;
            left: 0;
            border: 2px solid #ffc371;
            animation: ripple 1.5s infinite;
        }

        /* Keyframe Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.2); }
        }

        @keyframes ripple {
            0% {
                transform: scale(1);
                opacity: 1;
            }
            100% {
                transform: scale(2.5);
                opacity: 0;
            }
        }

        /* Responsive Styling */
        @media (max-width: 500px) {
            h1 {
                font-size: 2em;
            }

            p {
                font-size: 1em;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <img src="icon.png" alt="Explore Icon" class="icon">
        <h1>Explorez l'Afrique</h1>
        <p>Découvrez bientôt les meilleures offres, destinations et biens immobiliers en Afrique. Notre page est en cours de préparation !</p>
        <div class="pulse"></div>
    </div>
</body>
</html>