<?php
session_start();

error_reporting(-1);
ini_set('display_errors', 'On');
set_error_handler("var_dump");

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP;
use PHPMailer\PHPMailer\Exception;

require '../PHPMailer/src/Exception.php';
require '../PHPMailer/src/PHPMailer.php';
require '../PHPMailer/src/SMTP.php';

include $_SERVER['DOCUMENT_ROOT'] . '/db_connection.php';

error_reporting(E_ALL);
ini_set('display_errors', 1);


if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (isset($_POST['email'])) {
        // Step 1: Check if email exists and send OTP
        $email = $_POST['email'];

        // Validate the email
        if (empty($email)) {
            echo json_encode(array("success" => false, "message" => "Veuillez saisir votre adresse e-mail."));
            exit;
        }

        // Check if the email exists in the database
        $sql = "SELECT * FROM users WHERE email = '$email'";
        $result = $connection->query($sql);

        if ($result->num_rows == 1) {
            // Generate and send OTP to the user's email
            $otp = generateOTP($email);
            // Here you can implement the code to send the OTP to the user's email

            // Store the OTP in the session for verification
            $_SESSION['otp'] = $otp;
            $_SESSION['email'] = $email;

        } else {
            echo json_encode(array("success" => false, "message" => "L'émail n'existe pas."));
        }
    } elseif (isset($_POST['otp']) && isset($_POST['newPassword']) && isset($_POST['confirmPassword'])) {
        // Step 2: Verify OTP and update password
        $otp = $_POST['otp'];
        $newPassword = $_POST['newPassword'];
        $confirmPassword = $_POST['confirmPassword'];

        // Validate the OTP, new password, and confirm password
        if (empty($otp) || empty($newPassword) || empty($confirmPassword)) {
            echo json_encode(array("success" => false, "message" => "Veuillez saisir le code OTP, le nouveau mot de passe et le mot de passe de confirmation."));
            exit;
        }

        // Check if the entered OTP matches the stored OTP in the session
        if ($_SESSION['otp'] == $otp) {
            // Check if the new password and confirm password match
            if ($newPassword === $confirmPassword) {
                // Get the email from the session
                $email = $_SESSION['email'];

                // Hash the new password
                $hashedPassword = password_hash($newPassword, PASSWORD_DEFAULT);

                // Update the password in the database
                $sql = "UPDATE users SET password = '$hashedPassword' WHERE email = '$email'";

                if ($connection->query($sql) === TRUE) {

                    // Fetch the user ID based on the email
                    $fetch_user_sql = "SELECT id FROM users WHERE email = ?";
                    $fetch_user_stmt = $connection->prepare($fetch_user_sql);
                    $fetch_user_stmt->bind_param("s", $email);
                    $fetch_user_stmt->execute();
                    $fetch_user_stmt->bind_result($user_id);
                    $fetch_user_stmt->fetch();
                    $fetch_user_stmt->close();

                    if ($user_id) {
                        // Log the password reset event in password_reset_log
                        $ip_address = $_SERVER['REMOTE_ADDR'];
                        $user_agent = $_SERVER['HTTP_USER_AGENT'];
                        $method = 'OTP'; // This could vary based on your reset method
                        $success = 1; // Password reset successful

                        // Insert into password_reset_log
                        $log_sql = "INSERT INTO password_reset_log (user_id, email, ip_address, user_agent, success, method)
                                    VALUES (?, ?, ?, ?, ?, ?)";
                        $log_stmt = $connection->prepare($log_sql);
                        $log_stmt->bind_param("isssis", $user_id, $email, $ip_address, $user_agent, $success, $method);
                        $log_stmt->execute();
                        $log_stmt->close();
                    }

                    $_SESSION['user_id'] = $user_id;

                    echo json_encode(array("success" => true, "message" => "Mot de passe mis à jour avec succès."));
                } else {
                    echo json_encode(array("success" => false, "message" => "Erreur lors de la mise à jour du mot de passe : " . $connection->error));
                }
            } else {
                echo json_encode(array("success" => false, "message" => "Le nouveau mot de passe et la confirmation ne correspondent pas."));
            }
        } else {
            echo json_encode(array("success" => false, "message" => "OTP invalide."));
        }

        // Clear the OTP and email from the session
        unset($_SESSION['otp']);
        unset($_SESSION['email']);
    }
}

// Function to generate a random OTP
function generateOTP($email)
{
    // Generate a random 6-digit OTP
    $otp = rand(100000, 999999);

    // You can implement any additional logic for OTP generation if needed
    // Send the OTP to the user's email
$mail = new PHPMailer(true);
try {
    $mail->isSMTP();
    $mail->Host = 'smtp.hostinger.com';
    $mail->SMTPAuth = true;
    $mail->Username = 'contact@maisonenafrique.com';
    $mail->SMTPDebug = 0;
    $mail->Password = 'Se+SBs.ZunVf6rf'; // Replace with your actual email password
    $mail->SMTPSecure = 'tls';
    $mail->Port = 587;
    $mail->CharSet = 'UTF-8';

    // Sender and recipient details
    $mail->setFrom('contact@maisonenafrique.com', 'Maison en Afrique');
    $mail->addAddress($email);

    // Email content
    $mail->isHTML(true);
    $mail->Subject = $otp . ' - Votre code de vérification OTP';
    $mail->Body = '
        <h2>Vérification du code OTP</h2>
        <p>Bonjour,</p>
        <p>Voici votre code OTP pour la réinitialisation du mot de passe :</p>
        <h3>'.$otp.'</h3>
        <p>Veuillez utiliser ce code pour compléter le processus de réinitialisation du mot de passe.</p>
        <p>Merci,</p>
        <p>L\'équipe Maison en Afrique</p>
    ';


    // Send the email
    $mail->send();

    echo json_encode(array("success" => true, "message" => "Le code OTP a été envoyé à votre adresse e-mail."));
} catch (Exception $e) {
    echo json_encode(array("success" => false, "message" => "Échec de l'envoi du code OTP : " . $mail->ErrorInfo));
}

    return $otp;
}

// Close the database connection
$connection->close();
?>
