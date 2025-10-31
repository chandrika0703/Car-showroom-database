create database CarShowRoom
use CarShowRoom
drop database CarShowRoom
------------------------------------------------------------------------------------------------------

create table Branch
(
    branch_id                int              primary key,
	branch_name              varchar(100)     not null,
	branch_address           varchar(100)     not null,
	branch_contact           varchar(15)      not null
)
insert into  Branch values(601,'Dhruv automobiles',              'bangalore',     '9876543210')
insert into  Branch values(602,'Ocean automobile services',      'indore',        '6678543210')
insert into  Branch values(603,'Air automobiles',                'visakhapatnam', '9898765107')
insert into  Branch values(604,'Blue store automobile services', 'Delhi',         '8906543210')
insert into  Branch values(605,'Atharva services',               'mumbai',        '8567892305')

------------------------------------------------------------------------------------------------------

create table Manufacturer
(
    mfr_id                int             primary key,
	mfr_name              varchar(100)    not null,
	mfr_address           varchar(100)    not null,
	mfr_contact           varchar(15)     not null,
	mfr_car_count         int             not null,
	mfr_country           varchar(100)    not null
)
insert into Manufacturer values(1,'FIAT Chrysler Automobiles',  'Auburn Hills',      '8787676777',70,'Michigan')
insert into Manufacturer values(2,'Bugatti Automobiles S.A.S.', 'Molsheim, Alsace',  '8987654321',120,'France')
insert into Manufacturer values(3,'Volkswagen AG',              'Stuttgart',         '7765433212',99,'Germany')
insert into Manufacturer values(4,'BMW AG',                     'Goodwood',          '7687654320',70,'England')
insert into Manufacturer values(5,'Tata Motors',                'Mumbai',            '6789054321',102,'India')

------------------------------------------------------------------------------------------------------

create table Cars
(
   car_id        int              primary key,
   car_name      varchar(100)     not null,
   car_color     varchar(100)     not null,
   car_rate      money            not null,
   car_seater    int              not null,
   car_milage    float            not null,
   mfr_id        int              foreign key references Manufacturer(mfr_id)
)
insert into Cars values(1,'ferrari',             'red',          575000000,  2, 8.77,  1)
insert into Cars values(2,'Rolls-Royce Phantom', 'white',        1048000000, 5, 9.8,   1)
insert into Cars values(3,'bugatti',             'black',        4800000000, 4, 6.8,   2)
insert into Cars values(4,'porsche',             'gray',         174000000,  2, 8.77,  3)
insert into Cars values(5,'jaguar',              'portofinoblue',120000000,  4, 8.77,  5)
insert into Cars values(6,'audi',                'white',        4385000,    4,  17.00,5)
insert into Cars values(7,'skoda',               'grey',         3800000,    2, 19.2,  3)
insert into Cars values(8,'pagani',              'mettalic blue',6170000000, 2, 4.87,  4)
insert into Cars values(9,'koenigsegg',          'metal black',  2900000000, 2, 8.0,   1)
insert into Cars values(10,'ford mustang',       'yellow',       7162000,    2, 13.00, 3)
insert into Cars values(11,'aston martin',       'darkgreen',    4382000000, 2, 8.5,   4)
insert into Cars values(12,'bentley',            'metal silver', 600000000,  2, 12.9,  2)
insert into Cars values(13,'supra',              'red',          8500000,    2, 13.18, 1)
insert into Cars values(14,'lamborghini',        'viola',        422000000,  2, 7.69,  3)
insert into Cars values(15,'mcLaren',            'white',        465000000,  2, 7.00,  4)

------------------------------------------------------------------------------------------------

create table Employees
(
   emp_id               int              primary key,
   emp_name             varchar(100)     not null,
   emp_salary           money            not null,
   emp_mobile           varchar(10)      not null,
   emp_age              int              not null        check(emp_age>=18 and emp_age<=60),
   emp_gender           char             not null        check(emp_gender ='M' or emp_gender='F'),
   emp_designation      varchar(100)     not null,
   branch_id            int              foreign key references Branch(branch_id)
)
insert into Employees values(1,'chandrika',  49000,'9878767654',20,'f',' sales manager', 601)
insert into Employees values(2,'geethika',   65000,'8978765670',27,'f','showroom manager',601)
insert into Employees values(3,'charles',    34000,'7898709892',30,'m','sales person',601)
insert into Employees values(4,'john',       34000,'6757746646',26,'m','sales person',601)
insert into Employees values(5,'shakeeb',    40000,'9009900990',29,'m','customer service representative',601)
insert into Employees values(6,'srinivas',   50000,'7777666654',30,'m','marketing specialist',601)

