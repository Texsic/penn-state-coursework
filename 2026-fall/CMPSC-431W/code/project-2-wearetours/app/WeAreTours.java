/* CMPSC 431W Project 2: We Are Tours database program
   Mohammad Abu Shariha

   A menu-driven program that a We Are Tours booking agent can use with the
   we_are_tours Java DB (Derby) database:
     1. List the upcoming tours and the seats still open on each one
     2. Show a customer's booking history
     3. Book a customer on a tour
     4. Record a customer's satisfaction rating
   Options 3 and 4 enforce the business rules that the tables cannot enforce on
   their own: a tour never holds more customers than its vehicle has seats, a
   customer is never on two tours whose dates overlap, bookings close when a tour
   departs, and a rating is recorded only after the tour returns.
*/
package wearetours;

// Step 1: Import the JDBC class library
import java.sql.*;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.Scanner;

public class WeAreTours {

// Step 3: Create appropriate variables - the connection details and the keyboard input
    // Connection settings come from environment variables: DB_URL, DB_USER, DB_PASSWORD.
    static final String URL = System.getenv("DB_URL");
    static final String USER = System.getenv("DB_USER");
    static final String PASSWORD = System.getenv("DB_PASSWORD");
    static Scanner input = new Scanner(System.in);

    public static void main(String[] args) {

// Step 2: Load the driver.
//         The driver is already available and need not be loaded

        try {
// Step 4: The connection object
            Connection con = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Connected to the We Are Tours database.");

            int choice = 0;
            while (choice != 5) {
                System.out.println("\n===== We Are Tours =====");
                System.out.println("1 List upcoming tours   2 Booking history   3 Book a customer"
                        + "   4 Record a rating   5 Exit");
                choice = readInt("Choose an option (1-5): ");
                try {
                    switch (choice) {
                        case 1: listUpcomingTours(con); break;
                        case 2: showBookingHistory(con); break;
                        case 3: bookCustomer(con); break;
                        case 4: recordRating(con); break;
                        case 5: System.out.println("Goodbye."); break;
                        default: System.out.println("Please choose an option from 1 to 5.");
                    }
                } catch (SQLException e) {      // report the error and keep the menu running
                    System.err.println(e);
                }
            }
            con.close();
        } catch (SQLException e) {
            System.err.println(e);
        }
    }

    // Option 1: the query is hard coded, so a Statement object is used.
    static void listUpcomingTours(Connection con) throws SQLException {
// Step 5: The Prepared Statement object - the Statement object is used here
        Statement stmt = con.createStatement(ResultSet.TYPE_SCROLL_INSENSITIVE,
                ResultSet.CONCUR_READ_ONLY);
// Step 6: Setting the statement parameters - not required for this query
// Step 7: Binding the statement parameters - not required for this query
// Step 8: Executing the SQL statement
        ResultSet rs = stmt.executeQuery(
                "SELECT T.Tour_id, T.Tour_name, T.Departure_date, T.Return_date, "
              + "V.Passenger_capacity, COUNT(B.Customer_number) AS Booked "
              + "FROM TOUR T JOIN VEHICLE V ON V.Vehicle_id = T.Vehicle_id "
              + "LEFT OUTER JOIN BOOKING B ON B.Tour_id = T.Tour_id "
              + "WHERE T.Departure_date > CURRENT_DATE "
              + "GROUP BY T.Tour_id, T.Tour_name, T.Departure_date, T.Return_date, "
              + "V.Passenger_capacity ORDER BY T.Departure_date");
// Step 9: Processing the ResultSet
        System.out.printf("%n%-5s %-31s %-10s %-10s %5s %6s %6s%n", "Tour", "Name",
                "Departs", "Returns", "Seats", "Booked", "Open");
        while (rs.next()) {
            int seats = rs.getInt("PASSENGER_CAPACITY");
            int booked = rs.getInt("BOOKED");
            System.out.printf("%-5d %-31s %-10s %-10s %5d %6d %6s%n", rs.getInt("TOUR_ID"),
                    rs.getString("TOUR_NAME"), rs.getDate("DEPARTURE_DATE"),
                    rs.getDate("RETURN_DATE"), seats, booked,
                    seats > booked ? String.valueOf(seats - booked) : "FULL");
        }
        stmt.close();
    }

