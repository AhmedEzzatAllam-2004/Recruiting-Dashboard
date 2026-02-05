SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[candidates]') AND type in (N'U'))
BEGIN
    CREATE TABLE dbo.candidates (
        id INT IDENTITY(1,1) PRIMARY KEY,
        name NVARCHAR(200) NOT NULL,
        specialization NVARCHAR(150),
        years_of_experience INT,
        city NVARCHAR(100),
        country NVARCHAR(100),
        country_code NVARCHAR(8),
        expected_salary DECIMAL(18,2),
        gender NVARCHAR(20),
        num_certificates INT,
        created_at DATETIME DEFAULT(GETDATE()),
        country_id NVARCHAR(8),
        country_name NVARCHAR(100),
        continent NVARCHAR(50)
    );
END

IF NOT EXISTS (SELECT 1 FROM dbo.candidates WHERE name = 'Ahmed Hassan' AND country = 'Egypt')
BEGIN
    INSERT INTO dbo.candidates (name, specialization, years_of_experience, city, country, country_code, expected_salary, gender, num_certificates, created_at, country_id, country_name, continent)
    VALUES
    ('Ahmed Hassan','Software Engineer',5,'Cairo','Egypt','EG',15000.00,'Male',3,GETDATE(),'EG','Egypt','Africa'),
    ('Fatima Ali','Software Engineer',3,'Cairo','Egypt','EG',10000.00,'Female',2,GETDATE(),'EG','Egypt','Africa'),
    ('Mohamed Samir','Data Scientist',7,'Cairo','Egypt','EG',22000.00,'Male',4,GETDATE(),'EG','Egypt','Africa'),
    ('Nour Ibrahim','Marketing Specialist',2,'Cairo','Egypt','EG',8000.00,'Female',1,GETDATE(),'EG','Egypt','Africa'),
    ('Omar Khaled','DevOps Engineer',6,'Riyadh','Saudi Arabia','SA',18000.00,'Male',2,GETDATE(),'SA','Saudi Arabia','Asia');
END