insert into Employees values(7,'sindhusha',  49000,'9154579888',21,'f',' sales  manager',602)
insert into Employees values(8,'joshika',    65000,'9123456783',27,'f','showroom manager',602)
insert into Employees values(9,'leena',      34000,'9834567891',26,'f','sales person',602)
insert into Employees values(10,'david',     34000,'6757574645',32,'m','sales person',602)
insert into Employees values(11,'aditya',    40000,'8712345678',28,'m','customer service representative',602)
insert into Employees values(12,'vikram',    50000,'6301234561',25,'m','marketing specialist',602)

insert into Employees values(13,'rakesh',    49000,'8564364291',32,'m',' sales manager',603)
insert into Employees values(14,'mahesh',    65000,'6980674532',29,'m','showroom manager',603)
insert into Employees values(15,'priya',     34000,'7896423109',30,'f','sales person',603)
insert into Employees values(16,'revi',      34000,'6978575746',25,'m','sales person',603)
insert into Employees values(17,'sandeep',   40000,'9875432011',25,'m','customer service representative',603)
insert into Employees values(18,'mohan',     50000,'6876428729',29,'m','marketing specialist',603)
insert into Employees values(19,'ram',       49000,'7658904532',34,'m',' sales manager',604)
insert into Employees values(20,'latha',     65000,'9879876838',36,'f','showroom manager',604)
insert into Employees values(21,'karthik',   34000,'9087454725',25,'m','sales person',604)
insert into Employees values(22,'arjun',     34000,'6098765947',26,'m','sales person',604)
insert into Employees values(23,'rudhra',    40000,'8997984737',28,'m','customer service representative',604)
insert into Employees values(24,'softy',     50000,'6474873732',29,'f','marketing specialist',604)
insert into Employees values(25,'krishna',   49000,'8764748484',35,'m',' sales manager',605)
insert into Employees values(26,'hebba',     65000,'8763738383',32,'f','showroom manager',605)
insert into Employees values(27,'sandy',     34000,'9988776655',29,'m','sales person',605)
insert into Employees values(29,'seetha',    34000,'6098765947',26,'f','sales person',605)
insert into Employees values(28,'deekshitha',40000,'8987654321',31,'f','customer service representative',605)
insert into Employees values(30,'lalith',    50000,'6789012345',40,'m','marketing specialist',605)

------------------------------------------------------------------------------------------------------------------

create table Customer
(
    cu_id              int              primary key,
    cu_Name            varchar(100)     not null,
	cu_mobile          varchar(10)      not null,
	cu_address         varchar(100)     not null
)
insert into Customer values(1,'dhruv',         '9493892552','visakhapatnam')
insert into Customer values(2,'vikram',        '9876543210','vadodara')
insert into Customer values(3,'aditya',        '9234567891','vijayawada')
insert into Customer values(4,'yashwanth',     '6301600987','bangalore')
insert into Customer values(5,'sara',          '9666668339','mumbai')
insert into Customer values(6,'geethika',      '9812763401','visakhapatnam')
insert into Customer values(7,'chandrika',     '8769876543','assam')
insert into Customer values(8,'shakeeb',       '7657889076','assam')
insert into Customer values(9,'joshika',       '6547689754','kolkata')
insert into Customer values(10,'leena',        '6709876598','delhi')
insert into Customer values(11,'likitha',      '9023156478','hyderabad')
insert into Customer values(12,'ramakrishna',  '7989327869','chennai')
insert into Customer values(13,'priya',        '9234630112','delhi')
insert into Customer values(14,'max',          '7989988777','bangalore')
insert into Customer values(15,'ramakrishna',  '9666666666','mumbai')
insert into Customer values(16,'krish',        '8889990001','visakhapatnam')
insert into Customer values(17,'radha',        '7776665554','vadodara')
insert into Customer values(18,'kiyansh',      '6666777789','vijayawada')
insert into Customer values(19,'chanukya',     '9023409876','raipur')
insert into Customer values(20,'sarada',       '9282726252','mumbai')

-----------------------------------------------------------------------------------------------------

create table Sales
(
    sales_id             int             primary key,
    car_id               int             foreign key references Cars(Car_id),
	cu_id                int             foreign key references Customer(cu_id)
)

