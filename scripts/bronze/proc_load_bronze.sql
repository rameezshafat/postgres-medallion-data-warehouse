/*
Load local CSV files into bronze tables (PostgreSQL).
Update file paths to match your machine if needed.
*/

DROP PROCEDURE IF EXISTS bronze.load_bronze(TEXT);
CREATE OR REPLACE PROCEDURE bronze.load_bronze(p_root_path TEXT)
LANGUAGE plpgsql
AS $$
BEGIN
    RAISE NOTICE 'Bronze load started';

    TRUNCATE TABLE bronze.crm_cust_info;
    EXECUTE format(
        'COPY bronze.crm_cust_info FROM %L WITH (FORMAT csv, HEADER true)',
        p_root_path || '/datasets/source_crm/cust_info.csv'
    );

    TRUNCATE TABLE bronze.crm_prd_info;
    EXECUTE format(
        'COPY bronze.crm_prd_info FROM %L WITH (FORMAT csv, HEADER true)',
        p_root_path || '/datasets/source_crm/prd_info.csv'
    );

    TRUNCATE TABLE bronze.crm_sales_details;
    EXECUTE format(
        'COPY bronze.crm_sales_details FROM %L WITH (FORMAT csv, HEADER true)',
        p_root_path || '/datasets/source_crm/sales_details.csv'
    );

    TRUNCATE TABLE bronze.erp_loc_a101;
    EXECUTE format(
        'COPY bronze.erp_loc_a101 FROM %L WITH (FORMAT csv, HEADER true)',
        p_root_path || '/datasets/source_erp/LOC_A101.csv'
    );

    TRUNCATE TABLE bronze.erp_cust_az12;
    EXECUTE format(
        'COPY bronze.erp_cust_az12 FROM %L WITH (FORMAT csv, HEADER true)',
        p_root_path || '/datasets/source_erp/CUST_AZ12.csv'
    );

    TRUNCATE TABLE bronze.erp_px_cat_g1v2;
    EXECUTE format(
        'COPY bronze.erp_px_cat_g1v2 FROM %L WITH (FORMAT csv, HEADER true)',
        p_root_path || '/datasets/source_erp/PX_CAT_G1V2.csv'
    );

    RAISE NOTICE 'Bronze load completed';
END;
$$;

-- Example:
-- CALL bronze.load_bronze('/absolute/path/to/sql-data-warehouse-project');
