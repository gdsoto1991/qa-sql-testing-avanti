-- Ver los pagos que se están procesando por cada estado
select
	status,
	count (*) as cantidad_total,
	sum (amount) as dinero_total
from public."CybersourcePayment" 
group by status;
