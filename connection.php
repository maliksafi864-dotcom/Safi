<?php

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "malik_db";


$conn = mysqli_connect($servername, $username, $password, $dbname);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}


function initializeDatabase($conn) {
    
    $db_check = mysqli_select_db($conn, $GLOBALS['dbname']);
    if (!$db_check) {
        
        mysqli_query($conn, "CREATE DATABASE IF NOT EXISTS " . $GLOBALS['dbname']);
        mysqli_select_db($conn, $GLOBALS['dbname']);
    }
    
    
    $table_check = mysqli_query($conn, "SHOW TABLES LIKE 'userbl'");
    if (!$table_check || mysqli_num_rows($table_check) == 0) {
        
        $create_table = "CREATE TABLE userbl (
            Id INT PRIMARY KEY AUTO_INCREMENT,
            Name VARCHAR(50),
            Email VARCHAR(50),
            Password VARCHAR(50),
            Contact VARCHAR(50),
            Gender VARCHAR(10)
        )";
        
        if (mysqli_query($conn, $create_table)) {
           
            $insert_data = "INSERT INTO userbl (Name, Email, Password, Contact, Gender) VALUES
            ('Tony Stark', 'tony.stark@starkindustries.com', 'iamironman', '+1-555-0101', 'Male'),
            ('Natasha Romanoff', 'black.widow@shield.gov', 'redroom2023', '+1-555-0102', 'Female'),
            ('Steve Rogers', 'captain.america@avengers.org', 'shield1945', '+1-555-0103', 'Male'),
            ('Wanda Maximoff', 'scarlet.witch@avengers.org', 'chaosmagic', '+1-555-0104', 'Female'),
            ('Peter Parker', 'spidey@dailybugle.com', 'withgreatpower', '+1-555-0105', 'Male')";
            
            mysqli_query($conn, $insert_data);
            return true;
        }
    }
    return false;
}


initializeDatabase($conn);
?>