;WITH NewRows (name, specialization, years_of_experience, city, expected_salary, gender, num_certificates, country_id, country_name, continent) AS (

    SELECT 'John Smith','Software Engineer',8,'New York',95000.00,'Male',5,'US','United States','North America' UNION ALL
    SELECT 'Sarah Johnson','Data Scientist',6,'San Francisco',110000.00,'Female',6,'US','United States','North America' UNION ALL
    SELECT 'Michael Brown','Product Manager',7,'Seattle',105000.00,'Male',4,'US','United States','North America' UNION ALL
    SELECT 'Emily Davis','UI/UX Designer',4,'Los Angeles',75000.00,'Female',3,'US','United States','North America' UNION ALL
    SELECT 'David Wilson','DevOps Engineer',9,'Austin',98000.00,'Male',5,'US','United States','North America' UNION ALL
    SELECT 'Jessica Martinez','Software Engineer',5,'Boston',88000.00,'Female',4,'US','United States','North America' UNION ALL
    SELECT 'Robert Taylor','Business Analyst',6,'Chicago',82000.00,'Male',4,'US','United States','North America' UNION ALL
    SELECT 'Jennifer Anderson','Marketing Specialist',4,'Miami',65000.00,'Female',3,'US','United States','North America' UNION ALL
    SELECT 'William Thomas','Project Manager',10,'Denver',112000.00,'Male',6,'US','United States','North America' UNION ALL
    SELECT 'Lisa White','QA Engineer',3,'San Diego',68000.00,'Female',2,'US','United States','North America' UNION ALL

    SELECT 'James Miller','Software Engineer',7,'London',65000.00,'Male',4,'GB','United Kingdom','Europe' UNION ALL
    SELECT 'Emma Wilson','Data Scientist',5,'Manchester',58000.00,'Female',5,'GB','United Kingdom','Europe' UNION ALL
    SELECT 'Oliver Harris','Product Manager',8,'Birmingham',70000.00,'Male',5,'GB','United Kingdom','Europe' UNION ALL
    SELECT 'Sophie Clark','HR Manager',6,'Edinburgh',52000.00,'Female',3,'GB','United Kingdom','Europe' UNION ALL
    SELECT 'Harry Lewis','DevOps Engineer',6,'Bristol',61000.00,'Male',4,'GB','United Kingdom','Europe' UNION ALL
    SELECT 'Olivia Walker','UI/UX Designer',4,'Leeds',48000.00,'Female',3,'GB','United Kingdom','Europe' UNION ALL
    SELECT 'George Hall','Business Analyst',5,'Glasgow',54000.00,'Male',3,'GB','United Kingdom','Europe' UNION ALL
    SELECT 'Amelia Young','Marketing Specialist',3,'Liverpool',42000.00,'Female',2,'GB','United Kingdom','Europe' UNION ALL

    SELECT 'Hans Mueller','Software Engineer',6,'Berlin',62000.00,'Male',4,'DE','Germany','Europe' UNION ALL
    SELECT 'Anna Schmidt','Data Scientist',7,'Munich',68000.00,'Female',5,'DE','Germany','Europe' UNION ALL
    SELECT 'Klaus Weber','Product Manager',9,'Hamburg',75000.00,'Male',5,'DE','Germany','Europe' UNION ALL
    SELECT 'Maria Fischer','HR Manager',5,'Frankfurt',55000.00,'Female',3,'DE','Germany','Europe' UNION ALL
    SELECT 'Stefan Wagner','DevOps Engineer',7,'Cologne',64000.00,'Male',4,'DE','Germany','Europe' UNION ALL
    SELECT 'Petra Becker','UI/UX Designer',4,'Stuttgart',50000.00,'Female',3,'DE','Germany','Europe' UNION ALL
    SELECT 'Thomas Hoffmann','Business Analyst',6,'Dusseldorf',58000.00,'Male',4,'DE','Germany','Europe' UNION ALL
    SELECT 'Julia Schulz','QA Engineer',3,'Dresden',45000.00,'Female',2,'DE','Germany','Europe' UNION ALL

    SELECT 'Abdul Rahman','Software Engineer',5,'Dubai',28000.00,'Male',4,'AE','UAE','Asia' UNION ALL
    SELECT 'Fatima Al Hashimi','Data Scientist',6,'Abu Dhabi',32000.00,'Female',5,'AE','UAE','Asia' UNION ALL
    SELECT 'Mohammed Al Maktoum','Product Manager',8,'Dubai',38000.00,'Male',5,'AE','UAE','Asia' UNION ALL
    SELECT 'Aisha Abdullah','HR Manager',5,'Sharjah',24000.00,'Female',3,'AE','UAE','Asia' UNION ALL
    SELECT 'Khalid Hassan','DevOps Engineer',7,'Dubai',35000.00,'Male',4,'AE','UAE','Asia' UNION ALL
    SELECT 'Noura Salem','Marketing Specialist',4,'Abu Dhabi',22000.00,'Female',3,'AE','UAE','Asia' UNION ALL

    SELECT 'Abdullah Al Saud','Software Engineer',6,'Riyadh',26000.00,'Male',4,'SA','Saudi Arabia','Asia' UNION ALL
    SELECT 'Layla Al Qahtani','Data Scientist',5,'Jeddah',29000.00,'Female',5,'SA','Saudi Arabia','Asia' UNION ALL
    SELECT 'Omar Al Fahad','Product Manager',7,'Riyadh',34000.00,'Male',5,'SA','Saudi Arabia','Asia' UNION ALL
    SELECT 'Maha Al Otaibi','HR Manager',4,'Dammam',22000.00,'Female',3,'SA','Saudi Arabia','Asia' UNION ALL
    SELECT 'Faisal Al Rashid','DevOps Engineer',6,'Jeddah',30000.00,'Male',4,'SA','Saudi Arabia','Asia' UNION ALL
    SELECT 'Reem Al Najjar','UI/UX Designer',3,'Riyadh',20000.00,'Female',2,'SA','Saudi Arabia','Asia' UNION ALL

    SELECT 'Raj Kumar','Software Engineer',5,'Bangalore',18000.00,'Male',4,'IN','India','Asia' UNION ALL
    SELECT 'Priya Sharma','Data Scientist',4,'Mumbai',20000.00,'Female',4,'IN','India','Asia' UNION ALL
    SELECT 'Amit Patel','Product Manager',6,'Delhi',24000.00,'Male',4,'IN','India','Asia' UNION ALL
    SELECT 'Sneha Gupta','UI/UX Designer',3,'Hyderabad',15000.00,'Female',3,'IN','India','Asia' UNION ALL
    SELECT 'Vikram Singh','DevOps Engineer',5,'Pune',19000.00,'Male',4,'IN','India','Asia' UNION ALL
    SELECT 'Anjali Reddy','QA Engineer',2,'Chennai',14000.00,'Female',2,'IN','India','Asia' UNION ALL

    SELECT 'Ryan Thompson','Software Engineer',6,'Toronto',75000.00,'Male',4,'CA','Canada','North America' UNION ALL
    SELECT 'Michelle Lee','Data Scientist',5,'Vancouver',78000.00,'Female',5,'CA','Canada','North America' UNION ALL
    SELECT 'Brandon Chen','Product Manager',7,'Montreal',82000.00,'Male',4,'CA','Canada','North America' UNION ALL
    SELECT 'Ashley Brown','HR Manager',4,'Calgary',58000.00,'Female',3,'CA','Canada','North America' UNION ALL
    SELECT 'Kevin Wang','DevOps Engineer',6,'Ottawa',72000.00,'Male',4,'CA','Canada','North America' UNION ALL
    SELECT 'Rachel Kim','Marketing Specialist',3,'Edmonton',52000.00,'Female',2,'CA','Canada','North America' UNION ALL

    SELECT 'Liam Murphy','Software Engineer',7,'Dublin',58000.00,'Male',4,'IE','Ireland','Europe' UNION ALL
    SELECT 'Sophie O''Brien','Data Scientist',5,'Cork',52000.00,'Female',5,'IE','Ireland','Europe' UNION ALL
    SELECT 'Conor Doyle','Product Manager',6,'Galway',55000.00,'Male',4,'IE','Ireland','Europe' UNION ALL
    SELECT 'Siobhan McCarthy','HR Manager',4,'Limerick',48000.00,'Female',3,'IE','Ireland','Europe' UNION ALL

    SELECT 'Marco Rossi','Software Engineer',6,'Rome',45000.00,'Male',4,'IT','Italy','Europe' UNION ALL
    SELECT 'Giulia Bianchi','Data Scientist',5,'Milan',52000.00,'Female',5,'IT','Italy','Europe' UNION ALL
    SELECT 'Antonio Ferrari','Product Manager',7,'Florence',48000.00,'Male',4,'IT','Italy','Europe' UNION ALL
    SELECT 'Valentina Russo','UI/UX Designer',4,'Venice',40000.00,'Female',3,'IT','Italy','Europe' UNION ALL

    SELECT 'Jean Dupont','Software Engineer',6,'Paris',55000.00,'Male',4,'FR','France','Europe' UNION ALL
    SELECT 'Marie Laurent','Data Scientist',5,'Lyon',58000.00,'Female',5,'FR','France','Europe' UNION ALL
    SELECT 'Pierre Martin','Product Manager',7,'Marseille',52000.00,'Male',4,'FR','France','Europe' UNION ALL
    SELECT 'Sophie Dubois','Marketing Specialist',4,'Toulouse',48000.00,'Female',3,'FR','France','Europe' UNION ALL

    SELECT 'Miguel Garcia','Software Engineer',5,'Madrid',48000.00,'Male',4,'ES','Spain','Europe' UNION ALL
    SELECT 'Isabella Rodriguez','Data Scientist',6,'Barcelona',55000.00,'Female',5,'ES','Spain','Europe' UNION ALL
    SELECT 'Carlos Lopez','Product Manager',7,'Valencia',50000.00,'Male',4,'ES','Spain','Europe' UNION ALL
    SELECT 'Ana Hernandez','QA Engineer',3,'Seville',42000.00,'Female',2,'ES','Spain','Europe' UNION ALL

    SELECT 'Yuki Tanaka','Software Engineer',6,'Tokyo',72000.00,'Male',4,'JP','Japan','Asia' UNION ALL
    SELECT 'Sakura Yamamoto','Data Scientist',5,'Osaka',68000.00,'Female',5,'JP','Japan','Asia' UNION ALL
    SELECT 'Kenji Suzuki','Product Manager',7,'Kyoto',70000.00,'Male',4,'JP','Japan','Asia' UNION ALL
    SELECT 'Yumi Ito','UI/UX Designer',4,'Fukuoka',58000.00,'Female',3,'JP','Japan','Asia' UNION ALL

    SELECT 'Li Wei','Software Engineer',5,'Beijing',42000.00,'Male',4,'CN','China','Asia' UNION ALL
    SELECT 'Wang Fang','Data Scientist',6,'Shanghai',48000.00,'Female',5,'CN','China','Asia' UNION ALL
    SELECT 'Zhang Ming','Product Manager',7,'Shenzhen',45000.00,'Male',4,'CN','China','Asia' UNION ALL
    SELECT 'Liu Hong','Marketing Specialist',4,'Guangzhou',38000.00,'Female',3,'CN','China','Asia' UNION ALL

    SELECT 'Park Min-jun','Software Engineer',5,'Seoul',65000.00,'Male',4,'KR','South Korea','Asia' UNION ALL
    SELECT 'Kim Ji-woo','Data Scientist',6,'Busan',62000.00,'Female',5,'KR','South Korea','Asia' UNION ALL
    SELECT 'Lee Tae-oh','Product Manager',7,'Incheon',68000.00,'Male',4,'KR','South Korea','Asia' UNION ALL
    SELECT 'Choi Ye-jin','HR Manager',4,'Daegu',55000.00,'Female',3,'KR','South Korea','Asia' UNION ALL

    SELECT 'Ahmed Khan','Software Engineer',5,'Karachi',16000.00,'Male',4,'PK','Pakistan','Asia' UNION ALL
    SELECT 'Fatima Ali','Data Scientist',4,'Lahore',18000.00,'Female',4,'PK','Pakistan','Asia' UNION ALL
    SELECT 'Hassan Raza','Product Manager',6,'Islamabad',20000.00,'Male',4,'PK','Pakistan','Asia' UNION ALL
    SELECT 'Aisha Khan','QA Engineer',2,'Multan',14000.00,'Female',2,'PK','Pakistan','Asia' UNION ALL

    SELECT 'Jose Santos','Software Engineer',6,'Sao Paulo',35000.00,'Male',4,'BR','Brazil','South America' UNION ALL
    SELECT 'Maria Silva','Data Scientist',5,'Rio de Janeiro',38000.00,'Female',5,'BR','Brazil','South America' UNION ALL
    SELECT 'Carlos Oliveira','Product Manager',7,'Brasilia',40000.00,'Male',4,'BR','Brazil','South America' UNION ALL
    SELECT 'Ana Costa','UI/UX Designer',4,'Salvador',30000.00,'Female',3,'BR','Brazil','South America' UNION ALL

    SELECT 'Luis Morales','Software Engineer',5,'Mexico City',30000.00,'Male',4,'MX','Mexico','North America' UNION ALL
    SELECT 'Carmen Rodriguez','Data Scientist',6,'Guadalajara',32000.00,'Female',5,'MX','Mexico','North America' UNION ALL
    SELECT 'Roberto Hernandez','Product Manager',7,'Monterrey',35000.00,'Male',4,'MX','Mexico','North America' UNION ALL
    SELECT 'Sofia Lopez','Marketing Specialist',4,'Cancun',28000.00,'Female',3,'MX','Mexico','North America' UNION ALL

    SELECT 'Rajesh Kumar','Software Engineer',4,'Bangalore',16000.00,'Male',4,'IN','India','Asia' UNION ALL
    SELECT 'Divya Singh','Data Scientist',5,'Delhi',18000.00,'Female',4,'IN','India','Asia' UNION ALL
    SELECT 'Arjun Patel','Product Manager',6,'Mumbai',22000.00,'Male',4,'IN','India','Asia' UNION ALL
    SELECT 'Neha Sharma','UI/UX Designer',3,'Jaipur',14000.00,'Female',3,'IN','India','Asia' UNION ALL
    SELECT 'Sanjay Verma','DevOps Engineer',5,'Kolkata',17000.00,'Male',4,'IN','India','Asia' UNION ALL
    SELECT 'Pooja Dutta','QA Engineer',2,'Pune',13000.00,'Female',2,'IN','India','Asia' UNION ALL

    SELECT 'Dimitris Papadopoulos','Software Engineer',6,'Athens',48000.00,'Male',4,'GR','Greece','Europe' UNION ALL
    SELECT 'Maria Tsiouti','Data Scientist',5,'Thessaloniki',45000.00,'Female',5,'GR','Greece','Europe' UNION ALL
    SELECT 'Nikos Koutsopoulos','Product Manager',7,'Patras',42000.00,'Male',4,'GR','Greece','Europe' UNION ALL

    SELECT 'Ahmed Elsayed','Software Engineer',5,'Alexandria',14000.00,'Male',4,'EG','Egypt','Africa' UNION ALL
    SELECT 'Amira Mansour','Data Scientist',6,'Giza',16000.00,'Female',5,'EG','Egypt','Africa' UNION ALL
    SELECT 'Karim Hassan','Product Manager',7,'Luxor',18000.00,'Male',4,'EG','Egypt','Africa' UNION ALL
    SELECT 'Dina Khalil','HR Manager',4,'Aswan',12000.00,'Female',3,'EG','Egypt','Africa' UNION ALL

    SELECT 'Kwame Asante','Software Engineer',5,'Accra',12000.00,'Male',4,'GH','Ghana','Africa' UNION ALL
    SELECT 'Ama Owusu','Data Scientist',4,'Kumasi',11000.00,'Female',4,'GH','Ghana','Africa' UNION ALL
    SELECT 'Kofi Mensah','Product Manager',6,'Takoradi',13000.00,'Male',4,'GH','Ghana','Africa' UNION ALL

    SELECT 'Thabo Mkhize','Software Engineer',6,'Johannesburg',32000.00,'Male',4,'ZA','South Africa','Africa' UNION ALL
    SELECT 'Nomsa Dlamini','Data Scientist',5,'Cape Town',30000.00,'Female',5,'ZA','South Africa','Africa' UNION ALL
    SELECT 'Sipho Ndlela','Product Manager',7,'Pretoria',35000.00,'Male',4,'ZA','South Africa','Africa' UNION ALL
    SELECT 'Lerato Molefe','HR Manager',4,'Durban',28000.00,'Female',3,'ZA','South Africa','Africa' UNION ALL

    SELECT 'Amina Hassan','Software Engineer',5,'Nairobi',14000.00,'Female',4,'KE','Kenya','Africa' UNION ALL
    SELECT 'Daniel Kipchoge','Data Scientist',4,'Mombasa',12000.00,'Male',4,'KE','Kenya','Africa' UNION ALL
    SELECT 'Grace Mutua','Product Manager',6,'Kisumu',15000.00,'Female',4,'KE','Kenya','Africa' UNION ALL

    SELECT 'Youssef Al-Mansouri','Software Engineer',5,'Beirut',24000.00,'Male',4,'LB','Lebanon','Asia' UNION ALL
    SELECT 'Hana Khalil','Data Scientist',4,'Tripoli',22000.00,'Female',4,'LB','Lebanon','Asia' UNION ALL
    SELECT 'Karim Haddad','Product Manager',6,'Sidon',25000.00,'Male',4,'LB','Lebanon','Asia' UNION ALL

    SELECT 'Sofia Petrov','Software Engineer',6,'Moscow',45000.00,'Female',4,'RU','Russia','Europe' UNION ALL
    SELECT 'Ivan Sokolov','Data Scientist',5,'St. Petersburg',48000.00,'Male',5,'RU','Russia','Europe' UNION ALL
    SELECT 'Ekaterina Volkova','Product Manager',7,'Novosibirsk',42000.00,'Female',4,'RU','Russia','Europe' UNION ALL

    SELECT 'Linda Andersen','Software Engineer',6,'Stockholm',72000.00,'Female',4,'SE','Sweden','Europe' UNION ALL
    SELECT 'Erik Svensson','Data Scientist',5,'Gothenburg',68000.00,'Male',5,'SE','Sweden','Europe' UNION ALL
    SELECT 'Anna Bergstrom','Product Manager',7,'Malmo',70000.00,'Female',4,'SE','Sweden','Europe' UNION ALL

    SELECT 'Olaf Nielsen','Software Engineer',6,'Copenhagen',70000.00,'Male',4,'DK','Denmark','Europe' UNION ALL
    SELECT 'Marie Johansson','Data Scientist',5,'Aarhus',65000.00,'Female',5,'DK','Denmark','Europe' UNION ALL
    SELECT 'Henrik Larsson','Product Manager',7,'Odense',68000.00,'Male',4,'DK','Denmark','Europe'
)
INSERT INTO dbo.candidates (name, specialization, years_of_experience, city, expected_salary, gender, num_certificates, country_id, country_name, continent)
SELECT n.name, n.specialization, n.years_of_experience, n.city, n.expected_salary, n.gender, n.num_certificates, n.country_id, n.country_name, n.continent
FROM NewRows n
LEFT JOIN dbo.candidates c ON c.name = n.name AND c.country_name = n.country_name
WHERE c.id IS NULL;

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.candidates') AND name = 'idx_country')
    CREATE INDEX idx_country ON candidates(country_id);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.candidates') AND name = 'idx_continent')
    CREATE INDEX idx_continent ON candidates(continent);

COMMIT TRANSACTION;

SELECT country_name, COUNT(*) as total_candidates 
FROM candidates 
GROUP BY country_name 
ORDER BY total_candidates DESC;

SELECT continent, COUNT(*) as total_candidates 
FROM candidates 
GROUP BY continent 
ORDER BY total_candidates DESC;