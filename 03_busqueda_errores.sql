-- Buscar detalles del pago que falló para el reporte técnico
select * from public. "CybersourcePayment"
where status = 'ERROR';