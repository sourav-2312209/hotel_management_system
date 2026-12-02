
<?php
include "db.php";

$message = "";

// Fetch all hotels for dropdown
$hotelQuery = "SELECT Hotel_ID, Hotel_Name FROM hotel";
$hotelResult = mysqli_query($conn, $hotelQuery);

if (isset($_POST['submit'])) {

    $roomID = $_POST['Room_ID'];
    $roomNumber = $_POST['Room_Number'];
    $roomType = $_POST['Room_Type'];
    $floorNumber = $_POST['Floor_Number'];
    $capacity = $_POST['Capacity'];
    $nightlyRate = $_POST['Nightly_Rate'];
    $availabilityStatus = $_POST['Availability_Status'];
    $hotelID = $_POST['Hotel_ID'];

    $sql = "INSERT INTO room
    (Room_ID, Room_Number, Room_Type, Floor_Number, Capacity,
    Nightly_Rate, Availability_Status, Hotel_ID)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    $stmt = mysqli_prepare($conn, $sql);

    mysqli_stmt_bind_param(
        $stmt,
        "sssiidss",
        $roomID,
        $roomNumber,
        $roomType,
        $floorNumber,
        $capacity,
        $nightlyRate,
        $availabilityStatus,
        $hotelID
    );

    if (mysqli_stmt_execute($stmt)) {
        $message = "Room added successfully!";
    } else {
        $message = "Error: " . mysqli_stmt_error($stmt);
    }

    mysqli_stmt_close($stmt);
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Add Room</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<div class="container">

    <h2>Add New Room</h2>

    <?php if ($message != "") { ?>
        <p><?php echo htmlspecialchars($message); ?></p>
    <?php } ?>

    <form method="POST">

        <label>Room ID</label>
        <input type="text" name="Room_ID" maxlength="10" required>

        <br><br>

        <label>Room Number</label>
        <input type="text" name="Room_Number" maxlength="5" required>

        <br><br>

        <label>Room Type</label>
        <select name="Room_Type" required>
            <option value="">Select Room Type</option>
            <option value="Standard">Standard</option>
            <option value="Double">Double</option>
            <option value="Twin">Twin</option>
            <option value="Single">Single</option>
            <option value="Deluxe">Deluxe</option>
            <option value="Suit">Suit</option>
        </select>

        <br><br>

        <label>Floor Number</label>
        <input type="number" name="Floor_Number" min="0" required>

        <br><br>

        <label>Capacity</label>
        <select name="Capacity" required>
            <option value="">Select Capacity</option>
            <option value="1">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
            <option value="4">4</option>
        </select>

        <br><br>

        <label>Nightly Rate</label>
        <input type="number" name="Nightly_Rate" step="0.01" min="0" required>

        <br><br>

        <label>Availability Status</label>
        <select name="Availability_Status" required>
            <option value="">Select Status</option>
            <option value="Available">Available</option>
            <option value="Not Available">Not Available</option>
            <option value="Booked">Booked</option>
        </select>

        <br><br>

        <label>Hotel</label>
        <select name="Hotel_ID" required>
            <option value="">Select Hotel</option>

            <?php while ($hotel = mysqli_fetch_assoc($hotelResult)) { ?>
                <option value="<?php echo htmlspecialchars($hotel['Hotel_ID']); ?>">
                    <?php echo htmlspecialchars($hotel['Hotel_ID'] . " - " . $hotel['Hotel_Name']); ?>
                </option>
            <?php } ?>

        </select>

        <br><br>

        <button type="submit" name="submit">Add Room</button>

        <a href="view.php" class="btn">View Rooms</a>

    </form>

</div>

</body>
</html>
