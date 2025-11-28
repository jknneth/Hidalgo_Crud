<?php
session_start();
if (!isset($_SESSION['user_id'])) {
    header("Location: login.php");
    exit();
}

require 'config.php';

// Get all bookings with service name
$query = "
    SELECT b.id, b.customer_name, b.booking_date, b.booking_time, 
           s.name AS service_name, s.price
    FROM bookings b
    JOIN services s ON b.service_id = s.id
    ORDER BY b.booking_date DESC, b.booking_time DESC
";

$result = $conn->query($query);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Bookings</title>
</head>
<body>

<h2>Bookings</h2>

<table border="1" cellpadding="8">
    <tr>
        <th>ID</th>
        <th>Customer</th>
        <th>Service</th>
        <th>Date</th>
        <th>Time</th>
        <th>Actions</th>
    </tr>

    <?php while($row = $result->fetch_assoc()): ?>
    <tr>
        <td><?= $row['id']; ?></td>
        <td><?= $row['customer_name']; ?></td>
        <td><?= $row['service_name']; ?></td>
        <td><?= $row['booking_date']; ?></td>
        <td><?= $row['booking_time']; ?></td>

        <td>
            <a href="booking_edit.php?id=<?= $row['id']; ?>">Edit</a> | 
            <a href="booking_delete.php?id=<?= $row['id']; ?>" onclick="return confirm('Delete this booking?');">Delete</a>
        </td>
    </tr>
    <?php endwhile; ?>

</table>

</body>
</html>