    // Option 2: the customer number comes from the user, so PreparedStatements are used.
    static void showBookingHistory(Connection con) throws SQLException {
// Step 3: Create appropriate variables
        int customer = readInt("Enter the customer number: ");
// Step 5: The Prepared Statement object
        PreparedStatement pstmt1 = con.prepareStatement(
                "SELECT Cust_fname, Cust_lname, Cust_city, Cust_state FROM CUSTOMER "
              + "WHERE Customer_number = ?");
// Step 6: Setting the statement parameters
        pstmt1.clearParameters();
// Step 7: Binding the statement parameters
        pstmt1.setInt(1, customer);
// Step 8: Executing the SQL statement
        ResultSet rs1 = pstmt1.executeQuery();
// Step 9: Processing the ResultSet
        if (!rs1.next()) {
            System.out.println("No customer with number " + customer + " was found.");
            pstmt1.close();
            return;
        }
        System.out.println("\nBooking history for " + rs1.getString("CUST_FNAME") + " "
                + rs1.getString("CUST_LNAME") + " of " + rs1.getString("CUST_CITY") + ", "
                + rs1.getString("CUST_STATE"));
        pstmt1.close();

// Steps 5 to 8 for the second query: the customer's bookings
        PreparedStatement pstmt2 = con.prepareStatement(
                "SELECT T.Tour_id, T.Tour_name, T.Departure_date, B.Room_type, B.Price_paid, "
              + "B.Satisfaction_rating, CASE WHEN T.Return_date < CURRENT_DATE THEN 'Completed' "
              + "WHEN T.Departure_date > CURRENT_DATE THEN 'Upcoming' ELSE 'On tour' END AS Status "
              + "FROM BOOKING B JOIN TOUR T ON T.Tour_id = B.Tour_id "
              + "WHERE B.Customer_number = ? ORDER BY T.Departure_date",
                ResultSet.TYPE_SCROLL_INSENSITIVE, ResultSet.CONCUR_READ_ONLY);
        pstmt2.clearParameters();
        pstmt2.setInt(1, customer);
        ResultSet rs2 = pstmt2.executeQuery();
// Step 9: Processing the ResultSet (the first row is checked, then the cursor is moved back)
        if (!rs2.next()) {
            System.out.println("This customer has no bookings.");
        } else {
            rs2.beforeFirst();
            BigDecimal total = BigDecimal.ZERO;
            System.out.printf("%-5s %-31s %-10s %-6s %9s %-9s %s%n", "Tour", "Name", "Departs",
                    "Room", "Price", "Status", "Rating");
            while (rs2.next()) {
                BigDecimal price = rs2.getBigDecimal("PRICE_PAID");
                int rating = rs2.getInt("SATISFACTION_RATING");
                String ratingText = rs2.wasNull() ? "none" : String.valueOf(rating);
                total = total.add(price);
                System.out.printf("%-5d %-31s %-10s %-6s %9.2f %-9s %s%n", rs2.getInt("TOUR_ID"),
                        rs2.getString("TOUR_NAME"), rs2.getDate("DEPARTURE_DATE"),
                        rs2.getString("ROOM_TYPE"), price, rs2.getString("STATUS"), ratingText);
            }
            System.out.printf("Total paid: $%,.2f%n", total);
        }
        pstmt2.close();
    }

