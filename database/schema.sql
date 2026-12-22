create database ecommerceproducts
create table  products(
                          code serial not null primary key,
                          name varchar(100) not null,
                          unit_price decimal(16,2) not null
);
create database ecommerceorders
create table orders(
                       code serial not null primary key,
                       client_code bigint not null,
                       order_date timestamp not null default now(),
                       payment_key text,
                       observations text,
                       status varchar(20) check(status in ('REQUESTED', 'PAYED', 'SENT', 'PAYMENT_ERROR', 'PREPARING_TO_SEND')),
                       total decimal(16,2),
                       track_code varchar(255),
                       url_nf text
)

create table order_item(
                           code serial not null primary key,
                           code_order bigint not null references orders (code),
                           code_product bigint not null,
                           quantity int not null,
                           unit_price decimal(16,2) not null
);

create database ecommerceclients
create table clients(
                        code serial not null primary key,
                        name varchar(150) not null,
                        cpf varchar(11) not null,
                        street varchar(100),
                        house_number varchar(10),
                        district varchar(100),
                        email varchar(150),
                        phone varchar(20)

);

