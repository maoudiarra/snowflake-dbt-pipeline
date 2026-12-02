-------------- Script SQL --------------
-- Create database 
CREATE DATABASE icommerce;
USE DATABASE icommerce;

CREATE SCHEMA bronze;
USE SCHEMA bronze;

-- Create table : category
DROP TABLE IF EXISTS bronze.category;
CREATE TABLE bronze.category
(
    cd_category VARCHAR(10), 
    lib_category VARCHAR(100) 
);


-- Create table : sub_category
DROP TABLE IF EXISTS bronze.sub_category;
CREATE TABLE bronze.sub_category
(
    cd_subcategory      VARCHAR(10),
    lib_subcategory     VARCHAR(100), 
    cd_category         VARCHAR(10) 
);


-- Create table : type_customer
DROP TABLE IF EXISTS bronze.type_customer;
CREATE TABLE bronze.type_customer
(
    cd_type_customer      VARCHAR(10),
    lib_type_customer     VARCHAR(100)
);


-- Create table : product
DROP TABLE IF EXISTS bronze.product;
CREATE TABLE bronze.product
(
    cd_product      VARCHAR(20),
    lib_product     VARCHAR(200),
    price_product   VARCHAR(20),
    cd_subcategory  VARCHAR(10)
);


-- Create table : customer
DROP TABLE IF EXISTS bronze.customer;
CREATE TABLE bronze.customer
(
    customer_id         VARCHAR(15),
    last_name           VARCHAR(100),
    first_name          VARCHAR(100),
    address             VARCHAR(100),
    postal_code         VARCHAR(100),
    city                VARCHAR(100),
    country             VARCHAR(100),
    cd_type_customer    VARCHAR(10)
);


-- Create table : sale
DROP TABLE IF EXISTS bronze.sale;
CREATE TABLE bronze.sale
(
    sale_id         VARCHAR(30),
    dt_sale         VARCHAR(20),
    customer_id     VARCHAR(15)
);



-- Create table : detail_sale
DROP TABLE IF EXISTS bronze.detail_sale;
CREATE TABLE bronze.detail_sale
(
    sale_id         VARCHAR(30),
    cd_product      VARCHAR(20),
    quantity_sold   VARCHAR(20),
    sale_price      VARCHAR(20)
);


SELECT * FROM bronze.category;
select * from bronze.sub_category;
select * from bronze.type_customer;
select * from bronze.product;
select * from bronze.customer;
select * from bronze.sale;
select * from bronze.detail_sale;