    // Option 3: checks the business rules, then inserts the booking in one transaction.
    static void bookCustomer(Connection con) throws SQLException {
// Step 3: Create appropriate variables
        int customer = readInt("Enter the customer number: ");
        int tour = readInt("Enter the tour ID: ");
        con.setAutoCommit(false);
        con.setTransactionIsolation(Connection.TRANSACTION_SERIALIZABLE);
        try {
            if (!exists(con, "SELECT 1 FROM CUSTOMER WHERE Customer_number = ?", customer)) {
                System.out.println("No customer with number " + customer + " was found.");
                return;
            }
// Step 5: The Prepared Statement object
            PreparedStatement pstmt = con.prepareStatement(
                    "SELECT T.Tour_name, T.Departure_date, T.Return_date, V.Passenger_capacity, "
                  + "(SELECT COUNT(*) FROM BOOKING B WHERE B.Tour_id = T.Tour_id) AS Booked "
                  + "FROM TOUR T JOIN VEHICLE V ON V.Vehicle_id = T.Vehicle_id "
                  + "WHERE T.Tour_id = ?");
// Steps 6 and 7: Setting and binding the statement parameters
            pstmt.clearParameters();
            pstmt.setInt(1, tour);
// Step 8: Executing the SQL statement
            ResultSet rs = pstmt.executeQuery();
// Step 9: Processing the ResultSet
            if (!rs.next()) {
                System.out.println("No tour with ID " + tour + " was found.");
                pstmt.close();
                return;
            }
            Date departs = rs.getDate("DEPARTURE_DATE");
            Date returns = rs.getDate("RETURN_DATE");
            int seats = rs.getInt("PASSENGER_CAPACITY");
            int booked = rs.getInt("BOOKED");
            System.out.println("Tour " + tour + ": " + rs.getString("TOUR_NAME") + ", " + departs
                    + " to " + returns + ", " + booked + " of " + seats + " seats booked");
            pstmt.close();

            // Business rules that span several tables
            if (!departs.toLocalDate().isAfter(LocalDate.now())) {
                System.out.println("Not booked: bookings close when a tour departs.");
                return;
            }
            if (exists(con, "SELECT 1 FROM BOOKING WHERE Customer_number = ? AND Tour_id = ?",
                    customer, tour)) {
                System.out.println("Not booked: this customer is already booked on this tour.");
                return;
            }
            if (booked >= seats) {
                System.out.println("Not booked: the tour is full (" + seats + " seats).");
                return;
            }
            PreparedStatement overlap = con.prepareStatement(
                    "SELECT T.Tour_id, T.Departure_date, T.Return_date FROM BOOKING B "
                  + "JOIN TOUR T ON T.Tour_id = B.Tour_id WHERE B.Customer_number = ? "
                  + "AND T.Departure_date <= ? AND T.Return_date >= ?");
            overlap.setInt(1, customer);
            overlap.setDate(2, returns);
            overlap.setDate(3, departs);
            ResultSet rsOverlap = overlap.executeQuery();
            if (rsOverlap.next()) {
                System.out.println("Not booked: the customer is already on tour "
                        + rsOverlap.getInt(1) + " (" + rsOverlap.getDate(2) + " to "
                        + rsOverlap.getDate(3) + "), which overlaps these dates.");
                overlap.close();
                return;
            }
            overlap.close();

            String room = readRoomType();
            if (room == null) {
                return;
            }
            BigDecimal price = readPrice();
            if (price == null) {
                return;
            }
// Steps 5 to 8 for the INSERT: executeUpdate returns the number of rows inserted
            PreparedStatement insert = con.prepareStatement(
                    "INSERT INTO BOOKING (Customer_number, Tour_id, Booking_date, Room_type, "
                  + "Price_paid) VALUES (?, ?, CURRENT_DATE, ?, ?)");
            insert.clearParameters();
            insert.setInt(1, customer);
            insert.setInt(2, tour);
            insert.setString(3, room);
            insert.setBigDecimal(4, price);
            int rows = insert.executeUpdate();
            insert.close();
            con.commit();
            System.out.println("Number of bookings inserted: " + rows);
            System.out.println("Open seats on tour " + tour + ": before " + (seats - booked)
                    + ", after " + (seats - booked - rows));
            showBooking(con, customer, tour);
        } finally {
            con.rollback();               // undoes nothing after a commit
            con.setAutoCommit(true);
            con.setTransactionIsolation(Connection.TRANSACTION_READ_COMMITTED);
        }
    }

