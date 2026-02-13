--- ==========================================
--- EJERCICIO 4: ACTUALIZAR ESTADOS (UPDATE)
--- ==========================================
-- CAMBIAR EL ESTADO DE UN PAGO PARA RE-PROBAR (Usa un ID de tus resultados)
UPDATE public."CybersourcePayment"
SET status = 'INITIAL'
WHERE id = '17d02ddb-65b6-4eaf-b18e-18c6970b6926';

-- Verificación:
SELECT id, status FROM public."CybersourcePayment" WHERE id = '17d02ddb-65b6-4eaf-b18e-18c6970b6926';

--- ==========================================
--- EJERCICIO 5: BORRAR DATOS DE PRUEBA (DELETE)
--- ==========================================
-- Sirve para limpiar registros basura que creamos nosotros
DELETE FROM public."CybersourcePayment"
WHERE "externalOrderId" = 'TEST_BORRADO_01';

--- ==========================================
--- EJERCICIO 6: INSERTAR DATOS MANUALES (INSERT)
--- ==========================================
-- Sirve para crear un caso de prueba que no existe
INSERT INTO public."CybersourcePayment" 
("id", "amount", "status", "customerName", "createdAt")
VALUES 
(gen_random_uuid(), -1.00, 'ERROR', 'QA_TEST_NEGATIVE', NOW());