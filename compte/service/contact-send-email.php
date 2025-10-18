<?php

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

require '../PHPMailer/src/Exception.php';
require '../PHPMailer/src/PHPMailer.php';
require '../PHPMailer/src/SMTP.php';

// Set up the email content
$to = 'dahsylla00@gmail.com'; // Forwarding email address
$subject = 'New Property Contact';
$message = "
<!DOCTYPE html>
<html lang='fr'>
<head>
    <meta charset='UTF-8'>
    <meta name='viewport' content='width=device-width, initial-scale=1.0'>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }
        .email-container {
            width: 100%;
            background-color: #ffffff;
            margin: 20px auto;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            max-width: 600px;
        }
        h1 {
            color: #333;
            font-size: 24px;
            text-align: center;
        }
        p {
            color: #666;
            line-height: 1.6;
        }
        .info {
            margin: 10px 0;
            padding: 15px;
            background-color: #f9f9f9;
            border-left: 4px solid #007BFF;
        }
        .info strong {
            color: #007BFF;
        }
        .button-container {
            text-align: center;
            margin-top: 20px;
        }
        .button {
            background-color: #007BFF;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            display: inline-block;
        }
        .footer {
            margin-top: 20px;
            text-align: center;
            font-size: 12px;
            color: #888;
        }
    </style>
</head>
<body>
    <div class='email-container'>
        <h1>New Property Contact</h1>
        <p>Hello,</p>
        <p>You have received a new property inquiry with the following details:</p>

        <div class='info'>
            <strong>Service:</strong> $service <br>
            <strong>Email:</strong> $email <br>
            <strong>Phone:</strong> $phone <br>
            <strong>WhatsApp:</strong> $whatsapp <br>
            <strong>Property Type:</strong> $property_type <br>
            <strong>Price Range:</strong> $price_range <br>
            <strong>Description:</strong> $description
        </div>

        <p>$consent_message</p>

        <div class='button-container'>
            <a href='www.maisonenafrique.com/admin' class='button'>View Details</a>
        </div>

        <div class='footer'>
            <p>This message was sent by Maison en Afrique.</p>
        </div>
    </div>

</body>
</html>
";

// Create a new PHPMailer instance
$mail = new PHPMailer(true);

try {
    // Configure SMTP settings
    $mail->isSMTP();
    $mail->Host = 'smtp.hostinger.com';
    $mail->SMTPAuth = true;
    $mail->Username = 'contact@maisonenafrique.com';
    $mail->SMTPDebug = 0;
    $mail->Password = 'Se+SBs.ZunVf6rf'; // Replace with your actual email password
    $mail->SMTPSecure = 'tls';
    $mail->Port = 587;

    // Set the email details
    $mail->setFrom('contact@maisonenafrique.com', 'Maison en Afrique');
    $mail->addAddress($to);
    $mail->Subject = $subject;
    $mail->isHTML(true);
    $mail->Body = $message;
    $mail->AltBody = strip_tags($message);

    if ($mail->send()) {
        $email_msg[] = 'Email sent successfully';
    } else {
        $email_msg[] = 'Email could not be sent. Mailer Error: ' . $mail->ErrorInfo;
    }

} catch (Exception $e) {
    $email_msg[] = 'Message could not be sent. PHPMailer Error: ' . $e->getMessage();
}

?>
