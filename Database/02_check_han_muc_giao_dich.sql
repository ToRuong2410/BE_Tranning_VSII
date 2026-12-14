
-- ==========================================
-- PROCEDURE 2: CHECK HAN MUC GIAO DICH
-- ==========================================

DELIMITER $$

CREATE PROCEDURE sp_check_han_muc(
    IN p_cif VARCHAR(50),
    IN p_gia_tri_giao_dich DECIMAL(18, 2),

    OUT p_ket_qua TINYINT,
    OUT p_thong_bao VARCHAR(255)
)
BEGIN
    DECLARE v_tgd DECIMAL(18, 2);
    DECLARE v_han_muc DECIMAL(18, 2);

    -- Lay TGD va han muc HMGD cua khach hang
    SELECT
        MAX(kh.TGD),
        MAX(dm.GIA_TRI)
    INTO
        v_tgd,
        v_han_muc
    FROM khach_hang kh
    JOIN danh_muc_hmgd dm
        ON kh.DANH_MUC_HMGD_ID = dm.ID
    WHERE kh.CIF = p_cif;

    -- Kiem tra khach hang
    IF v_tgd IS NULL OR v_han_muc IS NULL THEN

        SET p_ket_qua = 0;
        SET p_thong_bao = 'Khong tim thay khach hang hoac HMGD';

    -- Kiem tra gia tri giao dich
    ELSEIF p_gia_tri_giao_dich IS NULL
        OR p_gia_tri_giao_dich <= 0 THEN

        SET p_ket_qua = 0;
        SET p_thong_bao = 'Gia tri giao dich khong hop le';

    -- TGD + gia tri giao dich <= han muc
    ELSEIF v_tgd + p_gia_tri_giao_dich <= v_han_muc THEN

        SET p_ket_qua = 1;
        SET p_thong_bao = 'PASS: Giao dich nam trong han muc';

    -- TGD + gia tri giao dich > han muc
    ELSE

        SET p_ket_qua = 0;
        SET p_thong_bao = 'FAIL: Vuot han muc giao dich';

    END IF;

END $$

DELIMITER ;
