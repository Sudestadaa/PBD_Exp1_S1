-- CASO 1

SET SERVEROUTPUT ON;

-- VARIABLES BIND
VAR b_run NUMBER;
VAR b_dv VARCHAR2(1);
VAR b_pesos_normales NUMBER;
VAR b_pesos_extras1 NUMBER;
VAR b_pesos_extras2 NUMBER;
VAR b_pesos_extras3 NUMBER;

-- CLIENTE KAREN SOFIA PRADENAS MANDIOLA
--EXEC :b_run := 21242003;
--EXEC :b_dv  := '4';

--EXEC :b_pesos_normales := 1200;
--EXEC :b_pesos_extras1 := 100;
--EXEC :b_pesos_extras2 := 300;
--EXEC :b_pesos_extras3 := 550;

-- CLIENTE SILVANA MARTINA VALENZUELA DUARTE
--EXEC :b_run := 22176845;
--EXEC :b_dv  := '2';

--EXEC :b_pesos_normales := 1200;
--EXEC :b_pesos_extras1 := 100;
--EXEC :b_pesos_extras2 := 300;
--EXEC :b_pesos_extras3 := 550;

-- CLIENTE DENISSE ALICIA DIAZ MIRANDA
--EXEC :b_run := 18858542;
--EXEC :b_dv  := '6';

--EXEC :b_pesos_normales := 1200;
--EXEC :b_pesos_extras1 := 100;
--EXEC :b_pesos_extras2 := 300;
--EXEC :b_pesos_extras3 := 550;

-- CLIENTE AMANDA ROMINA LIZANA MARAMBIO
--EXEC :b_run := 22558061;
--EXEC :b_dv  := '8';

--EXEC :b_pesos_normales := 1200;
--EXEC :b_pesos_extras1 := 100;
--EXEC :b_pesos_extras2 := 300;
--EXEC :b_pesos_extras3 := 550;

-- CLIENTE LUIS CLAUDIO LUNA JORQUERA
--EXEC :b_run := 21300628;
--EXEC :b_dv  := '2';

--EXEC :b_pesos_normales := 1200;
--EXEC :b_pesos_extras1 := 100;
--EXEC :b_pesos_extras2 := 300;
--EXEC :b_pesos_extras3 := 550;

-- --------------------------------------------



DECLARE
    -- VARIABLES LOCALES
    v_nro_cliente NUMBER;
    v_run_cliente VARCHAR2(15) := TO_CHAR(:b_run) || '-' || :b_dv;
    v_nombre_cliente VARCHAR2(50);
    v_tipo_cliente VARCHAR2(30);
    v_monto_solic_creditos NUMBER;
    v_monto_pesos_todosuma NUMBER := 0;
    v_anio_anterior NUMBER := EXTRACT(YEAR FROM SYSDATE) - 1;
    
    -- VARIABLES AUXILIARES PARA EL CÁLCULO
    v_puntos_base  NUMBER := 0;
    v_puntos_extra NUMBER := 0;
    v_factor_100k  NUMBER;
    
BEGIN
    -- OBTENER DATOS DEL CLIENTE Y LA SUMA DE CRÉDITOS
    SELECT
        cli.nro_cliente, cli.PNOMBRE || ' ' || cli.SNOMBRE || ' ' || cli.APPATERNO || ' ' || cli.APMATERNO, tc.NOMBRE_TIPO_CLIENTE,
        NVL(SUM(cc.MONTO_SOLICITADO), 0)
    INTO
        v_nro_cliente,
        v_nombre_cliente,
        v_tipo_cliente,
        v_monto_solic_creditos
    FROM CLIENTE cli
    JOIN        TIPO_CLIENTE tc ON cli.COD_TIPO_CLIENTE = tc.COD_TIPO_CLIENTE
    LEFT JOIN   CREDITO_CLIENTE cc ON cli.NRO_CLIENTE = cc.NRO_CLIENTE AND EXTRACT(YEAR FROM cc.FECHA_SOLIC_CRED) = v_anio_anterior
    WHERE cli.numrun = :b_run
    GROUP BY cli.nro_cliente, cli.pnombre, cli.snombre, cli.appaterno, cli.apmaterno, tc.nombre_tipo_cliente;
    
    -- LÓGICA DE CÁLCULO
    IF v_monto_solic_creditos > 0 THEN 
        v_factor_100k := TRUNC(v_monto_solic_creditos / 100000);
        v_puntos_base := v_factor_100k * :b_pesos_normales;
        IF v_tipo_cliente = 'Trabajadores Independientes' THEN
            IF v_monto_solic_creditos < 1000000 THEN
                v_puntos_extra := v_factor_100k * :b_pesos_extras1;
            ELSIF v_monto_solic_creditos BETWEEN 1000000 AND 3000000 THEN
                v_puntos_extra := v_factor_100k * :b_pesos_extras2;
            ELSE
                v_puntos_extra := v_factor_100k * :b_pesos_extras3;
            END IF;
        END IF;
        
        v_monto_pesos_todosuma := v_puntos_base + v_puntos_extra;
    END IF;
    
    -- INSERTAR EN LA TABLA CLIENTE_TODOSUMA
    INSERT INTO CLIENTE_TODOSUMA (
        NRO_CLIENTE,
        RUN_CLIENTE,
        NOMBRE_CLIENTE,
        TIPO_CLIENTE,
        MONTO_SOLIC_CREDITOS,
        MONTO_PESOS_TODOSUMA
    ) VALUES (
        v_nro_cliente,
        v_run_cliente,
        UPPER(v_nombre_cliente),
        v_tipo_cliente,
        v_monto_solic_creditos,
        v_monto_pesos_todosuma
    );
    
    DBMS_OUTPUT.PUT_LINE('Información: ' || v_nombre_cliente || ' | Pesos: ' || v_monto_pesos_todosuma);
    
END;
/
    

SELECT * FROM CLIENTE_TODOSUMA;



-- -----------------------------------------------------------------

-- CASO 2

SET SERVEROUTPUT ON SIZE;


VAR b_nro_cliente NUMBER;
VAR b_num_solicitud_credito NUMBER;
VAR b_num_cuota NUMBER;

VAR b_int_hipo NUMBER;
VAR b_int_consu NUMBER;
VAR b_int_auto NUMBER;


-- CLIENTE SEBASTIAN PATRICIO QUINTANA BERRIOS
--EXEC :b_nro_cliente := 5;
--EXEC :b_num_solicitud_credito := 2001;
--EXEC :b_num_cuota := 2;

--EXEC :b_int_hipo  := 0.005; 
--EXEC :b_int_consu := 0.01;
--EXEC :b_int_auto  := 0.02;

-- CLIENTE KAREN SOFIA PRADENAS MANDIOLA
--EXEC :b_nro_cliente := 67;
--EXEC :b_num_solicitud_credito := 3004;
--EXEC :b_num_cuota := 1;

--EXEC :b_int_hipo  := 0.005; 
--EXEC :b_int_consu := 0.01;
--EXEC :b_int_auto  := 0.02;

-- CLIENTE JULIAN PAUL ARRIAGADA LUJAN
--EXEC :b_nro_cliente := 13;
--EXEC :b_num_solicitud_credito := 2004;
--EXEC :b_num_cuota := 1;

--EXEC :b_int_hipo  := 0.005; 
--EXEC :b_int_consu := 0.01;
--EXEC :b_int_auto  := 0.02;

-- ----------------------------------------


DECLARE
    

BEGIN
    


END;
/

