BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "Business_Expenses" (
	"Expense_ID"	INTEGER,
	"Expense_Date"	TEXT,
	"Expense_Category"	TEXT,
	"Marketing_Channel"	TEXT,
	"Amount"	REAL,
	"Description"	TEXT,
	PRIMARY KEY("Expense_ID")
);
CREATE TABLE IF NOT EXISTS "Campaign_Data" (
	"Campaign_ID"	INTEGER,
	"Campaign_Name"	TEXT,
	"Campaign_Date"	TEXT,
	"Target_Audience"	TEXT,
	"Campaign_Type"	TEXT,
	"Discount_Code"	TEXT,
	"Discount_Percentage"	REAL,
	"Emails_Sent"	INTEGER,
	"Emails_Delivered"	INTEGER,
	"Opens"	INTEGER,
	"Clicks"	INTEGER,
	"Unsubscribes"	INTEGER,
	PRIMARY KEY("Campaign_ID")
);
CREATE TABLE IF NOT EXISTS "Customer_Data" (
	"Customer_ID"	INTEGER,
	"Customer_Name"	TEXT,
	"Customer_Type"	TEXT,
	"Age_Group"	TEXT,
	"Location"	TEXT,
	"Signup_Source"	TEXT,
	"First_Purchase_Date"	TEXT,
	"Marketing_Consent"	TEXT,
	PRIMARY KEY("Customer_ID")
);
CREATE TABLE IF NOT EXISTS "Product_Data" (
	"Product_ID"	INTEGER,
	"Product_Name"	TEXT NOT NULL,
	"Category"	TEXT NOT NULL,
	"Material"	TEXT,
	"Sustainability_Feature"	TEXT,
	"Unit_Price"	REAL NOT NULL,
	"Product_Cost"	REAL NOT NULL,
	"Profit_Per_Unit"	REAL,
	"Stock_Quantity"	INTEGER,
	"Recycled_Material_Percentage"	INTEGER,
	"Material_Certification"	TEXT,
	"Supplier_Country"	TEXT,
	PRIMARY KEY("Product_ID")
);
CREATE TABLE IF NOT EXISTS "Returns_Data" (
	"Return_ID"	INTEGER,
	"Order_ID"	INTEGER,
	"Return_Date"	TEXT,
	"Return_Reason"	TEXT,
	"Refund_Amount"	REAL,
	"Return_Status"	TEXT,
	PRIMARY KEY("Return_ID"),
	FOREIGN KEY("Order_ID") REFERENCES "Sales_Data"("Order_ID")
);
CREATE TABLE IF NOT EXISTS "Sales_Data" (
	"Order_ID"	INTEGER,
	"Order_Date"	TEXT NOT NULL,
	"Customer_ID"	INTEGER NOT NULL,
	"Product_ID"	INTEGER NOT NULL,
	"Quantity"	INTEGER NOT NULL,
	"Unit_Price"	REAL NOT NULL,
	"Gross_Sales"	REAL NOT NULL,
	"Discount_Code"	TEXT,
	"Discount_Percentage"	REAL DEFAULT 0,
	"Discount_Amount"	REAL DEFAULT 0,
	"Net_Sales"	REAL NOT NULL,
	"Unit_Cost"	REAL NOT NULL,
	"Total_Cost"	REAL NOT NULL,
	"Gross_Profit"	REAL NOT NULL,
	"Purchase_Source"	TEXT NOT NULL,
	"Campaign_ID"	INTEGER,
	"Order_Status"	TEXT DEFAULT 'Completed',
	"Payment_Method"	TEXT,
	"Location"	TEXT,
	PRIMARY KEY("Order_ID"),
	FOREIGN KEY("Campaign_ID") REFERENCES "Campaign_Data"("Campaign_ID"),
	FOREIGN KEY("Customer_ID") REFERENCES "Customer_Data"("Customer_ID"),
	FOREIGN KEY("Product_ID") REFERENCES "Product_Data"("Product_ID")
);
CREATE TABLE IF NOT EXISTS "Website_Analytics" (
	"Analytics_ID"	INTEGER,
	"Analytics_Date"	TEXT,
	"Traffic_Source"	TEXT,
	"Website_Sessions"	INTEGER,
	"Add_To_Cart"	INTEGER,
	"Checkout_Started"	INTEGER,
	"Website_Visitors"	INTEGER,
	PRIMARY KEY("Analytics_ID")
);
INSERT INTO "Business_Expenses" VALUES (1,'2026-01-01','Marketing','TikTok',184.73,'January TikTok advertising');
INSERT INTO "Business_Expenses" VALUES (2,'2026-01-01','Marketing','Email',156.82,'January email marketing');
INSERT INTO "Business_Expenses" VALUES (3,'2026-01-01','Marketing','Instagram',112.64,'January Instagram advertising');
INSERT INTO "Business_Expenses" VALUES (4,'2026-01-01','Marketing','Direct Website',83.47,'January website promotion');
INSERT INTO "Business_Expenses" VALUES (5,'2026-02-01','Marketing','TikTok',213.68,'February TikTok advertising');
INSERT INTO "Business_Expenses" VALUES (6,'2026-02-01','Marketing','Email',238.47,'February email marketing');
INSERT INTO "Business_Expenses" VALUES (7,'2026-02-01','Marketing','Instagram',147.83,'February Instagram advertising');
INSERT INTO "Business_Expenses" VALUES (8,'2026-02-01','Marketing','Direct Website',96.82,'February website promotion');
INSERT INTO "Business_Expenses" VALUES (9,'2026-03-01','Marketing','TikTok',247.92,'March TikTok advertising');
INSERT INTO "Business_Expenses" VALUES (10,'2026-03-01','Marketing','Email',319.86,'March email marketing');
INSERT INTO "Business_Expenses" VALUES (11,'2026-03-01','Marketing','Instagram',176.29,'March Instagram advertising');
INSERT INTO "Business_Expenses" VALUES (12,'2026-03-01','Marketing','Direct Website',128.63,'March website promotion');
INSERT INTO "Business_Expenses" VALUES (13,'2026-01-01','Other Operating Costs','Not Applicable',0.0,'No additional operating costs recorded');
INSERT INTO "Business_Expenses" VALUES (14,'2026-02-01','Other Operating Costs','Not Applicable',319.22,'Packaging, delivery, software and administration');
INSERT INTO "Business_Expenses" VALUES (15,'2026-03-01','Other Operating Costs','Not Applicable',1113.72,'Packaging, delivery, software and administration');
INSERT INTO "Campaign_Data" VALUES (1,'New Year Activewear Offer','2026-01-08','New and Returning Customers','Email Special Offer','JAN10',10.0,2847,2791,1284,347,12);
INSERT INTO "Campaign_Data" VALUES (2,'Valentines Activewear Offer','2026-02-08','New and Returning Customers','Email Special Offer','FEB15',15.0,3126,3068,1476,419,15);
INSERT INTO "Campaign_Data" VALUES (3,'Spring Activewear Offer','2026-03-12','New and Returning Customers','Email Special Offer','MAR20',20.0,3694,3621,1829,536,17);
INSERT INTO "Customer_Data" VALUES (1,'Customer 001','Returning','25-34','Manchester','Email','2025-12-03','Yes');
INSERT INTO "Customer_Data" VALUES (2,'Customer 002','Returning','35-44','Birmingham','Email','2025-12-05','Yes');
INSERT INTO "Customer_Data" VALUES (3,'Customer 003','Returning','45+','Leeds','Email','2025-12-07','Yes');
INSERT INTO "Customer_Data" VALUES (4,'Customer 004','Returning','18-24','Bristol','Email','2025-12-09','Yes');
INSERT INTO "Customer_Data" VALUES (5,'Customer 005','Returning','25-34','Liverpool','Email','2025-12-11','No');
INSERT INTO "Customer_Data" VALUES (6,'Customer 006','Returning','35-44','Nottingham','Email','2025-12-13','Yes');
INSERT INTO "Customer_Data" VALUES (7,'Customer 007','Returning','45+','Glasgow','Email','2025-12-15','Yes');
INSERT INTO "Customer_Data" VALUES (8,'Customer 008','Returning','18-24','London','Email','2025-12-17','Yes');
INSERT INTO "Customer_Data" VALUES (9,'Customer 009','Returning','25-34','Manchester','Email','2025-12-19','Yes');
INSERT INTO "Customer_Data" VALUES (10,'Customer 010','Returning','35-44','Birmingham','Email','2025-12-21','No');
INSERT INTO "Customer_Data" VALUES (11,'Customer 011','Returning','45+','Leeds','Email','2025-12-23','Yes');
INSERT INTO "Customer_Data" VALUES (12,'Customer 012','New','18-24','Bristol','Email','2026-01-01','Yes');
INSERT INTO "Customer_Data" VALUES (13,'Customer 013','New','25-34','Liverpool','Email','2026-01-08','Yes');
INSERT INTO "Customer_Data" VALUES (14,'Customer 014','New','35-44','Nottingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (15,'Customer 015','New','45+','Glasgow','Email','2026-01-22','No');
INSERT INTO "Customer_Data" VALUES (16,'Customer 016','New','18-24','London','Email','2026-01-01','Yes');
INSERT INTO "Customer_Data" VALUES (17,'Customer 017','New','25-34','Manchester','Email','2026-01-08','Yes');
INSERT INTO "Customer_Data" VALUES (18,'Customer 018','New','35-44','Birmingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (19,'Customer 019','New','45+','Leeds','Email','2026-01-22','Yes');
INSERT INTO "Customer_Data" VALUES (20,'Customer 020','New','18-24','Bristol','Email','2026-01-01','No');
INSERT INTO "Customer_Data" VALUES (21,'Customer 021','New','25-34','Liverpool','Email','2026-01-08','Yes');
INSERT INTO "Customer_Data" VALUES (22,'Customer 022','New','35-44','Nottingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (23,'Customer 023','New','45+','Glasgow','Email','2026-01-22','Yes');
INSERT INTO "Customer_Data" VALUES (24,'Customer 024','New','18-24','London','Email','2026-01-01','Yes');
INSERT INTO "Customer_Data" VALUES (25,'Customer 025','New','25-34','Manchester','Email','2026-01-08','No');
INSERT INTO "Customer_Data" VALUES (26,'Customer 026','New','35-44','Birmingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (27,'Customer 027','New','45+','Leeds','Email','2026-01-22','Yes');
INSERT INTO "Customer_Data" VALUES (28,'Customer 028','New','18-24','Bristol','Email','2026-01-01','Yes');
INSERT INTO "Customer_Data" VALUES (29,'Customer 029','New','25-34','Liverpool','Email','2026-01-08','Yes');
INSERT INTO "Customer_Data" VALUES (30,'Customer 030','New','35-44','Nottingham','Email','2026-01-15','No');
INSERT INTO "Customer_Data" VALUES (31,'Customer 031','New','45+','Glasgow','Email','2026-01-22','Yes');
INSERT INTO "Customer_Data" VALUES (32,'Customer 032','New','18-24','London','Email','2026-01-01','Yes');
INSERT INTO "Customer_Data" VALUES (33,'Customer 033','New','25-34','Manchester','Email','2026-01-08','Yes');
INSERT INTO "Customer_Data" VALUES (34,'Customer 034','New','35-44','Birmingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (35,'Customer 035','New','45+','Leeds','Email','2026-01-22','No');
INSERT INTO "Customer_Data" VALUES (36,'Customer 036','New','18-24','Bristol','Email','2026-01-01','Yes');
INSERT INTO "Customer_Data" VALUES (37,'Customer 037','New','25-34','Liverpool','Email','2026-01-08','Yes');
INSERT INTO "Customer_Data" VALUES (38,'Customer 038','New','35-44','Nottingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (39,'Customer 039','New','45+','Glasgow','Email','2026-01-22','Yes');
INSERT INTO "Customer_Data" VALUES (40,'Customer 040','New','18-24','London','Email','2026-01-01','No');
INSERT INTO "Customer_Data" VALUES (41,'Customer 041','New','25-34','Manchester','Email','2026-01-08','Yes');
INSERT INTO "Customer_Data" VALUES (42,'Customer 042','New','35-44','Birmingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (43,'Customer 043','New','45+','Leeds','Email','2026-01-22','Yes');
INSERT INTO "Customer_Data" VALUES (44,'Customer 044','New','18-24','Bristol','Email','2026-01-01','Yes');
INSERT INTO "Customer_Data" VALUES (45,'Customer 045','New','25-34','Liverpool','Email','2026-01-08','No');
INSERT INTO "Customer_Data" VALUES (46,'Customer 046','New','35-44','Nottingham','Email','2026-01-15','Yes');
INSERT INTO "Customer_Data" VALUES (47,'Customer 047','New','45+','Glasgow','Email','2026-01-22','Yes');
INSERT INTO "Customer_Data" VALUES (48,'Customer 048','New','18-24','London','Email','2026-02-12','Yes');
INSERT INTO "Customer_Data" VALUES (49,'Customer 049','New','25-34','Manchester','Email','2026-02-19','Yes');
INSERT INTO "Customer_Data" VALUES (50,'Customer 050','New','35-44','Birmingham','Email','2026-02-01','No');
INSERT INTO "Customer_Data" VALUES (51,'Customer 051','New','45+','Leeds','Email','2026-02-08','Yes');
INSERT INTO "Customer_Data" VALUES (52,'Customer 052','New','18-24','Bristol','TikTok','2026-02-15','Yes');
INSERT INTO "Customer_Data" VALUES (53,'Customer 053','New','25-34','Liverpool','TikTok','2026-02-22','Yes');
INSERT INTO "Customer_Data" VALUES (54,'Customer 054','New','35-44','Nottingham','TikTok','2026-02-04','Yes');
INSERT INTO "Customer_Data" VALUES (55,'Customer 055','New','45+','Glasgow','TikTok','2026-02-11','No');
INSERT INTO "Customer_Data" VALUES (56,'Customer 056','New','18-24','London','TikTok','2026-02-18','Yes');
INSERT INTO "Customer_Data" VALUES (57,'Customer 057','New','25-34','Manchester','TikTok','2026-02-25','Yes');
INSERT INTO "Customer_Data" VALUES (58,'Customer 058','New','35-44','Birmingham','TikTok','2026-02-07','Yes');
INSERT INTO "Customer_Data" VALUES (59,'Customer 059','New','45+','Leeds','TikTok','2026-02-14','Yes');
INSERT INTO "Customer_Data" VALUES (60,'Customer 060','New','18-24','Bristol','TikTok','2026-02-21','No');
INSERT INTO "Customer_Data" VALUES (61,'Customer 061','New','25-34','Liverpool','TikTok','2026-02-03','Yes');
INSERT INTO "Customer_Data" VALUES (62,'Customer 062','New','35-44','Nottingham','TikTok','2026-02-10','Yes');
INSERT INTO "Customer_Data" VALUES (63,'Customer 063','New','45+','Glasgow','TikTok','2026-02-17','Yes');
INSERT INTO "Customer_Data" VALUES (64,'Customer 064','New','18-24','London','TikTok','2026-02-24','Yes');
INSERT INTO "Customer_Data" VALUES (65,'Customer 065','New','25-34','Manchester','TikTok','2026-02-06','No');
INSERT INTO "Customer_Data" VALUES (66,'Customer 066','New','35-44','Birmingham','TikTok','2026-02-13','Yes');
INSERT INTO "Customer_Data" VALUES (67,'Customer 067','New','45+','Leeds','TikTok','2026-02-20','Yes');
INSERT INTO "Customer_Data" VALUES (68,'Customer 068','New','18-24','Bristol','TikTok','2026-02-02','Yes');
INSERT INTO "Customer_Data" VALUES (69,'Customer 069','New','25-34','Liverpool','TikTok','2026-02-09','Yes');
INSERT INTO "Customer_Data" VALUES (70,'Customer 070','New','35-44','Nottingham','TikTok','2026-02-16','No');
INSERT INTO "Customer_Data" VALUES (71,'Customer 071','New','45+','Glasgow','TikTok','2026-02-23','Yes');
INSERT INTO "Customer_Data" VALUES (72,'Customer 072','New','18-24','London','TikTok','2026-02-05','Yes');
INSERT INTO "Customer_Data" VALUES (73,'Customer 073','New','25-34','Manchester','TikTok','2026-02-12','Yes');
INSERT INTO "Customer_Data" VALUES (74,'Customer 074','New','35-44','Birmingham','TikTok','2026-02-19','Yes');
INSERT INTO "Customer_Data" VALUES (75,'Customer 075','New','45+','Leeds','TikTok','2026-02-01','No');
INSERT INTO "Customer_Data" VALUES (76,'Customer 076','New','18-24','Bristol','TikTok','2026-02-08','Yes');
INSERT INTO "Customer_Data" VALUES (77,'Customer 077','New','25-34','Liverpool','TikTok','2026-02-15','Yes');
INSERT INTO "Customer_Data" VALUES (78,'Customer 078','New','35-44','Nottingham','TikTok','2026-02-22','Yes');
INSERT INTO "Customer_Data" VALUES (79,'Customer 079','New','45+','Glasgow','TikTok','2026-02-04','Yes');
INSERT INTO "Customer_Data" VALUES (80,'Customer 080','New','18-24','London','TikTok','2026-02-11','No');
INSERT INTO "Customer_Data" VALUES (81,'Customer 081','New','25-34','Manchester','TikTok','2026-02-18','Yes');
INSERT INTO "Customer_Data" VALUES (82,'Customer 082','New','35-44','Birmingham','TikTok','2026-02-25','Yes');
INSERT INTO "Customer_Data" VALUES (83,'Customer 083','New','45+','Leeds','TikTok','2026-02-07','Yes');
INSERT INTO "Customer_Data" VALUES (84,'Customer 084','New','18-24','Bristol','TikTok','2026-02-14','Yes');
INSERT INTO "Customer_Data" VALUES (85,'Customer 085','New','25-34','Liverpool','TikTok','2026-02-21','No');
INSERT INTO "Customer_Data" VALUES (86,'Customer 086','New','35-44','Nottingham','TikTok','2026-02-03','Yes');
INSERT INTO "Customer_Data" VALUES (87,'Customer 087','New','45+','Glasgow','TikTok','2026-02-10','Yes');
INSERT INTO "Customer_Data" VALUES (88,'Customer 088','New','18-24','London','TikTok','2026-02-17','Yes');
INSERT INTO "Customer_Data" VALUES (89,'Customer 089','New','25-34','Manchester','TikTok','2026-02-24','Yes');
INSERT INTO "Customer_Data" VALUES (90,'Customer 090','New','35-44','Birmingham','TikTok','2026-03-15','No');
INSERT INTO "Customer_Data" VALUES (91,'Customer 091','New','45+','Leeds','TikTok','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (92,'Customer 092','New','18-24','Bristol','Instagram','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (93,'Customer 093','New','25-34','Liverpool','Instagram','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (94,'Customer 094','New','35-44','Nottingham','Instagram','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (95,'Customer 095','New','45+','Glasgow','Instagram','2026-03-22','No');
INSERT INTO "Customer_Data" VALUES (96,'Customer 096','New','18-24','London','Instagram','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (97,'Customer 097','New','25-34','Manchester','Instagram','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (98,'Customer 098','New','35-44','Birmingham','Instagram','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (99,'Customer 099','New','45+','Leeds','Instagram','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (100,'Customer 100','New','18-24','Bristol','Instagram','2026-03-01','No');
INSERT INTO "Customer_Data" VALUES (101,'Customer 101','New','25-34','Liverpool','Instagram','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (102,'Customer 102','New','35-44','Nottingham','Instagram','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (103,'Customer 103','New','45+','Glasgow','Instagram','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (104,'Customer 104','New','18-24','London','Instagram','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (105,'Customer 105','New','25-34','Manchester','Instagram','2026-03-08','No');
INSERT INTO "Customer_Data" VALUES (106,'Customer 106','New','35-44','Birmingham','Instagram','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (107,'Customer 107','New','45+','Leeds','Instagram','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (108,'Customer 108','New','18-24','Bristol','Instagram','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (109,'Customer 109','New','25-34','Liverpool','Instagram','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (110,'Customer 110','New','35-44','Nottingham','Instagram','2026-03-15','No');
INSERT INTO "Customer_Data" VALUES (111,'Customer 111','New','45+','Glasgow','Instagram','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (112,'Customer 112','New','18-24','London','Instagram','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (113,'Customer 113','New','25-34','Manchester','Instagram','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (114,'Customer 114','New','35-44','Birmingham','Instagram','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (115,'Customer 115','New','45+','Leeds','Instagram','2026-03-22','No');
INSERT INTO "Customer_Data" VALUES (116,'Customer 116','New','18-24','Bristol','Instagram','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (117,'Customer 117','New','25-34','Liverpool','Instagram','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (118,'Customer 118','New','35-44','Nottingham','Instagram','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (119,'Customer 119','New','45+','Glasgow','Instagram','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (120,'Customer 120','New','18-24','London','Instagram','2026-03-01','No');
INSERT INTO "Customer_Data" VALUES (121,'Customer 121','New','25-34','Manchester','Direct Website','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (122,'Customer 122','New','35-44','Birmingham','Direct Website','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (123,'Customer 123','New','45+','Leeds','Direct Website','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (124,'Customer 124','New','18-24','Bristol','Direct Website','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (125,'Customer 125','New','25-34','Liverpool','Direct Website','2026-03-08','No');
INSERT INTO "Customer_Data" VALUES (126,'Customer 126','New','35-44','Nottingham','Direct Website','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (127,'Customer 127','New','45+','Glasgow','Direct Website','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (128,'Customer 128','New','18-24','London','Direct Website','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (129,'Customer 129','New','25-34','Manchester','Direct Website','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (130,'Customer 130','New','35-44','Birmingham','Direct Website','2026-03-15','No');
INSERT INTO "Customer_Data" VALUES (131,'Customer 131','New','45+','Leeds','Direct Website','2026-03-22','Yes');
INSERT INTO "Customer_Data" VALUES (132,'Customer 132','New','18-24','Bristol','Direct Website','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (133,'Customer 133','New','25-34','Liverpool','Direct Website','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (134,'Customer 134','New','35-44','Nottingham','Direct Website','2026-03-15','Yes');
INSERT INTO "Customer_Data" VALUES (135,'Customer 135','New','45+','Glasgow','Direct Website','2026-03-22','No');
INSERT INTO "Customer_Data" VALUES (136,'Customer 136','New','18-24','London','Direct Website','2026-03-01','Yes');
INSERT INTO "Customer_Data" VALUES (137,'Customer 137','New','25-34','Manchester','Direct Website','2026-03-08','Yes');
INSERT INTO "Customer_Data" VALUES (138,'Customer 138','New','35-44','Birmingham','Direct Website','2026-03-15','Yes');
INSERT INTO "Product_Data" VALUES (1,'Recycled Flex Leggings','Leggings','Recycled Polyester','Made from recycled plastic',24.5,10.35,14.15,83,78,'GRS','Portugal');
INSERT INTO "Product_Data" VALUES (2,'Organic Cotton Sports Bra','Sports Bras','Organic Cotton','Organic certified fabric',32.75,14.6,18.15,61,0,'Organic cotton supplier certification','Turkey');
INSERT INTO "Product_Data" VALUES (3,'Eco Sculpt Gym Top','Tops','Recycled Nylon','Reduced-impact manufacturing',28.4,11.85,16.55,74,65,'OEKO-TEX','Portugal');
INSERT INTO "Product_Data" VALUES (4,'Everyday Training Shorts','Shorts','Recycled Polyester','Recycled fabric content',19.6,8.25,11.35,96,72,'GRS','Portugal');
INSERT INTO "Product_Data" VALUES (5,'Sustainable Zip Jacket','Outerwear','Recycled Polyester','Recycled materials',36.9,16.45,20.45,48,80,'GRS','Portugal');
INSERT INTO "Product_Data" VALUES (6,'Performance Gym Leggings','Leggings','Recycled Nylon','Lower-impact production',42.5,19.8,22.7,39,68,'OEKO-TEX','Portugal');
INSERT INTO "Product_Data" VALUES (7,'Bamboo Training Vest','Tops','Bamboo Blend','Renewable fibre blend',26.8,10.75,16.05,68,0,'Bamboo fibre supplier declaration','Turkey');
INSERT INTO "Product_Data" VALUES (8,'Premium Eco Hoodie','Outerwear','Organic Cotton','Responsibly sourced cotton',48.3,22.4,25.9,34,0,'Organic cotton supplier certification','Turkey');
INSERT INTO "Product_Data" VALUES (9,'Recycled Running Top','Tops','Recycled Polyester','Recycled plastic fibres',22.9,9.15,13.75,87,85,'GRS','Portugal');
INSERT INTO "Product_Data" VALUES (10,'Seamless Training Set','Sets','Recycled Nylon','Reduced textile waste',34.6,15.3,19.3,52,74,'GRS','Portugal');
INSERT INTO "Product_Data" VALUES (11,'Eco Grip Training Socks','Accessories','Recycled Cotton','Made using recycled cotton fibres',12.8,4.65,8.15,124,60,'GRS','United Kingdom');
INSERT INTO "Product_Data" VALUES (12,'Recycled Everyday Gym Bag','Accessories','Recycled Polyester','Made using recycled plastic fibres',21.9,8.75,13.15,91,92,'GRS','Portugal');
INSERT INTO "Returns_Data" VALUES (1,8,'2026-01-28','Changed mind',59.13,'Refunded');
INSERT INTO "Returns_Data" VALUES (2,25,'2026-01-04','Product not as expected',23.04,'Refunded');
INSERT INTO "Returns_Data" VALUES (3,43,'2026-01-08','Faulty item',73.8,'Refunded');
INSERT INTO "Returns_Data" VALUES (4,71,'2026-02-15','Size issue',68.34,'Refunded');
INSERT INTO "Returns_Data" VALUES (5,90,'2026-02-22','Changed mind',96.6,'Refunded');
INSERT INTO "Returns_Data" VALUES (6,111,'2026-02-10','Product not as expected',38.4,'Refunded');
INSERT INTO "Returns_Data" VALUES (7,132,'2026-02-23','Faulty item',65.5,'Refunded');
INSERT INTO "Returns_Data" VALUES (8,144,'2026-02-09','Size issue',65.5,'Refunded');
INSERT INTO "Returns_Data" VALUES (9,165,'2026-03-24','Changed mind',53.6,'Refunded');
INSERT INTO "Returns_Data" VALUES (10,184,'2026-03-06','Product not as expected',144.9,'Refunded');
INSERT INTO "Returns_Data" VALUES (11,205,'2026-03-19','Faulty item',20.48,'Refunded');
INSERT INTO "Returns_Data" VALUES (12,226,'2026-03-07','Size issue',78.6,'Refunded');
INSERT INTO "Returns_Data" VALUES (13,247,'2026-03-20','Changed mind',73.8,'Refunded');
INSERT INTO "Returns_Data" VALUES (14,262,'2026-03-15','Product not as expected',98.25,'Refunded');
INSERT INTO "Returns_Data" VALUES (15,274,'2026-03-26','Faulty item',98.25,'Refunded');
INSERT INTO "Sales_Data" VALUES (1,'2026-01-04',1,11,2,12.8,25.6,'JAN10',10.0,2.56,23.04,4.65,9.3,13.74,'Email',1,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (2,'2026-01-07',2,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'TikTok',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (3,'2026-01-10',3,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'Instagram',NULL,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (4,'2026-01-13',4,8,3,48.3,144.9,'JAN10',10.0,14.49,130.41,22.4,67.2,63.21,'Email',1,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (5,'2026-01-16',5,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'TikTok',NULL,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (6,'2026-01-19',6,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'Instagram',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (7,'2026-01-22',7,5,2,36.9,73.8,'JAN10',10.0,7.38,66.42,16.45,32.9,33.52,'Email',1,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (8,'2026-01-25',8,12,3,21.9,65.7,'JAN10',10.0,6.57,59.13,8.75,26.25,32.88,'Email',1,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (9,'2026-01-03',9,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'TikTok',NULL,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (10,'2026-01-06',10,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'Direct Website',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (11,'2026-01-09',11,9,2,22.9,45.8,'JAN10',10.0,4.58,41.22,9.15,18.3,22.92,'Email',1,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (12,'2026-01-12',12,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'TikTok',NULL,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (13,'2026-01-15',13,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'Instagram',NULL,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (14,'2026-01-18',14,6,3,42.5,127.5,'JAN10',10.0,12.75,114.75,19.8,59.4,55.35,'Email',1,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (15,'2026-01-21',15,1,2,24.5,49.0,'JAN10',10.0,4.9,44.1,10.35,20.7,23.4,'Email',1,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (16,'2026-01-24',16,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'TikTok',NULL,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (17,'2026-01-02',17,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'Direct Website',NULL,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (18,'2026-01-05',18,10,3,34.6,103.8,'JAN10',10.0,10.38,93.42,15.3,45.9,47.52,'Email',1,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (19,'2026-01-08',19,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'TikTok',NULL,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (20,'2026-01-11',20,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'Instagram',NULL,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (21,'2026-01-14',21,7,2,26.8,53.6,'JAN10',10.0,5.36,48.24,10.75,21.5,26.74,'Email',1,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (22,'2026-01-17',22,2,3,32.75,98.25,'JAN10',10.0,9.82,88.42,14.6,43.8,44.63,'Email',1,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (23,'2026-01-20',23,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'TikTok',NULL,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (24,'2026-01-23',24,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'Direct Website',NULL,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (25,'2026-01-01',25,11,2,12.8,25.6,'JAN10',10.0,2.56,23.04,4.65,9.3,13.74,'Email',1,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (26,'2026-01-04',26,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'TikTok',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (27,'2026-01-07',27,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'Instagram',NULL,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (28,'2026-01-10',28,8,3,48.3,144.9,'JAN10',10.0,14.49,130.41,22.4,67.2,63.21,'Email',1,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (29,'2026-01-13',29,3,2,28.4,56.8,'JAN10',10.0,5.68,51.12,11.85,23.7,27.42,'Email',1,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (30,'2026-01-16',30,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'TikTok',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (31,'2026-01-19',31,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'Direct Website',NULL,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (32,'2026-01-22',32,12,3,21.9,65.7,'JAN10',10.0,6.57,59.13,8.75,26.25,32.88,'Email',1,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (33,'2026-01-25',33,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'TikTok',NULL,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (34,'2026-01-03',34,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'Instagram',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (35,'2026-01-06',35,9,2,22.9,45.8,'JAN10',10.0,4.58,41.22,9.15,18.3,22.92,'Email',1,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (36,'2026-01-09',36,4,3,19.6,58.8,'JAN10',10.0,5.88,52.92,8.25,24.75,28.17,'Email',1,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (37,'2026-01-12',37,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'TikTok',NULL,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (38,'2026-01-15',38,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'Direct Website',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (39,'2026-01-18',39,1,2,24.5,49.0,'JAN10',10.0,4.9,44.1,10.35,20.7,23.4,'Email',1,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (40,'2026-01-21',40,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'TikTok',NULL,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (41,'2026-01-24',41,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'Instagram',NULL,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (42,'2026-01-02',42,10,3,34.6,103.8,'JAN10',10.0,10.38,93.42,15.3,45.9,47.52,'Email',1,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (43,'2026-01-05',43,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'TikTok',NULL,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (44,'2026-01-08',44,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'Instagram',NULL,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (45,'2026-01-11',45,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'Direct Website',NULL,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (46,'2026-01-14',46,2,3,32.75,98.25,'JAN10',10.0,9.82,88.42,14.6,43.8,44.63,'Email',1,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (47,'2026-01-17',47,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'TikTok',NULL,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (48,'2026-01-20',7,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'Instagram',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (49,'2026-01-23',14,11,2,12.8,25.6,'JAN10',10.0,2.56,23.04,4.65,9.3,13.74,'Email',1,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (50,'2026-01-01',21,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'TikTok',NULL,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (51,'2026-01-04',28,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'Instagram',NULL,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (52,'2026-01-07',35,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'Direct Website',NULL,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (53,'2026-01-10',42,3,2,28.4,56.8,'JAN10',10.0,5.68,51.12,11.85,23.7,27.42,'Email',1,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (54,'2026-01-13',2,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'TikTok',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (55,'2026-01-16',9,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'Instagram',NULL,'Completed','Apple Pay','Manchester');
INSERT INTO "Sales_Data" VALUES (56,'2026-01-19',16,12,3,21.9,65.7,'JAN10',10.0,6.57,59.13,8.75,26.25,32.88,'Email',1,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (57,'2026-01-22',23,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'TikTok',NULL,'Completed','Debit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (58,'2026-01-25',30,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'Instagram',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (59,'2026-01-03',37,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'Direct Website',NULL,'Completed','Apple Pay','Liverpool');
INSERT INTO "Sales_Data" VALUES (60,'2026-02-04',22,2,2,32.75,65.5,'FEB15',15.0,9.82,55.67,14.6,29.2,26.47,'Email',2,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (61,'2026-02-07',23,9,3,22.9,68.7,'FEB15',15.0,10.3,58.39,9.15,27.45,30.94,'Email',2,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (62,'2026-02-10',24,4,2,19.6,39.2,NULL,0.0,0.0,39.2,8.25,16.5,22.7,'TikTok',NULL,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (63,'2026-02-13',25,11,3,12.8,38.4,NULL,0.0,0.0,38.4,4.65,13.95,24.45,'Instagram',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (64,'2026-02-16',26,6,2,42.5,85.0,NULL,0.0,0.0,85.0,19.8,39.6,45.4,'Direct Website',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (65,'2026-02-19',27,1,3,24.5,73.5,'FEB15',15.0,11.03,62.48,10.35,31.05,31.43,'Email',2,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (66,'2026-02-22',28,8,2,48.3,96.6,'FEB15',15.0,14.49,82.11,22.4,44.8,37.31,'Email',2,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (67,'2026-02-25',29,3,3,28.4,85.2,NULL,0.0,0.0,85.2,11.85,35.55,49.65,'TikTok',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (68,'2026-02-03',30,10,2,34.6,69.2,NULL,0.0,0.0,69.2,15.3,30.6,38.6,'Instagram',NULL,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (69,'2026-02-06',31,5,3,36.9,110.7,NULL,0.0,0.0,110.7,16.45,49.35,61.35,'Instagram',NULL,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (70,'2026-02-09',32,12,2,21.9,43.8,'FEB15',15.0,6.57,37.23,8.75,17.5,19.73,'Email',2,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (71,'2026-02-12',33,7,3,26.8,80.4,'FEB15',15.0,12.06,68.34,10.75,32.25,36.09,'Email',2,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (72,'2026-02-15',34,2,2,32.75,65.5,NULL,0.0,0.0,65.5,14.6,29.2,36.3,'TikTok',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (73,'2026-02-18',35,9,3,22.9,68.7,NULL,0.0,0.0,68.7,9.15,27.45,41.25,'TikTok',NULL,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (74,'2026-02-21',36,4,2,19.6,39.2,NULL,0.0,0.0,39.2,8.25,16.5,22.7,'Instagram',NULL,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (75,'2026-02-24',37,11,3,12.8,38.4,NULL,0.0,0.0,38.4,4.65,13.95,24.45,'Direct Website',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (76,'2026-02-02',38,6,2,42.5,85.0,'FEB15',15.0,12.75,72.25,19.8,39.6,32.65,'Email',2,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (77,'2026-02-05',39,1,3,24.5,73.5,'FEB15',15.0,11.03,62.48,10.35,31.05,31.43,'Email',2,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (78,'2026-02-08',40,8,2,48.3,96.6,NULL,0.0,0.0,96.6,22.4,44.8,51.8,'TikTok',NULL,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (79,'2026-02-11',41,3,3,28.4,85.2,NULL,0.0,0.0,85.2,11.85,35.55,49.65,'Instagram',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (80,'2026-02-14',42,10,2,34.6,69.2,NULL,0.0,0.0,69.2,15.3,30.6,38.6,'Direct Website',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (81,'2026-02-17',43,5,3,36.9,110.7,'FEB15',15.0,16.6,94.09,16.45,49.35,44.74,'Email',2,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (82,'2026-02-20',44,12,2,21.9,43.8,'FEB15',15.0,6.57,37.23,8.75,17.5,19.73,'Email',2,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (83,'2026-02-23',45,7,3,26.8,80.4,NULL,0.0,0.0,80.4,10.75,32.25,48.15,'TikTok',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (84,'2026-02-01',46,2,2,32.75,65.5,NULL,0.0,0.0,65.5,14.6,29.2,36.3,'Instagram',NULL,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (85,'2026-02-04',47,9,3,22.9,68.7,NULL,0.0,0.0,68.7,9.15,27.45,41.25,'Instagram',NULL,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (86,'2026-02-07',48,4,2,19.6,39.2,'FEB15',15.0,5.88,33.32,8.25,16.5,16.82,'Email',2,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (87,'2026-02-10',49,11,3,12.8,38.4,'FEB15',15.0,5.76,32.64,4.65,13.95,18.69,'Email',2,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (88,'2026-02-13',50,6,2,42.5,85.0,NULL,0.0,0.0,85.0,19.8,39.6,45.4,'TikTok',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (89,'2026-02-16',51,1,3,24.5,73.5,NULL,0.0,0.0,73.5,10.35,31.05,42.45,'TikTok',NULL,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (90,'2026-02-19',52,8,2,48.3,96.6,NULL,0.0,0.0,96.6,22.4,44.8,51.8,'Instagram',NULL,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (91,'2026-02-22',53,3,3,28.4,85.2,NULL,0.0,0.0,85.2,11.85,35.55,49.65,'Direct Website',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (92,'2026-02-25',54,10,2,34.6,69.2,'FEB15',15.0,10.38,58.82,15.3,30.6,28.22,'Email',2,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (93,'2026-02-03',55,5,3,36.9,110.7,'FEB15',15.0,16.6,94.09,16.45,49.35,44.74,'Email',2,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (94,'2026-02-06',56,12,2,21.9,43.8,NULL,0.0,0.0,43.8,8.75,17.5,26.3,'TikTok',NULL,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (95,'2026-02-09',57,7,3,26.8,80.4,NULL,0.0,0.0,80.4,10.75,32.25,48.15,'Instagram',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (96,'2026-02-12',58,2,2,32.75,65.5,NULL,0.0,0.0,65.5,14.6,29.2,36.3,'Direct Website',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (97,'2026-02-15',59,9,3,22.9,68.7,'FEB15',15.0,10.3,58.39,9.15,27.45,30.94,'Email',2,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (98,'2026-02-18',60,4,2,19.6,39.2,'FEB15',15.0,5.88,33.32,8.25,16.5,16.82,'Email',2,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (99,'2026-02-21',61,11,3,12.8,38.4,NULL,0.0,0.0,38.4,4.65,13.95,24.45,'TikTok',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (100,'2026-02-24',62,6,2,42.5,85.0,NULL,0.0,0.0,85.0,19.8,39.6,45.4,'TikTok',NULL,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (101,'2026-02-02',63,1,3,24.5,73.5,NULL,0.0,0.0,73.5,10.35,31.05,42.45,'Instagram',NULL,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (102,'2026-02-05',64,8,2,48.3,96.6,'FEB15',15.0,14.49,82.11,22.4,44.8,37.31,'Email',2,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (103,'2026-02-08',65,3,3,28.4,85.2,'FEB15',15.0,12.78,72.42,11.85,35.55,36.87,'Email',2,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (104,'2026-02-11',66,10,2,34.6,69.2,NULL,0.0,0.0,69.2,15.3,30.6,38.6,'TikTok',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (105,'2026-02-14',67,5,3,36.9,110.7,NULL,0.0,0.0,110.7,16.45,49.35,61.35,'TikTok',NULL,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (106,'2026-02-17',68,12,2,21.9,43.8,NULL,0.0,0.0,43.8,8.75,17.5,26.3,'Instagram',NULL,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (107,'2026-02-20',69,7,3,26.8,80.4,NULL,0.0,0.0,80.4,10.75,32.25,48.15,'Direct Website',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (108,'2026-02-23',70,2,2,32.75,65.5,'FEB15',15.0,9.82,55.67,14.6,29.2,26.47,'Email',2,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (109,'2026-02-01',71,9,3,22.9,68.7,'FEB15',15.0,10.3,58.39,9.15,27.45,30.94,'Email',2,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (110,'2026-02-04',72,4,2,19.6,39.2,NULL,0.0,0.0,39.2,8.25,16.5,22.7,'TikTok',NULL,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (111,'2026-02-07',73,11,3,12.8,38.4,NULL,0.0,0.0,38.4,4.65,13.95,24.45,'Instagram',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (112,'2026-02-10',74,6,2,42.5,85.0,NULL,0.0,0.0,85.0,19.8,39.6,45.4,'Direct Website',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (113,'2026-02-13',75,1,3,24.5,73.5,'FEB15',15.0,11.03,62.48,10.35,31.05,31.43,'Email',2,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (114,'2026-02-16',76,8,2,48.3,96.6,'FEB15',15.0,14.49,82.11,22.4,44.8,37.31,'Email',2,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (115,'2026-02-19',77,3,3,28.4,85.2,NULL,0.0,0.0,85.2,11.85,35.55,49.65,'TikTok',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (116,'2026-02-22',78,10,2,34.6,69.2,NULL,0.0,0.0,69.2,15.3,30.6,38.6,'TikTok',NULL,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (117,'2026-02-25',79,5,3,36.9,110.7,NULL,0.0,0.0,110.7,16.45,49.35,61.35,'Instagram',NULL,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (118,'2026-02-03',80,12,2,21.9,43.8,'FEB15',15.0,6.57,37.23,8.75,17.5,19.73,'Email',2,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (119,'2026-02-06',81,7,3,26.8,80.4,'FEB15',15.0,12.06,68.34,10.75,32.25,36.09,'Email',2,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (120,'2026-02-09',82,2,2,32.75,65.5,NULL,0.0,0.0,65.5,14.6,29.2,36.3,'TikTok',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (121,'2026-02-12',83,9,3,22.9,68.7,NULL,0.0,0.0,68.7,9.15,27.45,41.25,'TikTok',NULL,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (122,'2026-02-15',84,4,2,19.6,39.2,NULL,0.0,0.0,39.2,8.25,16.5,22.7,'Instagram',NULL,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (123,'2026-02-18',85,11,3,12.8,38.4,NULL,0.0,0.0,38.4,4.65,13.95,24.45,'Direct Website',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (124,'2026-02-21',86,6,2,42.5,85.0,'FEB15',15.0,12.75,72.25,19.8,39.6,32.65,'Email',2,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (125,'2026-02-24',87,1,3,24.5,73.5,'FEB15',15.0,11.03,62.48,10.35,31.05,31.43,'Email',2,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (126,'2026-02-02',88,8,2,48.3,96.6,NULL,0.0,0.0,96.6,22.4,44.8,51.8,'TikTok',NULL,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (127,'2026-02-05',89,3,3,28.4,85.2,NULL,0.0,0.0,85.2,11.85,35.55,49.65,'Instagram',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (128,'2026-02-08',28,10,2,34.6,69.2,NULL,0.0,0.0,69.2,15.3,30.6,38.6,'Direct Website',NULL,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (129,'2026-02-11',35,5,3,36.9,110.7,'FEB15',15.0,16.6,94.09,16.45,49.35,44.74,'Email',2,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (130,'2026-02-14',42,12,2,21.9,43.8,'FEB15',15.0,6.57,37.23,8.75,17.5,19.73,'Email',2,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (131,'2026-02-17',49,7,3,26.8,80.4,NULL,0.0,0.0,80.4,10.75,32.25,48.15,'TikTok',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (132,'2026-02-20',56,2,2,32.75,65.5,NULL,0.0,0.0,65.5,14.6,29.2,36.3,'TikTok',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (133,'2026-02-23',63,9,3,22.9,68.7,NULL,0.0,0.0,68.7,9.15,27.45,41.25,'Instagram',NULL,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (134,'2026-02-01',70,4,2,19.6,39.2,'FEB15',15.0,5.88,33.32,8.25,16.5,16.82,'Email',2,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (135,'2026-02-04',77,11,3,12.8,38.4,'FEB15',15.0,5.76,32.64,4.65,13.95,18.69,'Email',2,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (136,'2026-02-07',84,6,2,42.5,85.0,NULL,0.0,0.0,85.0,19.8,39.6,45.4,'TikTok',NULL,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (137,'2026-02-10',23,1,3,24.5,73.5,NULL,0.0,0.0,73.5,10.35,31.05,42.45,'TikTok',NULL,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (138,'2026-02-13',30,8,2,48.3,96.6,NULL,0.0,0.0,96.6,22.4,44.8,51.8,'Instagram',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (139,'2026-02-16',37,3,3,28.4,85.2,NULL,0.0,0.0,85.2,11.85,35.55,49.65,'Direct Website',NULL,'Completed','PayPal','Liverpool');
INSERT INTO "Sales_Data" VALUES (140,'2026-02-19',44,10,2,34.6,69.2,'FEB15',15.0,10.38,58.82,15.3,30.6,28.22,'Email',2,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (141,'2026-02-22',51,5,3,36.9,110.7,'FEB15',15.0,16.6,94.09,16.45,49.35,44.74,'Email',2,'Completed','Credit Card','Leeds');
INSERT INTO "Sales_Data" VALUES (142,'2026-02-25',58,12,2,21.9,43.8,NULL,0.0,0.0,43.8,8.75,17.5,26.3,'TikTok',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (143,'2026-02-03',65,7,3,26.8,80.4,NULL,0.0,0.0,80.4,10.75,32.25,48.15,'Instagram',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (144,'2026-02-06',72,2,2,32.75,65.5,NULL,0.0,0.0,65.5,14.6,29.2,36.3,'Direct Website',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (145,'2026-02-09',79,9,3,22.9,68.7,'FEB15',15.0,10.3,58.39,9.15,27.45,30.94,'Email',2,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (146,'2026-02-12',86,4,2,19.6,39.2,'FEB15',15.0,5.88,33.32,8.25,16.5,16.82,'Email',2,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (147,'2026-02-15',25,11,3,12.8,38.4,NULL,0.0,0.0,38.4,4.65,13.95,24.45,'TikTok',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (148,'2026-02-18',32,6,2,42.5,85.0,NULL,0.0,0.0,85.0,19.8,39.6,45.4,'TikTok',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (149,'2026-02-21',39,1,3,24.5,73.5,NULL,0.0,0.0,73.5,10.35,31.05,42.45,'Instagram',NULL,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (150,'2026-02-24',46,8,2,48.3,96.6,NULL,0.0,0.0,96.6,22.4,44.8,51.8,'Direct Website',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (151,'2026-03-04',12,5,2,36.9,73.8,'MAR20',20.0,14.76,59.04,16.45,32.9,26.14,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (152,'2026-03-07',13,12,3,21.9,65.7,'MAR20',20.0,13.14,52.56,8.75,26.25,26.31,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (153,'2026-03-10',14,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'TikTok',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (154,'2026-03-13',15,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'TikTok',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (155,'2026-03-16',16,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'Instagram',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (156,'2026-03-19',17,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'Instagram',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (157,'2026-03-22',18,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'Direct Website',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (158,'2026-03-25',19,6,3,42.5,127.5,'MAR20',20.0,25.5,102.0,19.8,59.4,42.6,'Email',3,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (159,'2026-03-03',20,1,2,24.5,49.0,'MAR20',20.0,9.8,39.2,10.35,20.7,18.5,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (160,'2026-03-06',21,8,3,48.3,144.9,'MAR20',20.0,28.98,115.92,22.4,67.2,48.72,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (161,'2026-03-09',22,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'TikTok',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (162,'2026-03-12',23,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'TikTok',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (163,'2026-03-15',24,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'Instagram',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (164,'2026-03-18',25,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'Instagram',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (165,'2026-03-21',26,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'Direct Website',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (166,'2026-03-24',27,2,3,32.75,98.25,'MAR20',20.0,19.65,78.6,14.6,43.8,34.8,'Email',3,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (167,'2026-03-02',28,9,2,22.9,45.8,'MAR20',20.0,9.16,36.64,9.15,18.3,18.34,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (168,'2026-03-05',29,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'TikTok',NULL,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (169,'2026-03-08',30,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'TikTok',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (170,'2026-03-11',48,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'TikTok',NULL,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (171,'2026-03-14',49,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'Instagram',NULL,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (172,'2026-03-17',50,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'Direct Website',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (173,'2026-03-20',51,3,2,28.4,56.8,'MAR20',20.0,11.36,45.44,11.85,23.7,21.74,'Email',3,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (174,'2026-03-23',52,10,3,34.6,103.8,'MAR20',20.0,20.76,83.04,15.3,45.9,37.14,'Email',3,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (175,'2026-03-01',53,5,2,36.9,73.8,'MAR20',20.0,14.76,59.04,16.45,32.9,26.14,'Email',3,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (176,'2026-03-04',54,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'TikTok',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (177,'2026-03-07',55,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'TikTok',NULL,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (178,'2026-03-10',56,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'Instagram',NULL,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (179,'2026-03-13',57,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'Instagram',NULL,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (180,'2026-03-16',58,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'Direct Website',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (181,'2026-03-19',59,11,2,12.8,25.6,'MAR20',20.0,5.12,20.48,4.65,9.3,11.18,'Email',3,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (182,'2026-03-22',60,6,3,42.5,127.5,'MAR20',20.0,25.5,102.0,19.8,59.4,42.6,'Email',3,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (183,'2026-03-25',61,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'TikTok',NULL,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (184,'2026-03-03',62,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'TikTok',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (185,'2026-03-06',63,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'TikTok',NULL,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (186,'2026-03-09',64,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'Instagram',NULL,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (187,'2026-03-12',65,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'Direct Website',NULL,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (188,'2026-03-15',66,12,3,21.9,65.7,'MAR20',20.0,13.14,52.56,8.75,26.25,26.31,'Email',3,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (189,'2026-03-18',67,7,2,26.8,53.6,'MAR20',20.0,10.72,42.88,10.75,21.5,21.38,'Email',3,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (190,'2026-03-21',68,2,3,32.75,98.25,'MAR20',20.0,19.65,78.6,14.6,43.8,34.8,'Email',3,'Completed','PayPal','Bristol');
INSERT INTO "Sales_Data" VALUES (191,'2026-03-24',69,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'TikTok',NULL,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (192,'2026-03-02',70,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'TikTok',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (193,'2026-03-05',90,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'Instagram',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (194,'2026-03-08',91,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'Instagram',NULL,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (195,'2026-03-11',92,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'Direct Website',NULL,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (196,'2026-03-14',93,8,3,48.3,144.9,'MAR20',20.0,28.98,115.92,22.4,67.2,48.72,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (197,'2026-03-17',94,3,2,28.4,56.8,'MAR20',20.0,11.36,45.44,11.85,23.7,21.74,'Email',3,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (198,'2026-03-20',95,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'TikTok',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (199,'2026-03-23',96,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'TikTok',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (200,'2026-03-01',97,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'TikTok',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (201,'2026-03-04',98,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'Instagram',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (202,'2026-03-07',99,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'Direct Website',NULL,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (203,'2026-03-10',100,9,2,22.9,45.8,'MAR20',20.0,9.16,36.64,9.15,18.3,18.34,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (204,'2026-03-13',101,4,3,19.6,58.8,'MAR20',20.0,11.76,47.04,8.25,24.75,22.29,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (205,'2026-03-16',102,11,2,12.8,25.6,'MAR20',20.0,5.12,20.48,4.65,9.3,11.18,'Email',3,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (206,'2026-03-19',103,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'TikTok',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (207,'2026-03-22',104,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'TikTok',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (208,'2026-03-25',105,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'Instagram',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (209,'2026-03-03',106,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'Instagram',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (210,'2026-03-06',107,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'Direct Website',NULL,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (211,'2026-03-09',108,5,2,36.9,73.8,'MAR20',20.0,14.76,59.04,16.45,32.9,26.14,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (212,'2026-03-12',109,12,3,21.9,65.7,'MAR20',20.0,13.14,52.56,8.75,26.25,26.31,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (213,'2026-03-15',110,7,2,26.8,53.6,'MAR20',20.0,10.72,42.88,10.75,21.5,21.38,'Email',3,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (214,'2026-03-18',111,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'TikTok',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (215,'2026-03-21',112,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'TikTok',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (216,'2026-03-24',113,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'Instagram',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (217,'2026-03-02',114,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'Direct Website',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (218,'2026-03-05',115,6,3,42.5,127.5,'MAR20',20.0,25.5,102.0,19.8,59.4,42.6,'Email',3,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (219,'2026-03-08',116,1,2,24.5,49.0,'MAR20',20.0,9.8,39.2,10.35,20.7,18.5,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (220,'2026-03-11',117,8,3,48.3,144.9,'MAR20',20.0,28.98,115.92,22.4,67.2,48.72,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (221,'2026-03-14',118,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'TikTok',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (222,'2026-03-17',119,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'TikTok',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (223,'2026-03-20',120,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'Instagram',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (224,'2026-03-23',121,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'Instagram',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (225,'2026-03-01',122,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'Direct Website',NULL,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (226,'2026-03-04',123,2,3,32.75,98.25,'MAR20',20.0,19.65,78.6,14.6,43.8,34.8,'Email',3,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (227,'2026-03-07',124,9,2,22.9,45.8,'MAR20',20.0,9.16,36.64,9.15,18.3,18.34,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (228,'2026-03-10',125,4,3,19.6,58.8,'MAR20',20.0,11.76,47.04,8.25,24.75,22.29,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (229,'2026-03-13',126,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'TikTok',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (230,'2026-03-16',127,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'TikTok',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (231,'2026-03-19',128,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'Instagram',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (232,'2026-03-22',129,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'Direct Website',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (233,'2026-03-25',130,3,2,28.4,56.8,'MAR20',20.0,11.36,45.44,11.85,23.7,21.74,'Email',3,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (234,'2026-03-03',131,10,3,34.6,103.8,'MAR20',20.0,20.76,83.04,15.3,45.9,37.14,'Email',3,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (235,'2026-03-06',132,5,2,36.9,73.8,'MAR20',20.0,14.76,59.04,16.45,32.9,26.14,'Email',3,'Completed','Debit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (236,'2026-03-09',133,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'TikTok',NULL,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (237,'2026-03-12',134,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'TikTok',NULL,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (238,'2026-03-15',135,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'Instagram',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (239,'2026-03-18',136,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'Instagram',NULL,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (240,'2026-03-21',137,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'Direct Website',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (241,'2026-03-24',138,11,2,12.8,25.6,'MAR20',20.0,5.12,20.48,4.65,9.3,11.18,'Email',3,'Completed','Apple Pay','Birmingham');
INSERT INTO "Sales_Data" VALUES (242,'2026-03-02',18,6,3,42.5,127.5,'MAR20',20.0,25.5,102.0,19.8,59.4,42.6,'Email',3,'Completed','PayPal','Birmingham');
INSERT INTO "Sales_Data" VALUES (243,'2026-03-05',25,1,2,24.5,49.0,'MAR20',20.0,9.8,39.2,10.35,20.7,18.5,'Email',3,'Completed','Debit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (244,'2026-03-08',49,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'TikTok',NULL,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (245,'2026-03-11',56,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'TikTok',NULL,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (246,'2026-03-14',63,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'Instagram',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (247,'2026-03-17',70,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'Direct Website',NULL,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (248,'2026-03-20',96,12,3,21.9,65.7,'MAR20',20.0,13.14,52.56,8.75,26.25,26.31,'Email',3,'Completed','Credit Card','London');
INSERT INTO "Sales_Data" VALUES (249,'2026-03-23',103,7,2,26.8,53.6,'MAR20',20.0,10.72,42.88,10.75,21.5,21.38,'Email',3,'Completed','Apple Pay','Glasgow');
INSERT INTO "Sales_Data" VALUES (250,'2026-03-01',110,2,3,32.75,98.25,'MAR20',20.0,19.65,78.6,14.6,43.8,34.8,'Email',3,'Completed','PayPal','Nottingham');
INSERT INTO "Sales_Data" VALUES (251,'2026-03-04',117,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'TikTok',NULL,'Completed','Debit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (252,'2026-03-07',124,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'TikTok',NULL,'Completed','Credit Card','Bristol');
INSERT INTO "Sales_Data" VALUES (253,'2026-03-10',131,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'Instagram',NULL,'Completed','Apple Pay','Leeds');
INSERT INTO "Sales_Data" VALUES (254,'2026-03-13',138,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'Instagram',NULL,'Completed','PayPal','Birmingham');
INSERT INTO "Sales_Data" VALUES (255,'2026-03-16',18,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'Direct Website',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (256,'2026-03-19',25,8,3,48.3,144.9,'MAR20',20.0,28.98,115.92,22.4,67.2,48.72,'Email',3,'Completed','Credit Card','Manchester');
INSERT INTO "Sales_Data" VALUES (257,'2026-03-22',49,3,2,28.4,56.8,'MAR20',20.0,11.36,45.44,11.85,23.7,21.74,'Email',3,'Completed','Apple Pay','Manchester');
INSERT INTO "Sales_Data" VALUES (258,'2026-03-25',56,10,3,34.6,103.8,'MAR20',20.0,20.76,83.04,15.3,45.9,37.14,'Email',3,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (259,'2026-03-03',63,5,2,36.9,73.8,NULL,0.0,0.0,73.8,16.45,32.9,40.9,'TikTok',NULL,'Completed','Debit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (260,'2026-03-06',70,12,3,21.9,65.7,NULL,0.0,0.0,65.7,8.75,26.25,39.45,'TikTok',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (261,'2026-03-09',96,7,2,26.8,53.6,NULL,0.0,0.0,53.6,10.75,21.5,32.1,'Instagram',NULL,'Completed','Apple Pay','London');
INSERT INTO "Sales_Data" VALUES (262,'2026-03-12',103,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'Direct Website',NULL,'Completed','PayPal','Glasgow');
INSERT INTO "Sales_Data" VALUES (263,'2026-03-15',110,9,2,22.9,45.8,'MAR20',20.0,9.16,36.64,9.15,18.3,18.34,'Email',3,'Completed','Debit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (264,'2026-03-18',117,4,3,19.6,58.8,'MAR20',20.0,11.76,47.04,8.25,24.75,22.29,'Email',3,'Completed','Credit Card','Liverpool');
INSERT INTO "Sales_Data" VALUES (265,'2026-03-21',124,11,2,12.8,25.6,'MAR20',20.0,5.12,20.48,4.65,9.3,11.18,'Email',3,'Completed','Apple Pay','Bristol');
INSERT INTO "Sales_Data" VALUES (266,'2026-03-24',131,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'TikTok',NULL,'Completed','PayPal','Leeds');
INSERT INTO "Sales_Data" VALUES (267,'2026-03-02',138,1,2,24.5,49.0,NULL,0.0,0.0,49.0,10.35,20.7,28.3,'TikTok',NULL,'Completed','Debit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (268,'2026-03-05',18,8,3,48.3,144.9,NULL,0.0,0.0,144.9,22.4,67.2,77.7,'Instagram',NULL,'Completed','Credit Card','Birmingham');
INSERT INTO "Sales_Data" VALUES (269,'2026-03-08',25,3,2,28.4,56.8,NULL,0.0,0.0,56.8,11.85,23.7,33.1,'Instagram',NULL,'Completed','Apple Pay','Manchester');
INSERT INTO "Sales_Data" VALUES (270,'2026-03-11',49,10,3,34.6,103.8,NULL,0.0,0.0,103.8,15.3,45.9,57.9,'Direct Website',NULL,'Completed','PayPal','Manchester');
INSERT INTO "Sales_Data" VALUES (271,'2026-03-14',56,5,2,36.9,73.8,'MAR20',20.0,14.76,59.04,16.45,32.9,26.14,'Email',3,'Completed','Debit Card','London');
INSERT INTO "Sales_Data" VALUES (272,'2026-03-17',63,12,3,21.9,65.7,'MAR20',20.0,13.14,52.56,8.75,26.25,26.31,'Email',3,'Completed','Credit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (273,'2026-03-20',70,7,2,26.8,53.6,'MAR20',20.0,10.72,42.88,10.75,21.5,21.38,'Email',3,'Completed','Apple Pay','Nottingham');
INSERT INTO "Sales_Data" VALUES (274,'2026-03-23',96,2,3,32.75,98.25,NULL,0.0,0.0,98.25,14.6,43.8,54.45,'TikTok',NULL,'Completed','PayPal','London');
INSERT INTO "Sales_Data" VALUES (275,'2026-03-01',103,9,2,22.9,45.8,NULL,0.0,0.0,45.8,9.15,18.3,27.5,'TikTok',NULL,'Completed','Debit Card','Glasgow');
INSERT INTO "Sales_Data" VALUES (276,'2026-03-04',110,4,3,19.6,58.8,NULL,0.0,0.0,58.8,8.25,24.75,34.05,'Instagram',NULL,'Completed','Credit Card','Nottingham');
INSERT INTO "Sales_Data" VALUES (277,'2026-03-07',117,11,2,12.8,25.6,NULL,0.0,0.0,25.6,4.65,9.3,16.3,'Instagram',NULL,'Completed','Apple Pay','Liverpool');
INSERT INTO "Sales_Data" VALUES (278,'2026-03-10',124,6,3,42.5,127.5,NULL,0.0,0.0,127.5,19.8,59.4,68.1,'Direct Website',NULL,'Completed','PayPal','Bristol');
INSERT INTO "Website_Analytics" VALUES (1,'2026-01-01','Email',1240,186,108,1038);
INSERT INTO "Website_Analytics" VALUES (2,'2026-01-01','TikTok',2180,261,142,1895);
INSERT INTO "Website_Analytics" VALUES (3,'2026-01-01','Instagram',1560,187,101,1367);
INSERT INTO "Website_Analytics" VALUES (4,'2026-01-01','Direct Website',980,118,68,861);
INSERT INTO "Website_Analytics" VALUES (5,'2026-02-01','Email',1480,237,148,1224);
INSERT INTO "Website_Analytics" VALUES (6,'2026-02-01','TikTok',2460,295,172,2119);
INSERT INTO "Website_Analytics" VALUES (7,'2026-02-01','Instagram',1830,238,137,1581);
INSERT INTO "Website_Analytics" VALUES (8,'2026-02-01','Direct Website',1160,151,89,1002);
INSERT INTO "Website_Analytics" VALUES (9,'2026-03-01','Email',1870,337,221,1516);
INSERT INTO "Website_Analytics" VALUES (10,'2026-03-01','TikTok',2910,378,218,2386);
INSERT INTO "Website_Analytics" VALUES (11,'2026-03-01','Instagram',2240,314,188,1850);
INSERT INTO "Website_Analytics" VALUES (12,'2026-03-01','Direct Website',1430,200,121,1180);
CREATE VIEW Campaign_Performance AS

WITH CampaignSales AS (
    SELECT
        Campaign_ID,
        COUNT(*) AS Campaign_Orders,
        COUNT(DISTINCT Customer_ID) AS Customers_Purchased,
        SUM(Gross_Sales) AS Gross_Revenue,
        SUM(Discount_Amount) AS Discounts,
        SUM(Net_Sales) AS Net_Revenue
    FROM Sales_Data
    WHERE Campaign_ID IS NOT NULL
    GROUP BY Campaign_ID
)

SELECT
    c.Campaign_ID,
    c.Campaign_Name,
    strftime('%Y-%m', c.Campaign_Date) AS Campaign_Month,
    c.Discount_Code,
    c.Discount_Percentage,
    c.Emails_Sent,
    c.Emails_Delivered,
    c.Opens,
    c.Clicks,
    c.Unsubscribes,

    COALESCE(s.Campaign_Orders, 0) AS Campaign_Orders,
    COALESCE(s.Customers_Purchased, 0) AS Customers_Purchased,

    ROUND(COALESCE(s.Gross_Revenue, 0), 2) AS Gross_Revenue,
    ROUND(COALESCE(s.Discounts, 0), 2) AS Discounts,
    ROUND(COALESCE(s.Net_Revenue, 0), 2) AS Net_Revenue,

    ROUND(
        100.0 * c.Opens / NULLIF(c.Emails_Delivered, 0), 2
    ) AS Open_Rate_Percent,

    ROUND(
        100.0 * c.Clicks / NULLIF(c.Emails_Delivered, 0), 2
    ) AS Click_Rate_Percent,

    ROUND(
        100.0 * c.Clicks / NULLIF(c.Opens, 0), 2
    ) AS Click_To_Open_Percent,

    ROUND(
        100.0 * COALESCE(s.Campaign_Orders, 0)
        / NULLIF(c.Clicks, 0), 2
    ) AS Orders_Per_Click_Percent

FROM Campaign_Data c
LEFT JOIN CampaignSales s
    ON c.Campaign_ID = s.Campaign_ID;
CREATE VIEW Channel_Performance AS

WITH Sales AS (
    SELECT
        strftime('%Y-%m', Order_Date) AS Month,
        Purchase_Source AS Marketing_Channel,
        COUNT(*) AS Total_Orders,
        COUNT(DISTINCT Customer_ID) AS Unique_Customers,
        SUM(Gross_Sales) AS Gross_Revenue,
        SUM(Discount_Amount) AS Discounts,
        SUM(Net_Sales) AS Net_Revenue,
        SUM(Total_Cost) AS Product_Costs
    FROM Sales_Data
    GROUP BY
        strftime('%Y-%m', Order_Date),
        Purchase_Source
),

Spend AS (
    SELECT
        strftime('%Y-%m', Expense_Date) AS Month,
        Marketing_Channel,
        SUM(Amount) AS Marketing_Spend
    FROM Business_Expenses
    WHERE Expense_Category = 'Marketing'
    GROUP BY
        strftime('%Y-%m', Expense_Date),
        Marketing_Channel
)

SELECT
    s.Month,
    s.Marketing_Channel,
    s.Total_Orders,
    s.Unique_Customers,
    ROUND(s.Gross_Revenue, 2) AS Gross_Revenue,
    ROUND(s.Discounts, 2) AS Discounts,
    ROUND(s.Net_Revenue, 2) AS Net_Revenue,
    ROUND(s.Product_Costs, 2) AS Product_Costs,
    ROUND(s.Net_Revenue - s.Product_Costs, 2) AS Gross_Profit,
    ROUND(COALESCE(sp.Marketing_Spend, 0), 2) AS Marketing_Spend,
    ROUND(
        s.Net_Revenue / NULLIF(s.Total_Orders, 0), 2
    ) AS Average_Order_Value,
    ROUND(
        s.Net_Revenue / NULLIF(sp.Marketing_Spend, 0), 2
    ) AS Revenue_Per_Pound_Spent

FROM Sales s
LEFT JOIN Spend sp
    ON s.Month = sp.Month
    AND s.Marketing_Channel = sp.Marketing_Channel;
CREATE VIEW Customer_Performance AS

SELECT
    c.Customer_ID,
    c.Customer_Name,
    c.Customer_Type,
    c.Age_Group,
    c.Location,
    c.Signup_Source,
    c.First_Purchase_Date,

    COUNT(s.Order_ID) AS Total_Orders,

    COUNT(DISTINCT strftime('%Y-%m', s.Order_Date))
        AS Active_Months,

    ROUND(SUM(s.Net_Sales), 2) AS Total_Spend,

    ROUND(
        SUM(s.Net_Sales) / NULLIF(COUNT(s.Order_ID), 0),
        2
    ) AS Average_Order_Value,

    MIN(s.Order_Date) AS First_Order_In_Dataset,
    MAX(s.Order_Date) AS Most_Recent_Order,

    CASE
        WHEN COUNT(s.Order_ID) > 1 THEN 'Repeat Customer'
        WHEN COUNT(s.Order_ID) = 1 THEN 'One-Time Customer'
        ELSE 'No Orders'
    END AS Purchase_Behaviour

FROM Customer_Data c
LEFT JOIN Sales_Data s
    ON c.Customer_ID = s.Customer_ID

GROUP BY
    c.Customer_ID,
    c.Customer_Name,
    c.Customer_Type,
    c.Age_Group,
    c.Location,
    c.Signup_Source,
    c.First_Purchase_Date;
CREATE VIEW Monthly_Customer_Activity AS

WITH MonthlyCustomers AS (
    SELECT DISTINCT
        strftime('%Y-%m', Order_Date) AS Month,
        Customer_ID
    FROM Sales_Data
),

CustomerHistory AS (
    SELECT
        m.Month,
        m.Customer_ID,

        CASE
            WHEN EXISTS (
                SELECT 1
                FROM Sales_Data previous
                WHERE previous.Customer_ID = m.Customer_ID
                AND previous.Order_Date < m.Month || '-01'
            )
            THEN 'Returning'
            ELSE 'New'
        END AS Monthly_Customer_Type

    FROM MonthlyCustomers m
)

SELECT
    Month,

    COUNT(DISTINCT Customer_ID) AS Active_Customers,

    COUNT(DISTINCT CASE
        WHEN Monthly_Customer_Type = 'New'
        THEN Customer_ID
    END) AS New_Customers,

    COUNT(DISTINCT CASE
        WHEN Monthly_Customer_Type = 'Returning'
        THEN Customer_ID
    END) AS Returning_Customers

FROM CustomerHistory
GROUP BY Month;
CREATE VIEW Monthly_Financial_Summary AS

WITH Sales AS (
    SELECT
        strftime('%Y-%m', Order_Date) AS Month,
        SUM(Gross_Sales) AS Gross_Revenue,
        SUM(Discount_Amount) AS Discounts,
        SUM(Net_Sales) AS Net_Revenue,
        SUM(Total_Cost) AS Product_Costs
    FROM Sales_Data
    GROUP BY strftime('%Y-%m', Order_Date)
),

Returns AS (
    SELECT
        strftime('%Y-%m', Return_Date) AS Month,
        SUM(Refund_Amount) AS Refunds
    FROM Returns_Data
    GROUP BY strftime('%Y-%m', Return_Date)
),

Expenses AS (
    SELECT
        strftime('%Y-%m', Expense_Date) AS Month,

        SUM(CASE
            WHEN Expense_Category = 'Marketing'
            THEN Amount ELSE 0
        END) AS Marketing_Expenses,

        SUM(CASE
            WHEN Expense_Category = 'Other Operating Costs'
            THEN Amount ELSE 0
        END) AS Other_Expenses

    FROM Business_Expenses
    GROUP BY strftime('%Y-%m', Expense_Date)
)

SELECT
    s.Month,
    ROUND(s.Gross_Revenue, 2) AS Gross_Revenue,
    ROUND(s.Discounts, 2) AS Discounts,
    ROUND(s.Net_Revenue, 2) AS Net_Revenue,
    ROUND(COALESCE(r.Refunds, 0), 2) AS Refunds,

    ROUND(
        s.Net_Revenue - COALESCE(r.Refunds, 0),
        2
    ) AS Revenue_After_Refunds,

    ROUND(s.Product_Costs, 2) AS Product_Costs,

    ROUND(
        s.Net_Revenue - COALESCE(r.Refunds, 0)
        - s.Product_Costs,
        2
    ) AS Gross_Profit,

    ROUND(COALESCE(e.Marketing_Expenses, 0), 2)
        AS Marketing_Expenses,

    ROUND(COALESCE(e.Other_Expenses, 0), 2)
        AS Other_Expenses,

    ROUND(
        s.Net_Revenue - COALESCE(r.Refunds, 0)
        - s.Product_Costs
        - COALESCE(e.Marketing_Expenses, 0)
        - COALESCE(e.Other_Expenses, 0),
        2
    ) AS Net_Profit

FROM Sales s
LEFT JOIN Returns r ON s.Month = r.Month
LEFT JOIN Expenses e ON s.Month = e.Month;
CREATE VIEW Product_Performance AS

SELECT
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Material,
    p.Sustainability_Feature,

    SUM(s.Quantity) AS Units_Sold,
    COUNT(DISTINCT s.Order_ID) AS Number_of_Orders,

    ROUND(SUM(s.Gross_Sales), 2) AS Gross_Revenue,
    ROUND(SUM(s.Discount_Amount), 2) AS Discounts,
    ROUND(SUM(s.Net_Sales), 2) AS Net_Revenue,
    ROUND(SUM(s.Total_Cost), 2) AS Product_Costs,
    ROUND(SUM(s.Gross_Profit), 2) AS Gross_Profit,

    p.Stock_Quantity AS Recorded_Stock

FROM Product_Data p
LEFT JOIN Sales_Data s
    ON p.Product_ID = s.Product_ID

GROUP BY
    p.Product_ID,
    p.Product_Name,
    p.Category,
    p.Material,
    p.Sustainability_Feature,
    p.Stock_Quantity;
CREATE VIEW Website_Performance AS

SELECT
    strftime('%Y-%m', Analytics_Date) AS Month,
    Traffic_Source,

    SUM(Website_Sessions) AS Sessions,
    SUM(Website_Visitors) AS Visitors,
    SUM(Add_To_Cart) AS Add_To_Cart,
    SUM(Checkout_Started) AS Checkout_Started,

    ROUND(
        100.0 * SUM(Add_To_Cart)
        / NULLIF(SUM(Website_Sessions), 0),
        2
    ) AS Add_To_Cart_Rate,

    ROUND(
        100.0 * SUM(Checkout_Started)
        / NULLIF(SUM(Website_Sessions), 0),
        2
    ) AS Checkout_Rate

FROM Website_Analytics

GROUP BY
    strftime('%Y-%m', Analytics_Date),
    Traffic_Source;
COMMIT;