insert into Sales values(501,1,2)
insert into Sales values(502,2,3)
insert into Sales values(503,3,4)
insert into Sales values(504,4,5)
insert into Sales values(505,5,1)
insert into Sales values(506,6,10)
insert into Sales values(507,7,9)
insert into Sales values(508,8,8)
insert into Sales values(509,9,7)
insert into Sales values(510,10,1)
insert into Sales values(511,11,11)
insert into Sales values(512,12,12)
insert into Sales values(513,13,13)
insert into Sales values(514,14,14)
insert into Sales values(515,15,15)
insert into Sales values(516,2,20)
insert into Sales values(517,3,19)
insert into Sales values(518,4,18)
insert into Sales values(519,5,17)
insert into Sales values(520,1,16)

------------------------------------------------------------------------------------------------------

create table Payment
(
    pay_id              int             primary key,
	cu_id               int             foreign key references Customer(cu_id),
	car_id              int             foreign key references Cars(car_id),
	pay_type            varchar(100)    not null,
	pay_amount          money           not null,
	pay_date            date            not null
)

insert into Payment values(2301,2,1,'card',        575000000, '2023-01-01')
insert into Payment values(2302,3,2,'cash',        1048000000,'2022-06-23')
insert into Payment values(2303,4,3,'cheque',      4800000000,'2020-02-11')
insert into Payment values(2304,5,4,'debit card',  174000000, '2023-03-16')
insert into Payment values(2305,1,5,'UPI',         120000000, '2021-11-02')
insert into Payment values(2306,6,10,'card',       7162000,   '2022-01-02')
insert into Payment values(2307,7,9,'cash',        2900000000,'2012-06-24')
insert into Payment values(2308,8,8,'cheque',      6170000000,'2021-02-01')
insert into Payment values(2309,9,7,'debit card',  3800000,   '2013-03-26')
insert into Payment values(2310,10,6,'UPI',        4385000,   '2023-11-22')
insert into Payment values(2311,11,15,'card',      465000000, '2023-11-11')
insert into Payment values(2312,12,14,'cash',      422000000, '2022-09-22')
insert into Payment values(2313,13,13,'cheque',    8500000,   '2020-05-29')
insert into Payment values(2314,14,12,'debit card',600000000, '2023-08-30')
insert into Payment values(2315,15,11,'UPI',       4382000000,'2021-01-30')
insert into Payment values(2316,20,11,'card',      4382000000,'2003-01-11')
insert into Payment values(2317,19,9,'cash',       2900000000,'2019-06-20')
insert into Payment values(2318,18,8,'cheque',     6170000000,'2019-02-15')
insert into Payment values(2319,17,7,'debit card', 3800000,   '2018-03-09')
insert into Payment values(2320,16,6,'UPI',        4385000,   '2017-11-18')
insert into Payment values(2321,20,12,'card',      600000000, '2022-09-01')
insert into Payment values(2322,17,15,'cash',      465000000, '2021-11-23')
insert into Payment values(2323,13,3,'cheque',     4800000000,'2019-12-11')
insert into Payment values(2324,7,2,'debit card',  1048000000,'2022-07-16')
insert into Payment values(2325,2,14,'UPI',        422000000, '2020-06-02')

------------------------------------------------------------------------------------------------------

create table Insurance
(
    in_id                 int             primary key,
	car_id                int             foreign key references Cars(car_id),
	cu_id                 int             foreign key references Customer(cu_id),
	in_amount             money           not null,
	in_start_date         date            not null,
	in_end_date           date            not null
)
insert into Insurance values(901,1,2,17610,  '2003-11-02','2013-09-07')
insert into Insurance values(902,2,3,2738,   '2002-07-07','2003-07-07')
insert into Insurance values(903,3,4,3416,   '2020-01-20','2023-01-20')
insert into Insurance values(904,4,5,19000,  '2015-08-23','2025-08-23')
insert into Insurance values(905,5,1,1234,   '2007-03-16','2008-03-16')
insert into Insurance values(906,6,10,99999, '2021-09-01','2031-09-01')
insert into Insurance values(907,7,9,3243,   '2008-06-03','2010-06-03')
insert into Insurance values(908,8,8,6787,   '2005-06-13','2008-06-13')
insert into Insurance values(909,9,7,9909,   '2000-11-30','2005-11-30')
insert into Insurance values(910,10,6,1221,  '2003-09-23','2004-09-23')
insert into Insurance values(911,11,15,99999,'2021-09-01','2031-09-01')
insert into Insurance values(912,12,14,3243, '2008-06-03','2010-06-03')
insert into Insurance values(913,13,3,6787,  '2005-06-13','2008-06-13')
insert into Insurance values(914,14,12,9909, '2000-11-30','2005-11-30')
insert into Insurance values(915,15,11,1221, '2003-09-23','2004-09-23')
insert into Insurance values(916,11,20,99999,'2021-09-01','2031-09-01')
insert into Insurance values(917,9,19,3243,  '2008-06-03','2010-06-03')
insert into Insurance values(918,8,18,6787,  '2005-06-13','2008-06-13')
insert into Insurance values(919,7,17,9909,  '2000-11-30','2005-11-30')
insert into Insurance values(920,6,16,1221,  '2003-09-23','2004-09-23')

