
-- ==========================================
-- PROCEDURE 3: CHECK VA TAO LENH
-- ==========================================

DELIMITER $$

CREATE PROCEDURE sp_check_va_tao_lenh(
    IN p_ma_lenh VARCHAR(50),
    IN p_cif VARCHAR(50),
    IN p_gia_tri_giao_dich DECIMAL(18, 2),
    IN p_ngay_dat_lenh DATE,

    OUT p_ket_qua VARCHAR(10),
    OUT p_thong_bao VARCHAR(255)
)
BEGIN
    DECLARE v_khach_hang_id BIGINT;

    DECLARE v_kq_thoi_han TINYINT DEFAULT 0;
    DECLARE v_kq_han_muc TINYINT DEFAULT 0;

    DECLARE v_tb_thoi_han VARCHAR(255);
    DECLARE v_tb_han_muc VARCHAR(255);

    -- Neu co loi SQL thi rollback transaction
    -- Sau do tra loi cho ben goi procedure
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- 1. Kiem tra khach hang co ton tai khong
    SELECT ID
    INTO v_khach_hang_id
    FROM khach_hang
    WHERE CIF = p_cif
    FOR UPDATE;

    -- 2. CHECK THOI HAN
    CALL sp_check_thoi_han(
        p_cif,
        p_ngay_dat_lenh,
        v_kq_thoi_han,
        v_tb_thoi_han
    );

    -- 3. CHECK HAN MUC
    CALL sp_check_han_muc(
        p_cif,
        p_gia_tri_giao_dich,
        v_kq_han_muc,
        v_tb_han_muc
    );

    -- 4. Ca hai dieu kien deu PASS
    IF v_kq_thoi_han = 1 AND v_kq_han_muc = 1 THEN

        -- Tao lenh giao dich
        INSERT INTO lenh (
            MA_LENH,
            CIF,
            GIA_TRI_GIAO_DICH,
            NGAY_DAT_LENH
        )
        VALUES (
            p_ma_lenh,
            p_cif,
            p_gia_tri_giao_dich,
            p_ngay_dat_lenh
        );

        -- Cap nhat tong giao dich cua khach hang
        UPDATE khach_hang
        SET TGD = TGD + p_gia_tri_giao_dich
        WHERE ID = v_khach_hang_id;

        SET p_ket_qua = 'YES';
        SET p_thong_bao = 'Tao lenh thanh cong';

    ELSE

        -- Mot trong hai dieu kien FAIL
        -- Khong tao lenh
        SET p_ket_qua = 'NO';

        SET p_thong_bao = CONCAT(
            'Huy lenh. ',
            v_tb_thoi_han,
            ' | ',
            v_tb_han_muc
        );

    END IF;

    -- 5. Ket thuc transaction
    COMMIT;

END $$

DELIMITER ;
