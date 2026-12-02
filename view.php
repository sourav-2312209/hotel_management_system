
<?php
include "db.php";

$sql = "SELECT * FROM room";
$result = mysqli_query($conn, $sql);
?>

<!DOCTYPE html>
<html>
<head>
    <title>Room Management</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h2>Room Management</h2>

    <p>View and manage all room information.</p>

    <a href="form.php" class="btn">+ Add New Room</a>

    <br><br>

    <table>
        <tr>
            <th>Room ID</th>
            <th>Room Number</th>
            <th>Room Type</th>
            <th>Floor Number</th>
            <th>Capacity</th>
            <th>Nightly Rate</th>
            <th>Availability Status</th>
            <th>Hotel ID</th>
            <th>Action</th>
        </tr>

        <?php while ($row = mysqli_fetch_assoc($result)) { ?>

        <tr>
            <td><?php echo htmlspecialchars($row['Room_ID']); ?></td>
            <td><?php echo htmlspecialchars($row['Room_Number']); ?></td>
            <td><?php echo htmlspecialchars($row['Room_Type']); ?></td>
            <td><?php echo htmlspecialchars($row['Floor_Number']); ?></td>
            <td><?php echo htmlspecialchars($row['Capacity']); ?></td>
            <td><?php echo htmlspecialchars($row['Nightly_Rate']); ?></td>
            <td><?php echo htmlspecialchars($row['Availability_Status']); ?></td>
            <td><?php echo htmlspecialchars($row['Hotel_ID']); ?></td>

            <td>
                <a href="update.php?id=<?php echo urlencode($row['Room_ID']); ?>">
                    Update
                </a>

                <form method="POST" action="delete.php"
                    onsubmit="return confirm('Are you sure you want to delete this room?');">

                    <input type="hidden" name="Room_ID"
                        value="<?php echo htmlspecialchars($row['Room_ID']); ?>">

                    <button type="submit" name="delete" class="btn-delete">
                        Delete
                    </button>

                </form>
            </td>
        </tr>

        <?php } ?>

    </table>

</div>

</body>
</html>
