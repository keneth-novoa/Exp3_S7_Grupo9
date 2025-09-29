SELECT 
    c.nombre_empresa AS "Nombre Empresa",
    c.calle || ' ' || c.numeracion AS "Direccion",
    c.renta_promedio AS "Renta Promedio",
    (c.renta_promedio + (c.renta_promedio * NVL(c.pct_aumento,0))) AS "Simulacion de Renta"
FROM COMPANIA c
ORDER BY c.renta_promedio DESC, c.nombre_empresa ASC;

SELECT 
    c.id_empresa AS "Codigo",
    c.nombre_empresa AS "Empresa",
    c.renta_promedio AS "Prom Renta Actual",
    (NVL(c.pct_aumento,0) + 0.15) AS "Pct Aumentado en 15%",
    (c.renta_promedio * (NVL(c.pct_aumento,0) + 0.15)) AS "Renta Aumentada"
FROM COMPANIA c
ORDER BY c.renta_promedio ASC, c.nombre_empresa DESC;

