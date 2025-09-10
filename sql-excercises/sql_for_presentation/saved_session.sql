

show variables like '%scheduler%';

show processlist;

use sql_invoicing;

delimiter %%
drop event if exists yearly_delete_old_audit_rows;
create event yearly_delete_old_audit_rows on schedule
    every '1' YEAR
        starts '2019-01-01 00:00:00'
        ends '2029-01-01 00:00:00'
    enable
    do
    begin
		delete from payments_audit
        where action_date < now() - INTERVAL 1 year;
end %%
delimiter ;

select * from information_schema.EVENTS;

CALL sql_store.checkCredit(15555);

use sql_store;
select *,CustomerLevel(customers.points) as CustomerLevel from customers;

use sd21w;

select * from information_schema.ROUTINES where ROUTINE_NAME = 'InsertCalendar';

select * from information_schema.ROUTINES where ROUTINE_NAME = 'get_customer_level';

select TRIGGER_NAME,TRIGGER_SCHEMA,EVENT_OBJECT_TABLE from information_schema.TRIGGERS;

call sd21w.LoopDemo();

call sd21w.doiterate(10);

delete from calendars;

CALL sd21w.LoadCalendars('2020-01-01',90);

use sd21w;
delete from supplierproducts;

CALL sd21w.InsertSupplierProduct(1,2);


set @orderStatusId = 1;
call sql_store.GetOrderCountByStatus(@orderStatusId, @total);
select @total, (select name from order_statuses where order_status_id=1) as status;


show procedure status like '%Order%';

show procedure status where db = 'sql_invoicing';

use swc3_springboot;
call GetCustomers_Pager(3, 5, "customer_id", "ASC");