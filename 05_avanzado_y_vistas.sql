-- Crear una vista para acceso rápido a pagos exitosos
CREATE OR REPLACE VIEW public.v_pagos_exitosos AS
SELECT 
    p.id, 
    p.amount, 
    p."customerName", 
    s."paymentMethod"
FROM public."CybersourcePayment" p
JOIN public."PaymentSession" s ON p."paymentSessionId" = s.id
WHERE p.status = 'APPROVED';

-- Ahora, para consultar, solo haces esto (super limpio):
SELECT * FROM public."PaymentSession";