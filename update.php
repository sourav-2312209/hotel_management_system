
<?php
include "db.php";

if (isset($_GET['id'])) {

    $roomID = $_GET['id'];

    $sql = "SELECT * FROM room WHERE Room_ID = ?";
    $stmt = mysqli_prepare($conn, $sql);
    mysqli_stmt_bind_param($stmt, "s", $roomID);
    mysqli_stmt_execute($stmt);

    $result = mysqli_stmt_get_result($stmt);
    $row = mysqli_fetch_assoc($result);

    mysqli_stmt_close($stmt);

    if (!$row) {
        die("Room not found!");
    }

} else {
    die("Room ID not provided!");
}

// Fetch hotels for dropdown
$hotelQuery = "SELECT Hotel_ID, Hotel_Name FROM hotel";
$hotelResult = mysqli_query($conn, $hotelQuery);

if (isset($_POST['update'])) {

    $roomNumber = $_POST['Room_Number'];
    $roomType = $_POST['Room_Type'];
    $floorNumber = $_POST['Floor_Number'];
    $capacity = $_POST['Capacity'];
    $nightlyRate = $_POST['Nightly_Rate'];
    $availabilityStatus = $_POST['Availability_Status'];
    $hotelID = $_POST['Hotel_ID'];

    $sql = "UPDATE room SET
        Room_Number = ?,
        Room_Type = ?,
        Floor_Number = ?,
        Capacity = ?,
        Nightly_Rate = ?,
        Availability_Status = ?,
        Hotel_ID = ?
        WHERE Room_ID = ?";

    $stmt = mysqli_prepare($conn, $sql);

    mysqli_stmt_bind_param(
        $stmt,
        "ssiidsss",
        $roomNumber,
        $roomType,
        $floorNumber,
        $capacity,
        $nightlyRate,
        $availabilityStatus,
        $hotelID,
        $roomID
    );

    if (mysqli_stmt_execute($stmt)) {

        mysqli_stmt_close($stmt);
        header("Location: view.php");
        exit();

    } else {
        echo "Error: " . mysqli_stmt_error($stmt);
    }

    mysqli_stmt_close($stmt);
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Update Room</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h2>Update Room Information</h2>

    <form method="POST">

        <label>Room ID</label>
        <input type="text"
            value="<?php echo htmlspecialchars($row['Room_ID']); ?>"
            readonly>

        <br><br>

        <label>Room Number</label>
        <input type="text" name="Room_Number" maxlength="5"
            value="<?php echo htmlspecialchars($row['Room_Number']); ?>" required>

        <br><br>

        <label>Room Type</label>
        <select name="Room_Type" required>
            <?php
            $roomTypes = ['Standard', 'Double', 'Twin', 'Single', 'Deluxe', 'Suit'];
            foreach ($roomTypes as $type) {
                $selected = ($row['Room_Type'] == $type) ? 'selected' : '';
                echo "<option value=\"$type\" $selected>$type</option>";
            }
            ?>
        </select>

        <br><br>

        <label>Floor Number</label>
        <input type="number" name="Floor_Number" min="0"
            value="<?php echo htmlspecialchars($row['Floor_Number']); ?>" required>

        <br><br>

        <label>Capacity</label>
        <select name="Capacity" required>
            <?php
            foreach (['1', '2', '3', '4'] as $cap) {
                $selected = ($row['Capacity'] == $cap) ? 'selected' : '';
                echo "<option value=\"$cap\" $selected>$cap</option>";
            }
            ?>
        </select>

        <br><br>

        <label>Nightly Rate</label>
        <input type="number" name="Nightly_Rate" step="0.01" min="0"
            value="<?php echo htmlspecialchars($row['Nightly_Rate']); ?>" required>

        <br><br>

        <label>Availability Status</label>
        <select name="Availability_Status" required>
            <?php
            $statuses = ['Available', 'Not Available', 'Booked'];
            foreach ($statuses as $status) {
                $selected = ($row['Availability_Status'] == $status) ? 'selected' : '';
                echo "<option value=\"$status\" $selected>$status</option>";
            }
            ?>
        </select>

        <br><br>

        <label>Hotel</label>
        <select name="Hotel_ID" required>

            <?php while ($hotel = mysqli_fetch_assoc($hotelResult)) { ?>

                <option value="<?php echo htmlspecialchars($hotel['Hotel_ID']); ?>"
                    <?php echo ($row['Hotel_ID'] == $hotel['Hotel_ID']) ? 'selected' : ''; ?>>

                    <?php echo htmlspecialchars($hotel['Hotel_ID'] . " - " . $hotel['Hotel_Name']); ?>

                </option>

            <?php } ?>

        </select>

        <br><br>

        <button type="submit" name="update">Update Room</button>

        <a href="view.php" class="btn">Back</a>

    </form>

</div>

</body>
</html>
