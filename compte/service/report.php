<?php

error_reporting(-1);
ini_set('display_errors', 'On');
set_error_handler("var_dump");

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

require '../PHPMailer/src/Exception.php';
require '../PHPMailer/src/PHPMailer.php';
require '../PHPMailer/src/SMTP.php';


$titre = $_POST['titre'];
$description = $_POST['description'];
$email = $_POST['email'];

// Set up the email content
$to = 'dahsylla00@gmail.com'; // Forwarding email address
$subject = 'Problem reporting';
$message = "titre: $titre\n\n";
$message .= "Description: $description\n\n
user email: $email";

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
    $mail->Body = $message;

    // Send the email
    $mail->send();

    echo 'Votre message a été envoyé avec succès.';
} catch (Exception $e) {
    echo 'Une erreur s\'est produite lors de l\'envoi du message: ' . $mail->ErrorInfo;
}
?>