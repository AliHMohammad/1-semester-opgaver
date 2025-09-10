use sql_invoicing;

delimiter $$

drop procedure if exists get_clients_by_state2;

create procedure get_clients_by_state2(state char(2))
	begin
		if state is null then
			select * from clients;
		else
			select * from clients c
            where c.state = state;
        end if;
	end 

$$

delimiter ;