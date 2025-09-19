CREATE DATABASE real_estate;
USE real_estate;

-- User tables
CREATE TABLE users (
	user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('agent', 'owner', 'buyer', 'admin') NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
    );
    
-- Properties table
CREATE TABLE properties (
	property_id INT AUTO_INCREMENT PRIMARY KEY,
    address VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    price DECIMAL(15,2) NOT NULL,
    area INT NOT NULL,
    owner_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_id) REFERENCES users(user_id) ON DELETE CASCADE
    );
    
-- Listings table
CREATE TABLE listings (
    listing_id INT AUTO_INCREMENT PRIMARY KEY,  -- Primary key for the listing
    property_id INT NOT NULL,  -- Reference to the property (property_id from properties table)
    agent_id INT,  -- Reference to the agent (user_id from users table)
    listing_date DATETIME DEFAULT CURRENT_TIMESTAMP,  -- Date when the property was listed
    listing_status ENUM('active', 'sold', 'pending', 'expired') NOT NULL,  -- Status of the listing
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,  -- Property is deleted if listing is deleted
    FOREIGN KEY (agent_id) REFERENCES users(user_id) ON DELETE SET NULL  -- Agent may be removed without deleting the listing
);

-- Appointments table
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,  -- Primary key for the appointment
    listing_id INT NOT NULL,
    buyer_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,  -- Date and time of the appointment
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,  -- Date when the appointment was created
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,  -- Date of last update
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id) ON DELETE CASCADE,  -- Listing is deleted if appointment is deleted
    FOREIGN KEY (buyer_id) REFERENCES users(user_id) ON DELETE CASCADE  -- Buyer is deleted if appointment is deleted
);

-- Transactions table
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,  -- Primary key for the transaction
    listing_id INT NOT NULL,  -- Reference to the listing (listing_id from listings table)
    buyer_id INT NOT NULL,  -- Reference to the buyer (user_id from users table)
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,  -- Date of the transaction
    transaction_amount DECIMAL(15,2) NOT NULL,  -- Amount of the transaction
    transaction_status ENUM('completed', 'pending', 'failed') NOT NULL,  -- Status of the transaction
    FOREIGN KEY (listing_id) REFERENCES listings(listing_id) ON DELETE CASCADE,  -- Listing is deleted if transaction is deleted
    FOREIGN KEY (buyer_id) REFERENCES users(user_id) ON DELETE CASCADE  -- Buyer is deleted if transaction is deleted
);

-- Property images table
CREATE TABLE property_images (
    image_id INT AUTO_INCREMENT PRIMARY KEY,  -- Primary key for the image
    property_id INT NOT NULL,  -- Reference to the property (property_id from properties table)
    image_url VARCHAR(255) NOT NULL,  -- URL of the image
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,  -- Date when the image was uploaded
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE  -- Property is deleted if image is deleted
);

-- Amenities table
CREATE TABLE amenities (
    amenity_id INT AUTO_INCREMENT PRIMARY KEY,  -- Primary key for the amenity
    name VARCHAR(100) NOT NULL UNIQUE,  -- Name of the amenity (e.g., pool, gym)
    description TEXT  -- Description of the amenity
);

-- Property amenities table (join table for many-to-many relationship)
CREATE TABLE property_amenities (
    property_id INT NOT NULL,  -- Reference to the property (property_id from properties table)
    amenity_id INT NOT NULL,  -- Reference to the amenity (amenity_id from amenities table)
    PRIMARY KEY (property_id, amenity_id),  -- Composite primary key
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,  -- Property is deleted if the relationship is deleted
    FOREIGN KEY (amenity_id) REFERENCES amenities(amenity_id) ON DELETE CASCADE  -- Amenity is deleted if the relationship is deleted
);

-- Sample data for users
INSERT INTO users (first_name, last_name, email, password_hash, role)
VALUES
('John', 'Doe', 'johndoe@example.com', 'hashedpassword123', 'agent'),
('Jane', 'Smith', 'janesmith@example.com', 'hashedpassword456', 'owner'),
('Alice', 'Johnson', 'alicejohnson@example.com', 'hashedpassword789', 'buyer');

-- Sample data for properties
INSERT INTO properties (address, description, price, area, owner_id)
VALUES
('123 Elm St', 'Spacious 3-bedroom house with a backyard', 350000.00, 1500, 2),
('456 Oak Ave', 'Luxury condo with city views', 750000.00, 1200, 2),
('789 Pine Dr', 'Cozy 2-bedroom apartment near the beach', 200000.00, 900, 3);

-- Sample data for listings
INSERT INTO listings (property_id, agent_id, listing_status)
VALUES
(1, 1, 'active'),
(2, 1, 'sold'),
(3, 1, 'pending');

-- Sample data for appointments
INSERT INTO appointments (listing_id, buyer_id, appointment_date)
VALUES
(1, 3, '2025-09-20 10:00:00'),
(2, 3, '2025-09-21 14:00:00'),
(3, 2, '2025-09-22 11:30:00');

-- Sample data for transactions
INSERT INTO transactions (listing_id, buyer_id, transaction_amount, transaction_status)
VALUES
(1, 3, 350000.00, 'completed'),
(3, 2, 200000.00, 'pending'),
(2, 3, 750000.00, 'failed');

-- Sample data for property images
INSERT INTO property_images (property_id, image_url)
VALUES
(1, 'http://example.com/images/house1.jpg'),
(2, 'http://example.com/images/condo1.jpg'),
(3, 'http://example.com/images/apartment1.jpg');

-- Sample data for amenities
INSERT INTO amenities (name, description)
VALUES
('Pool', 'Swimming pool for residents'),
('Gym', 'Fitness center with modern equipment'),
('Parking', 'Private parking space for residents');

-- Sample data for property_amenities
INSERT INTO property_amenities (property_id, amenity_id)
VALUES
(1, 1),
(2, 2),
(3, 3);