create database LibraryDB
USE LibraryDB
create table Books(
Title varchar(200) not null ,
Author varchar(100) not null ,
ISBN varchar(20) not null unique,
Genre varchar(50) not null,
PublishedYear int not null)

create table Members(
FirstName varchar(50) not null ,
LastName varchar(50) not null ,
Email varchar(100) not null unique,
MembershipDate date  not null,
PhoneNumber varchar(20) not null unique)

insert into Books 
values ('Babaya mektup' , 'Franz Kafka' , 9786052361658 , 'Avtobioqrafik edebiyyat' , 2021)

insert into Books 
values ('Hamlet' , 'William Shakespeare' , 9780140707342 , 'Dram ' , 2025)

insert into Books 
values ('Bahçıvan ve ölüm' , 'Georgi Gospodinov' , 9786053164258 , 'Roman' , 2026)

insert into Books 
values ('Beyaz Zambaklar ülkesinde' , 'Grigori Petrov' , 9786054053702 , 'Roman' , 2024)

insert into Books 
values ('Gece yarısı kütüphanesi' , 'Matt Haig ' , 9786051981833 , 'Roman' , 2023)

insert into Books 
values ('Tek Yalnız Ben Değilim' , 'Jean-Louis Fournier' , 9789750848834 , 'Avtobioqrafik edebiyyat' , 2024)

 
 select * from Books

 insert into Members
 values ( 'Sabina', 'Salmanova' , 'sabina@gmail.com','2020-09-24' , 'dddddddddd')

 select * from Members

 update Members
 Set FirstName= 'Esmer'
 where FirstName='Əsmər'


 select * from Books
 where PublishedYear>2024

 select FirstName+' '+LastName as FullName from Members

 select * from Books
 where PublishedYear>=2021 and PublishedYear<=2024

 select * from Books
 where Title like '%tek%'

 select Genre , Count(*) as BookCount from Books
 Group by Genre

 select * from Members
 Where MembershipDate>= DATEADD (year, -5, Getdate())



