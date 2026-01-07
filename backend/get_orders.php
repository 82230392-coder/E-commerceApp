<?php
include 'config.php';

if (!empty($_GET['user_id'])) {
    $user_id = $_GET['user_id'];

    $sql = "SELECT * FROM orders WHERE user_id = :user_id ORDER BY order_date DESC";
    $stmt = $conn->prepare($sql);
    $stmt->bindParam(':user_id', $user_id);
    $stmt->execute();
    $orders = $stmt->fetchAll(PDO::FETCH_ASSOC);

    echo json_encode($orders);
} else {
    echo json_encode(["status" => "error", "message" => "User ID required"]);
}
?>
