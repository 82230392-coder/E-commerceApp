<?php
include 'config.php';

$data = json_decode(file_get_contents("php://input"));

if (!empty($data->user_id)) {
    $user_id = $data->user_id;
    $total_price = $data->total_price;

    $sql = "INSERT INTO orders (user_id, total_price) VALUES (:user_id, :total_price)";
    $stmt = $conn->prepare($sql);
    $stmt->bindParam(':user_id', $user_id);
    $stmt->bindParam(':total_price', $total_price);

    if ($stmt->execute()) {
        echo json_encode(["status" => "success", "message" => "Order placed successfully"]);
    } else {
        echo json_encode(["status" => "error", "message" => "Failed to place order"]);
    }
} else {
    echo json_encode(["status" => "error", "message" => "Incomplete data"]);
}
?>