----------------------------------------------------------------------------------------------------------

create table Testdrive
(
    testdrive_id          int             primary key,
	car_id                int             foreign key references Cars(car_id),
	cu_id                 int             foreign key references Customer(cu_id),
	emp_id                int             foreign key references Employees(emp_id),
	testdrive_status      varchar(100)    check(testdrive_status='completed' or testdrive_status='pending'),
	testdrive_rating      float           not null
)
insert into Testdrive values(1201, 1,2,3,  'completed',9.5)
insert into Testdrive values(1202, 2,3,4,  'pending',9.7)
insert into Testdrive values(1203, 3,4,5,  'pending',9.3)
insert into Testdrive values(1204, 4,5,4,  'completed',9.6)
insert into Testdrive values(1205, 5,6,3,  'completed',9.0)
insert into Testdrive values(1206, 6,7,2,  'pending',9.2)
insert into Testdrive values(1207, 7,8,1,  'completed',8.5)
insert into Testdrive values(1208, 8,9,5,  'completed',8.9)
insert into Testdrive values(1209, 9,10,4, 'pending',7.5)
insert into Testdrive values(1210, 10,1,3, 'pending',8.3)
insert into Testdrive values(1211, 11,20,3,'completed',9.5)
insert into Testdrive values(1212, 12,19,4,'pending',9.7)
insert into Testdrive values(1213, 13,18,5,'pending',9.3)
insert into Testdrive values(1214, 14,17,4,'completed',9.6)
insert into Testdrive values(1215, 15,16,3,'completed',9.0)
insert into Testdrive values(1216, 1,15,3, 'completed',9.5)
insert into Testdrive values(1217, 12,14,4,'pending',9.7)
insert into Testdrive values(1218, 3,13,5, 'pending',9.3)
insert into Testdrive values(1219, 14,12,4,'completed',9.6)
insert into Testdrive values(1220, 5,11,3, 'completed',9.0)

------------------------------------------------------------------------------------------------------

create table Loan
(
    loan_id               int               primary key,
	cu_id                 int               foreign key references Customer(cu_id),
	car_id                int               foreign key references Cars(car_id),
	loan_amount           money             not null,
	loan_interest_rate    money             not null,
    loan_start_date       date              not null,
	loan_end_date         date              not null
)
insert into Loan values(401,1,2,8000000,   5656,   '2003-11-02','2023-09-07')
insert into Loan values(402,2,4,3000000,   9876,   '2002-07-07','2022-07-07')
insert into Loan values(403,1,6,3400000,   1234,   '2020-01-20','2045-01-20')
insert into Loan values(404,3,8,6700000,   3452,   '2015-08-23','2040-08-23')
insert into Loan values(405,4,10,9000000,  5645,   '2007-03-16','2022-03-16')
insert into Loan values(406,5,1,100000000, 9812,   '2021-09-01','2050-09-01')
insert into Loan values(407,4,3,120000000,12345,   '2008-06-03','2044-06-03')
insert into Loan values(408,3,5,2000000,   4567,   '2003-09-23','2012-09-23')
insert into Loan values(409,2,7,8800000,   7653,   '2000-11-30','2015-11-30')

------------------------------------------------------------------------------------------------------

create table Purchase_Order
(
     item_id                int              primary key,
	 order_id               int              not null,
	 order_cu_id            int              unique,
	 order_date             date             not null,
	 order_status           varchar(100)     check( order_status ='delivered' or  order_status ='pending'),
	 car_id                 int              foreign key references Cars(car_id),
	 order_amount           money            not null
)
insert into Purchase_Order values(1401,801,1,'2003-11-02','delivered',15, 465000000)
insert into Purchase_Order values(1402,802,2,'2023-11-02','pending',  4,  174000000)
insert into Purchase_Order values(1403,803,3,'2024-10-12','pending',  13, 8500000)
insert into Purchase_Order values(1404,804,4,'2020-09-07','delivered',2,  1048000000)
insert into Purchase_Order values(1405,805,5,'2023-05-02','pending',  11, 4382000000)
insert into Purchase_Order values(1406,806,6,'2007-03-16','delivered',7,  3800000)

