67543210008-8 ณัฐพงศ์ จินะปัญญา
# Lab10-WebAPI

โปรเจ็กต์นี้เป็น Web API สำหรับจัดการข้อมูลสินค้า (Products) ด้วย PHP + MySQL บน XAMPP โดยสามารถดู เพิ่ม แก้ไข และลบสินค้าได้ ข้อมูลส่งออกในรูปแบบ JSON

---

## **1. โครงสร้างโฟลเดอร์โปรเจ็กต์**
```
lab10-api/
├── config.php # ตั้งค่าเชื่อมต่อฐานข้อมูล
├── api.php # Web API หลัก
└── lab10_webapi.sql # ไฟล์ฐานข้อมูลพร้อมข้อมูลตัวอย่าง
```

---

## **2. การติดตั้ง**

1. ติดตั้ง XAMPP และเปิด **Apache** และ **MySQL**  
2. นำโฟลเดอร์ `lab10-api` ไปวางที่  C:\xampp\htdocs\
3. นำไฟล์ `lab10_webapi.sql` ไป Import ใน **phpMyAdmin**  
- เปิด http://localhost/phpmyadmin  
- คลิก **Import** → เลือกไฟล์ → กด **Go**  
4. แก้ไขไฟล์ `config.php` หากมีการตั้งค่าฐานข้อมูลแตกต่างจากเดิม

---

## **3. การเรียกใช้งาน API**

### **3.1 ดูสินค้าทั้งหมด**
```
GET http://localhost/lab10-api/api.php
```
- ตัวอย่างภาพผลลัพธ์

![](/Images/all.png)

### **3.2 ดูสินค้ารายการเดียว**
```
GET http://localhost/lab10-api/api.php?id=1
```
- ตัวอย่างภาพผลลัพธ์

![](/Images/select.png)

### **3.3 เพิ่มสินค้า**
```
POST http://localhost/lab10-api/api.php
```
- ตัวอย่างภาพผลลัพธ์

![](/Images/add.png)

### **3.4 แก้ไขสินค้า**
```
PUT http://localhost/lab10-api/api.php?id=1
```
- ตัวอย่างภาพผลลัพธ์

![](/Images/update.png)

### **3.5 ลบสินค้า**
```
DELETE http://localhost/lab10-api/api.php?id=1
```
- ตัวอย่างภาพผลลัพธ์

![](/Images/delete.png)

---

## **4. หมายเหตุ**

API นี้ใช้ PHP + MySQL (XAMPP)

ข้อมูลสินค้าตัวอย่างมีทั้งหมด 20 รายการ