    // Option 4: records a rating only for a tour that has already returned.
    static void recordRating(Connection con) throws SQLException {
// Step 3: Create appropriate variables
        int customer = readInt("Enter the customer number: ");
        int tour = readInt("Enter the tour ID: ");
// Steps 5 to 8: find the booking and the tour's return date
        PreparedStatement pstmt = con.prepareStatement(
                "SELECT T.Return_date FROM BOOKING B JOIN TOUR T ON T.Tour_id = B.Tour_id "
              + "WHERE B.Customer_number = ? AND B.Tour_id = ?");
        pstmt.clearParameters();
        pstmt.setInt(1, customer);
        pstmt.setInt(2, tour);
        ResultSet rs = pstmt.executeQuery();
// Step 9: Processing the ResultSet
        if (!rs.next()) {
            System.out.println("Customer " + customer + " has no booking on tour " + tour + ".");
            pstmt.close();
            return;
        }
        Date returns = rs.getDate("RETURN_DATE");
        pstmt.close();
        if (!returns.toLocalDate().isBefore(LocalDate.now())) {
            System.out.println("Not recorded: tour " + tour + " returns on " + returns
                    + ", and a rating can be recorded only after the tour returns.");
            return;
        }
        int rating = readInt("Enter the rating (1 = very dissatisfied, 5 = very satisfied): ");
        if (rating < 1 || rating > 5) {
            System.out.println("Not recorded: the rating must be from 1 to 5.");
            return;
        }
        System.out.println("Before the update:");
        showBooking(con, customer, tour);
// Steps 5 to 8 for the UPDATE: executeUpdate returns the number of rows updated
        PreparedStatement update = con.prepareStatement(
                "UPDATE BOOKING SET Satisfaction_rating = ? WHERE Customer_number = ? AND Tour_id = ?");
        update.clearParameters();
        update.setInt(1, rating);
        update.setInt(2, customer);
        update.setInt(3, tour);
        System.out.println("Number of records updated: " + update.executeUpdate());
        update.close();
        System.out.println("After the update:");
        showBooking(con, customer, tour);
    }

    // Displays one booking with the customer's name and the tour's name.
    static void showBooking(Connection con, int customer, int tour) throws SQLException {
        PreparedStatement pstmt = con.prepareStatement(
                "SELECT C.Cust_fname, C.Cust_lname, T.Tour_name, B.Booking_date, B.Room_type, "
              + "B.Price_paid, B.Satisfaction_rating FROM BOOKING B "
              + "JOIN CUSTOMER C ON C.Customer_number = B.Customer_number "
              + "JOIN TOUR T ON T.Tour_id = B.Tour_id WHERE B.Customer_number = ? AND B.Tour_id = ?");
        pstmt.setInt(1, customer);
        pstmt.setInt(2, tour);
        ResultSet rs = pstmt.executeQuery();
        while (rs.next()) {
            int rating = rs.getInt("SATISFACTION_RATING");
            String ratingText = rs.wasNull() ? "none" : String.valueOf(rating);
            System.out.printf("  %s %s, tour %d (%s), booked %s, %s room, $%,.2f, rating %s%n",
                    rs.getString("CUST_FNAME"), rs.getString("CUST_LNAME"), tour,
                    rs.getString("TOUR_NAME"), rs.getDate("BOOKING_DATE"), rs.getString("ROOM_TYPE"),
                    rs.getBigDecimal("PRICE_PAID"), ratingText);
        }
        pstmt.close();
    }

    // Returns true when the query, given its integer parameters, finds at least one row.
    static boolean exists(Connection con, String sql, int... values) throws SQLException {
        PreparedStatement pstmt = con.prepareStatement(sql);
        for (int i = 0; i < values.length; i++) {
            pstmt.setInt(i + 1, values[i]);
        }
        boolean found = pstmt.executeQuery().next();
        pstmt.close();
        return found;
    }

    static int readInt(String prompt) {
        System.out.print(prompt);
        String line = input.nextLine().trim();
        try {
            return Integer.parseInt(line);
        } catch (NumberFormatException e) {
            return -1;
        }
    }

    static String readRoomType() {
        System.out.print("Enter the room type (Single, Double, or Triple): ");
        String room = input.nextLine().trim().toLowerCase();
        if (room.equals("single") || room.equals("double") || room.equals("triple")) {
            return Character.toUpperCase(room.charAt(0)) + room.substring(1);
        }
        System.out.println("Not booked: the room type must be Single, Double, or Triple.");
        return null;
    }

    static BigDecimal readPrice() {
        System.out.print("Enter the price paid: ");
        try {
            BigDecimal price = new BigDecimal(input.nextLine().trim().replace("$", "").replace(",", ""));
            if (price.signum() > 0 && price.compareTo(new BigDecimal("50000")) < 0) {
                return price.setScale(2, RoundingMode.HALF_UP);
            }
        } catch (NumberFormatException e) {
            // handled below
        }
        System.out.println("Not booked: the price must be more than $0.00 and less than $50,000.00.");
        return null;
    }
}
