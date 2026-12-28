USE rumah_tangga_finance;
INSERT INTO users(name,username,email,password_hash) VALUES('Demo Keluarga','demo','demo@rumah.local','$2y$12$GO1a5WvjFTj76wV1j9b6u.SivVQt6SZYMQzVI.etdr9mq2fBJDjqy');
SET @demo_user=LAST_INSERT_ID();
INSERT INTO families(name,created_by) VALUES('Keluarga Demo',@demo_user);
SET @demo_family=LAST_INSERT_ID();
INSERT INTO family_members(family_id,user_id,role) VALUES(@demo_family,@demo_user,'admin');
INSERT INTO categories(family_id,type,name,is_default) VALUES
(@demo_family,'income','Gaji suami',1),(@demo_family,'income','Gaji istri',1),(@demo_family,'expense','Listrik',1),(@demo_family,'expense','Air / PDAM',1),(@demo_family,'expense','Internet / WiFi',1),(@demo_family,'expense','Belanja bulanan',1),(@demo_family,'expense','Cicilan kendaraan',1);
INSERT INTO payment_methods(family_id,name) VALUES(@demo_family,'Tunai'),(@demo_family,'Transfer bank'),(@demo_family,'E-wallet'),(@demo_family,'Debit'),(@demo_family,'Kredit');
SET @salary_h=(SELECT id FROM categories WHERE family_id=@demo_family AND name='Gaji suami');
SET @salary_w=(SELECT id FROM categories WHERE family_id=@demo_family AND name='Gaji istri');
SET @electric=(SELECT id FROM categories WHERE family_id=@demo_family AND name='Listrik');
SET @water=(SELECT id FROM categories WHERE family_id=@demo_family AND name='Air / PDAM');
SET @internet=(SELECT id FROM categories WHERE family_id=@demo_family AND name='Internet / WiFi');
SET @groceries=(SELECT id FROM categories WHERE family_id=@demo_family AND name='Belanja bulanan');
SET @vehicle=(SELECT id FROM categories WHERE family_id=@demo_family AND name='Cicilan kendaraan');
INSERT INTO transactions(family_id,user_id,type,category_id,transaction_date,name,amount,status,note) VALUES
(@demo_family,@demo_user,'income',@salary_h,CURDATE(),'Gaji suami',5000000,'confirmed','Data demo'),
(@demo_family,@demo_user,'income',@salary_w,CURDATE(),'Gaji istri',4000000,'confirmed','Data demo'),
(@demo_family,@demo_user,'expense',@electric,CURDATE(),'Listrik',300000,'confirmed','Data demo'),
(@demo_family,@demo_user,'expense',@water,CURDATE(),'PDAM',100000,'confirmed','Data demo'),
(@demo_family,@demo_user,'expense',@internet,CURDATE(),'Internet',350000,'confirmed','Data demo'),
(@demo_family,@demo_user,'expense',@groceries,CURDATE(),'Belanja bulanan',1500000,'confirmed','Data demo'),
(@demo_family,@demo_user,'expense',@vehicle,CURDATE(),'Cicilan kendaraan',1000000,'confirmed','Data demo');
INSERT INTO recurring_templates(family_id,created_by,name,type,category_id,amount,due_day,frequency,start_date,remind_before) VALUES
(@demo_family,@demo_user,'Gaji suami','income',@salary_h,5000000,1,'monthly',CURDATE(),3),
(@demo_family,@demo_user,'Gaji istri','income',@salary_w,4000000,1,'monthly',CURDATE(),3),
(@demo_family,@demo_user,'Listrik','expense',@electric,300000,10,'monthly',CURDATE(),3),
(@demo_family,@demo_user,'PDAM','expense',@water,100000,15,'monthly',CURDATE(),3),
(@demo_family,@demo_user,'Internet','expense',@internet,350000,20,'monthly',CURDATE(),3),
(@demo_family,@demo_user,'Belanja bulanan','expense',@groceries,1500000,1,'monthly',CURDATE(),3),
(@demo_family,@demo_user,'Cicilan kendaraan','expense',@vehicle,1000000,25,'monthly',CURDATE(),3);
