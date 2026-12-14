
-- ==========================================
-- PROCEDURE 1: CHECK THOI HAN GIAO DICH
-- ==========================================

DELIMITER $$

CREATE PROCEDURE sp_check_thoi_han(
    IN p_cif VARCHAR(50),
    IN p_ngay_dat_lenh DATE,

    OUT p_ket_qua TINYINT,
    OUT p_thong_bao VARCHAR(255)
)
BEGIN
    DECLARE v_thoi_han DATE;

    -- Lay thoi han HMGD cua khach hang
    SELECT MAX(dm.THOI_HAN)
    INTO v_thoi_han
    FROM khach_hang kh
    JOIN danh_muc_hmgd dm
        ON kh.DANH_MUC_HMGD_ID = dm.ID
    WHERE kh.CIF = p_cif;

    -- Kiem tra khach hang hoac danh muc HMGD
    IF v_thoi_han IS NULL THEN

        SET p_ket_qua = 0;
        SET p_thong_bao = 'Khong tim thay khach hang hoac HMGD';

    -- Kiem tra ngay dat lenh khong duoc NULL
    ELSEIF p_ngay_dat_lenh IS NULL THEN

        SET p_ket_qua = 0;
        SET p_thong_bao = 'Ngay dat lenh khong hop le';

    -- Thoi han HMGD >= ngay dat lenh
    ELSEIF v_thoi_han >= p_ngay_dat_lenh THEN

        SET p_ket_qua = 1;
        SET p_thong_bao = 'PASS: Thoi han giao dich hop le';

    -- Thoi han HMGD < ngay dat lenh
    ELSE

        SET p_ket_qua = 0;
        SET p_thong_bao = 'FAIL: Thoi han giao dich da het';

    END IF;

END $$

DELIMITER ;
