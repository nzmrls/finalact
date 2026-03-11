--
-- Database: cardealer
--

-- --------------------------------------------------------
-- TABLE: brand
-- --------------------------------------------------------

CREATE TABLE `brand` (
  `id` int(11) NOT NULL,
  `brand_name` varchar(50) NOT NULL,
  `origin` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `brand` VALUES
(1,'Honda','Japan'),
(2,'Toyota','Japan'),
(3,'Mazda','Japan'),
(4,'Ford','USA');

-- --------------------------------------------------------
-- TABLE: dealer
-- --------------------------------------------------------

CREATE TABLE `dealer` (
  `id` int(11) NOT NULL,
  `forename` varchar(100) NOT NULL,
  `surname` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(150) NOT NULL,
  `joined` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `dealer` VALUES
(1,'Alex','Carter','alex@dealer.com','pass123','2021-01-01'),
(2,'Sofia','Martinez','sofia@dealer.com','pass456','2021-01-02'),
(3,'Daniel','Kim','daniel@dealer.com','pass789','2021-01-03');

-- --------------------------------------------------------
-- TABLE: image
-- --------------------------------------------------------

CREATE TABLE `image` (
  `id` int(11) NOT NULL,
  `file` varchar(255) NOT NULL,
  `alt` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------
-- TABLE: car
-- --------------------------------------------------------

CREATE TABLE `car` (
  `id` int(11) NOT NULL,
  `model` varchar(100) NOT NULL,
  `color` varchar(50) NOT NULL,
  `description` varchar(255) NOT NULL,   -- CAR DESCRIPTION ATTRIBUTE
  `brand_id` int(11) NOT NULL,
  `dealer_id` int(11) NOT NULL,
  `image_id` int(11) DEFAULT NULL,
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `car` VALUES

-- HONDA (6)
(1,'Civic','Red','Sporty compact sedan known for reliability and fuel efficiency',1,1,NULL,'2021-01-01'),
(2,'Accord','Black','Comfortable midsize sedan with advanced safety features',1,1,NULL,'2021-01-01'),
(3,'CR-V','White','Reliable family SUV with spacious interior',1,2,NULL,'2021-01-01'),
(4,'Jazz','Blue','Small practical hatchback ideal for city driving',1,2,NULL,'2021-01-01'),
(5,'HR-V','Gray','Compact crossover SUV with modern styling',1,3,NULL,'2021-01-01'),
(6,'Pilot','Silver','Large SUV designed for family comfort and long trips',1,3,NULL,'2021-01-01'),

-- TOYOTA (6)
(7,'Corolla','White','Popular compact sedan known for durability',2,1,NULL,'2021-01-01'),
(8,'Camry','Black','Premium midsize sedan offering smooth performance',2,2,NULL,'2021-01-01'),
(9,'RAV4','Blue','Versatile compact SUV suitable for urban and outdoor driving',2,3,NULL,'2021-01-01'),
(10,'Hilux','Silver','Durable pickup truck built for heavy work',2,1,NULL,'2021-01-01'),
(11,'Fortuner','Gray','Powerful SUV with strong off-road capability',2,2,NULL,'2021-01-01'),
(12,'Yaris','Red','Fuel efficient hatchback designed for daily commuting',2,3,NULL,'2021-01-01'),

-- MAZDA (6)
(13,'Mazda2','Blue','Stylish subcompact car with agile handling',3,1,NULL,'2021-01-01'),
(14,'Mazda3','Red','Sporty compact sedan with modern interior',3,2,NULL,'2021-01-01'),
(15,'Mazda6','Black','Luxury midsize sedan with premium design',3,3,NULL,'2021-01-01'),
(16,'CX-3','White','Small crossover SUV perfect for city driving',3,1,NULL,'2021-01-01'),
(17,'CX-5','Gray','Comfortable family SUV with elegant styling',3,2,NULL,'2021-01-01'),
(18,'CX-9','Silver','Large premium SUV with advanced features',3,3,NULL,'2021-01-01'),

-- FORD (6)
(19,'Mustang','Yellow','Iconic American sports car with powerful engine',4,1,NULL,'2021-01-01'),
(20,'Ranger','Blue','Reliable pickup truck designed for tough jobs',4,2,NULL,'2021-01-01'),
(21,'Explorer','Black','Large family SUV with modern technology',4,3,NULL,'2021-01-01'),
(22,'Escape','White','Compact SUV offering efficiency and comfort',4,1,NULL,'2021-01-01'),
(23,'Everest','Gray','Off-road capable SUV built for adventure',4,2,NULL,'2021-01-01'),
(24,'Focus','Red','Compact family car with responsive handling',4,3,NULL,'2021-01-01');

-- --------------------------------------------------------
-- INDEXES
-- --------------------------------------------------------

ALTER TABLE `car`
ADD PRIMARY KEY (`id`),
ADD KEY `brand_id` (`brand_id`),
ADD KEY `dealer_id` (`dealer_id`);

ALTER TABLE `brand`
ADD PRIMARY KEY (`id`);

ALTER TABLE `dealer`
ADD PRIMARY KEY (`id`);

ALTER TABLE `image`
ADD PRIMARY KEY (`id`);

-- --------------------------------------------------------
-- AUTO INCREMENT
-- --------------------------------------------------------

ALTER TABLE `car`
MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

ALTER TABLE `brand`
MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

ALTER TABLE `dealer`
MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------
-- FOREIGN KEYS
-- --------------------------------------------------------

ALTER TABLE `car`
ADD CONSTRAINT `car_brand_fk`
FOREIGN KEY (`brand_id`) REFERENCES `brand`(`id`);

ALTER TABLE `car`
ADD CONSTRAINT `car_dealer_fk`
FOREIGN KEY (`dealer_id`) REFERENCES `dealer`(`id`);