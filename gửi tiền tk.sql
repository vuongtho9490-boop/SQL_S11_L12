create database GuiTienTaiKhoan;
use GuiTienTaikKhoan;
create table accounts(
account_id int primary key auto_increment,
balance decimal(10,2)
);
create table transactions(
transaction_id int primary key auto_increment,
fromAccount_id int not null,
toAccount_id int not null,
amount decimal(10,2),
transaction_date datetime default current_timestamp,
foreign key (fromAccount_id)references accounts(account_id),
foreign key(toAccount_id)references accounts(account_id)
);
insert into accounts(balance) values
(500000.00),
(1200000.00),
(3000000.00),
(750000.00),
(2500000.00),
(100000.00),
(4500000.00),
(900000.00),
(1800000.00),
(6000000.00);
select*from accounts; 
start transaction;
update accounts 
set balance = balance + 1000000 where account_id = 1;
commit;
select*from accounts where account_id = 1;
alter table accounts
add column customer_name varchar(100) after account_id;
update accounts
set customer_name = 'Vo ngoc anh' where account_id = 1;
update accounts
set customer_name = 'Nguyen thi A', balance = 300000.00 where account_id = 2;
delimiter //
create procedure withdraw_money(
in  p_account_id int,
in p_amount decimal(15,2)
)
begin 
declare v_curent_balance decimal (15,2);
start transaction;
update accounts
set balance = balance - p_amount where account_id = p_account_id;
select balance into	v_curent_balance from accounts where account_id = p_account_id;
if v_curent_balance < 0 then
rollback;
select 'số dư không đủ' as message;
else 
commit;
select 'rút tiên thành công' as messaga;
end if ;
end //
delimiter ;
select * from accounts;