------------------------------------------------------------------------------------------------------

create table Service
(
     service_id        int              primary key,
	 car_id            int              foreign key references Cars(car_id),
	 cu_id             int              foreign key references Customer(cu_id),
     service_date      date             not null,
	 service_type      varchar(100)     not null,
	 service_status    varchar(100)     check(service_status='completed' or service_status='pending'),
	 service_rating    float            not null,
	 service_cost      money            not null
)
insert into Service values(701,1,1,  '2007-03-16','break maintainance',    'completed',9.4,10000)
insert into Service values(702,2,2,  '2023-08-23','operation maintainance','pending',0,0)
insert into Service values(703,3,3,  '2023-05-02','full car service',      'completed',9.1,8900)
insert into Service values(704,4,4,  '2021-09-01','major services',        'completed',8.9,9000)
insert into Service values(705,5,5,  '2000-11-30','interim service',       'pending',0,0)
insert into Service values(706,11,15,'2006-04-14','break maintainance',    'completed',9.4,9400)
insert into Service values(707,12,14,'2022-09-14','operation maintainance','pending',0,0)
insert into Service values(708,13,13,'2022-06-04','full car service',      'completed',9.1,7650)
insert into Service values(709,14,12,'2020-10-09','major services',        'pending',0,0)
insert into Service values(710,15,11,'2000-12-18','interim service',       'completed',9.2,5500)
insert into Service values(711,6,6,  '2005-07-13','break maintainance',    'completed',9.4,6750)
insert into Service values(712,7,17, '2021-12-05','operation maintainance','pending',0,0)
insert into Service values(713,8,8,  '2021-09-11','full car service',      'completed',9.1,9100)
insert into Service values(714,9,19, '2019-01-02','major services',        'completed',8.9,8900)
insert into Service values(715,10,10,'2002-03-27','interim service',       'pending',0,0)

insert into Service values(716,1,2,  '2007-05-18','major services',    'completed',9.0,9000)
insert into Service values(717,1,5,  '2021-09-02','interim service','completed',8.9,8900)
insert into Service values(718,2,9,  '2009-01-18','break maintainance',    'completed',9.4,6750)
insert into Service values(719,2,11,  '2003-03-02','full car service',      'completed',9.1,9100)
insert into Service values(720,1,19,  '2022-06-04','full car service',      'completed',9.1,7650)

------------------------------------------------------------------------------------------------------

create table SalesPerson
(
   sp_id                 int             primary key,
   sp_name               varchar(100)    not  null,
   sp_age                int             not null,
   sp_sales              int             null,
   sp_salary             money           not null,
   sp_commission_rate    float           check(sp_commission_rate>0 and sp_commission_rate<1),
   branch_id             int             foreign key references  Branch(branch_id),
   car_id                int             foreign key references  cars(car_id)
)

insert into SalesPerson values(1101,'geethika',  20,7,30000,0.7,601,1)
insert into SalesPerson values(1102,'chandrika', 21,7,30000,0.7,602,2)
insert into SalesPerson values(1103,'joshika',   25,6,25000,0.6,603,3)
insert into SalesPerson values(1104,'leena',     27,5,25000,0.5,604,4)
insert into salesperson values(1105,'aditya',    24,1,20000,0.1,605,5)
insert into SalesPerson values(1106,'sindhu',    20,3,15000,0.3,601,6)
insert into SalesPerson values(1107,'vikram',    21,7,31000,0.7,601,7)
insert into SalesPerson values(1108,'dhruv',     25,10,40000,0.9,603,8)
insert into SalesPerson values(1109,'srinivas',  36,7,20000,0.65,602,9)
insert into SalesPerson values(1110,'shakeeb',   23,5,30000,0.75,605,10)
insert into SalesPerson values(1111,'charles',   22,8,35000,0.8,601,11)
insert into SalesPerson values(1112,'leclarc',   26,5,29000,0.5,602,12)
insert into SalesPerson values(1113,'max',       23,3,25000,0.3,603,13)
insert into salesperson values(1114,'lewis',     24,1,10000,0.1,604,14)
insert into SalesPerson values(1115,'pablo',     20,6,20000,0.6,604,15)

