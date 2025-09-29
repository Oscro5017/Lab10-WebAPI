<?php
include 'config.php';

$method = $_SERVER['REQUEST_METHOD'];
$id = isset($_GET['id']) ? intval($_GET['id']) : null;

switch ($method) {
    case 'GET':
        if ($id) {
            $sql = "SELECT * FROM products WHERE id=$id";
            $result = $conn->query($sql);
            $product = $result->fetch_assoc();
            echo json_encode($product);
        } else {
            $sql = "SELECT * FROM products";
            $result = $conn->query($sql);
            $products = [];
            while($row = $result->fetch_assoc()) {
                $products[] = $row;
            }
            echo json_encode($products);
        }
        break;

    case 'POST':
        $data = json_decode(file_get_contents('php://input'), true);
        $title = $data['title'];
        $description = $data['description'];
        $price = $data['price'];
        $category = $data['category'];
        $image = $data['image'];
        $sql = "INSERT INTO products (title, description, price, category, image) VALUES ('$title','$description','$price','$category','$image')";
        if ($conn->query($sql) === TRUE) {
            echo json_encode(["message" => "Product added successfully", "id" => $conn->insert_id]);
        } else {
            echo json_encode(["error" => $conn->error]);
        }
        break;

    case 'PUT':
        if (!$id) { echo json_encode(["error" => "ID required"]); exit; }
        $data = json_decode(file_get_contents('php://input'), true);
        $title = $data['title'];
        $description = $data['description'];
        $price = $data['price'];
        $category = $data['category'];
        $image = $data['image'];
        $sql = "UPDATE products SET title='$title', description='$description', price='$price', category='$category', image='$image' WHERE id=$id";
        if ($conn->query($sql) === TRUE) {
            echo json_encode(["message" => "Product updated successfully"]);
        } else {
            echo json_encode(["error" => $conn->error]);
        }
        break;

    case 'DELETE':
        if (!$id) { echo json_encode(["error" => "ID required"]); exit; }
        $sql = "DELETE FROM products WHERE id=$id";
        if ($conn->query($sql) === TRUE) {
            echo json_encode(["message" => "Product deleted successfully"]);
        } else {
            echo json_encode(["error" => $conn->error]);
        }
        break;

    default:
        echo json_encode(["error" => "Invalid request method"]);
}
$conn->close();
?>