------------------------------------------------------------------------------------------------------

create table Stock
(
   branch_id      int            foreign key references Branch(branch_id),
   car_id         int            foreign key references Cars(car_id),
   quantity       int            null,
   arrival_date   date           not null,
   condition      varchar(100)   check(condition='new' or condition='used' or condition='refurbished')
)
insert into Stock values(601 , 1  , 20 , '2022-12-12','refurbished') 
insert into Stock values(601 , 2  , 25 , '2023-02-24','new')
insert into Stock values(601 , 9  , 10 , '2021-11-30','used')
insert into Stock values(602 , 3  , 2  , '2020-10-21','refurbished') 
insert into Stock values(602 , 11 , 15 , '2019-09-11','new')
insert into Stock values(602 , 8  , 14 , '2018-08-10','new')
insert into Stock values(602 , 7  , 7  , '2019-07-01','used')
insert into Stock values(603 , 10 , 10 , '2020-06-04','refurbished') 
insert into Stock values(603 , 14 , 14 , '2021-05-08','used') 
insert into Stock values(603 , 4  , 8  , '2023-04-12','refurbished') 
insert into Stock values(603 , 13 , 6  , '2022-03-23','used') 
insert into Stock values(603 , 6  , 12 , '2021-02-27','new') 
insert into Stock values(604 , 12 , 6  , '2020-01-17','new') 
insert into Stock values(604 , 6  , 18 , '2019-12-02','new') 
insert into Stock values(605 , 5  , 20 , '2018-11-01','used') 
insert into Stock values(605 , 15 , 40 , '2020-07-07','refurbished') 

--------------------------------------------------------------------------------------------------------

Select * from Cars
select * from Employees
select * from Customer
select * from Sales
select * from Manufacturer
select * from Payment
select * from Insurance
select * from Loan
select * from Testdrive
select * from Service
select * from Purchase_Order
select * from Branch

--Query 1
--Find the names of the customer who bought the car 'Jaguar'

select cu_Name from Customer 
where cu_id in
(
     select cu_id from sales
	 where car_id in
	 (
	        select car_id from cars where car_name='Jaguar'
	 )
)

--Query 2
--List the top 10 most expensive cars in the showroom

select car_name from cars
where car_rate in
(
      select top 10 car_rate from cars
	  order by car_rate desc
)

--Query 3
--Find the ID of the cars that have undergone more than three services, along with the total cost of those 
--services

select c.car_id,count(s.service_id) AS num_services, sum(s.service_cost) AS total_cost
from Cars as c
join Service as s ON c.car_id = s.car_id
group by c.car_id
having count(s.service_id) > 3;

--Query 4
--Create a view that shows the count of cars sold by each salesperson and their total commission earned

create view bkup
as
(
    select s.sp_id,count(c.car_id) as car_count, sum(s.sp_commission_rate) as commission_rate_sum
	from Cars as c
	join SalesPerson as s on c.car_id=s.car_id
	group by s.sp_id
)

select * from bkup

--Query 5
--Find the names of the cars purchased by customers whose names ends with 'h' and has atleast 3 characters

select car_name
from customer as cu
join Sales as s on cu.cu_id = s.cu_id
join cars as c on s.car_id = c.car_id
where (cu.cu_name like '%--%' or cu_Name like '%h')

--Query 6
--Calculate the total count of cars produced by each manufacturer, grouping them by their 
--manufacturing country and ordering the results in descending order.

select mfr_country,count(car_id)  as car_count
from Manufacturer as m
join Cars as c on m.mfr_id=c.mfr_id
group by mfr_country
order by count(car_id) desc

--Query 7
--Retrieve the details of all customers who have taken test drives and subsequently provided 
--ratings above 9, including their contact information and test drive ratings

select c.*,cu_mobile,testdrive_rating
from customer as c
join Testdrive as t on c.cu_id=t.cu_id
where testdrive_rating>9

--Query 8
--Find the names of the customers including the price of the cars they ordered through online and 
--the delivery of car is still pending

select cu_name,car_rate 
from Purchase_Order as p
join customer as cu on p.order_cu_id=cu.cu_id
join Cars as c on p.car_id=c.car_id
where order_status='pending'

--Query 8
--Retrieve the details of all branches along with the total value of the cars in stock at each branch.

select distinct b.* ,quantity 
from Stock as s
join Branch as b on s.branch_id=b.branch_id

--Query 9
--