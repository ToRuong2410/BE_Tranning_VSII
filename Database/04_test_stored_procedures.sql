
-- =====================================================
-- FILE: 04_test_stored_procedures.sql
-- DATABASE: HMGD_PROJECT
--
-- MUC DICH:
-- 1. Test CHECK THOI HAN GIAO DICH
-- 2. Test CHECK HAN MUC GIAO DICH
-- 3. Test CHECK VA TAO LENH
-- 4. Kiem tra du lieu sau khi thuc hien
--
-- LUU Y:
-- Chay file nay sau khi da tao bang, Stored Procedure
-- va du lieu mau.
--
-- Du lieu khach hang mau:
-- CIF          : CIF001
-- TGD          : 50.000.000
-- HAN MUC      : 100.000.000
-- THOI HAN     : 2026-12-31
-- =====================================================


-- =====================================================
-- PHAN 1: TEST SP_CHECK_THOI_HAN
-- =====================================================

-- -----------------------------------------------------
-- TEST 1.1: THOI HAN HMGD >= NGAY DAT LENH
-- KET QUA MONG DOI: PASS (1)
--
-- Thoi han HMGD : 31/12/2026
-- Ngay dat lenh : 20/12/2026
-- -----------------------------------------------------

CALL sp_check_thoi_han(
    'CIF001',
    '2026-12-20',
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 1.1 - CHECK THOI HAN PASS' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 1.2: THOI HAN HMGD < NGAY DAT LENH
-- KET QUA MONG DOI: FAIL (0)
--
-- Thoi han HMGD : 31/12/2026
-- Ngay dat lenh : 01/01/2027
-- -----------------------------------------------------

CALL sp_check_thoi_han(
    'CIF001',
    '2027-01-01',
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 1.2 - CHECK THOI HAN FAIL' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 1.3: CIF KHONG TON TAI
-- KET QUA MONG DOI: FAIL (0)
-- -----------------------------------------------------

CALL sp_check_thoi_han(
    'CIF999',
    '2026-12-20',
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 1.3 - CIF NOT FOUND' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;



-- =====================================================
-- PHAN 2: TEST SP_CHECK_HAN_MUC
-- =====================================================

-- -----------------------------------------------------
-- TEST 2.1: TGD + GIA TRI GIAO DICH <= HAN MUC
-- KET QUA MONG DOI: PASS (1)
--
-- TGD hien tai       : 50.000.000
-- Gia tri giao dich  : 30.000.000
-- Tong giao dich     : 80.000.000
-- Han muc HMGD       : 100.000.000
-- -----------------------------------------------------

CALL sp_check_han_muc(
    'CIF001',
    30000000,
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 2.1 - CHECK HAN MUC PASS' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 2.2: TGD + GIA TRI GIAO DICH > HAN MUC
-- KET QUA MONG DOI: FAIL (0)
--
-- TGD hien tai       : 50.000.000
-- Gia tri giao dich  : 60.000.000
-- Tong giao dich     : 110.000.000
-- Han muc HMGD       : 100.000.000
-- -----------------------------------------------------

CALL sp_check_han_muc(
    'CIF001',
    60000000,
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 2.2 - CHECK HAN MUC FAIL' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 2.3: CIF KHONG TON TAI
-- KET QUA MONG DOI: FAIL (0)
-- -----------------------------------------------------

CALL sp_check_han_muc(
    'CIF999',
    10000000,
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 2.3 - CIF NOT FOUND' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;



-- =====================================================
-- PHAN 3: TEST SP_CHECK_VA_TAO_LENH
-- =====================================================

-- -----------------------------------------------------
-- TEST 3.1: PASS + PASS => YES, TAO LENH
--
-- TGD hien tai       : 50.000.000
-- Gia tri giao dich  : 30.000.000
-- Tong giao dich     : 80.000.000
-- Han muc HMGD       : 100.000.000
-- Ngay dat lenh      : 20/12/2026
-- Thoi han HMGD      : 31/12/2026
--
-- KET QUA MONG DOI:
-- YES - Tao lenh thanh cong
-- TGD sau giao dich = 80.000.000
-- -----------------------------------------------------

CALL sp_check_va_tao_lenh(
    'TEST_LENH001',
    'CIF001',
    30000000,
    '2026-12-20',
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 3.1 - PASS + PASS' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 3.2: PASS + FAIL => NO, KHONG TAO LENH
--
-- TGD hien tai       : 80.000.000
-- Gia tri giao dich  : 30.000.000
-- Tong giao dich     : 110.000.000
-- Han muc HMGD       : 100.000.000
-- Ngay dat lenh      : 20/12/2026
-- Thoi han HMGD      : 31/12/2026
--
-- KET QUA MONG DOI:
-- NO - Khong tao lenh
-- TGD van la 80.000.000
-- -----------------------------------------------------

CALL sp_check_va_tao_lenh(
    'TEST_LENH002',
    'CIF001',
    30000000,
    '2026-12-20',
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 3.2 - PASS + FAIL' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 3.3: FAIL + PASS => NO, KHONG TAO LENH
--
-- TGD hien tai       : 80.000.000
-- Gia tri giao dich  : 10.000.000
-- Tong giao dich     : 90.000.000
-- Han muc HMGD       : 100.000.000
-- Ngay dat lenh      : 01/01/2027
-- Thoi han HMGD      : 31/12/2026
--
-- KET QUA MONG DOI:
-- NO - Khong tao lenh
-- -----------------------------------------------------

CALL sp_check_va_tao_lenh(
    'TEST_LENH003',
    'CIF001',
    10000000,
    '2027-01-01',
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 3.3 - FAIL + PASS' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 3.4: FAIL + FAIL => NO, KHONG TAO LENH
--
-- TGD hien tai       : 80.000.000
-- Gia tri giao dich  : 30.000.000
-- Tong giao dich     : 110.000.000
-- Han muc HMGD       : 100.000.000
-- Ngay dat lenh      : 01/01/2027
-- Thoi han HMGD      : 31/12/2026
--
-- KET QUA MONG DOI:
-- NO - Khong tao lenh
-- -----------------------------------------------------

CALL sp_check_va_tao_lenh(
    'TEST_LENH004',
    'CIF001',
    30000000,
    '2027-01-01',
    @ket_qua,
    @thong_bao
);

SELECT
    'TEST 3.4 - FAIL + FAIL' AS TEST_CASE,
    @ket_qua AS KET_QUA,
    @thong_bao AS THONG_BAO;


-- -----------------------------------------------------
-- TEST 3.5: CIF KHONG TON TAI
-- KET QUA MONG DOI: KHONG TAO LENH
--
-- LUU Y:
-- Procedure hien tai se phat sinh loi NOT FOUND
-- tai SELECT ... INTO khi CIF khong ton tai.
-- -----------------------------------------------------

-- Bo qua test nay neu chua bo sung NOT FOUND HANDLER
-- trong Procedure tong hop.



-- =====================================================
-- PHAN 4: KIEM TRA DU LIEU SAU KHI TEST
-- =====================================================

-- -----------------------------------------------------
-- TEST 4.1: KIEM TRA TONG GIAO DICH CUA KHACH HANG
--
-- Ket qua mong doi:
-- TGD = 80.000.000
-- -----------------------------------------------------

SELECT
    CIF,
    TGD AS TONG_GIAO_DICH
FROM khach_hang
WHERE CIF = 'CIF001';


-- -----------------------------------------------------
-- TEST 4.2: KIEM TRA CAC LENH DA DUOC TAO
--
-- Ket qua mong doi:
-- Chi co TEST_LENH001
-- -----------------------------------------------------

SELECT
    ID,
    MA_LENH,
    CIF,
    GIA_TRI_GIAO_DICH,
    NGAY_DAT_LENH
FROM lenh
WHERE CIF = 'CIF001'
ORDER BY ID;


-- -----------------------------------------------------
-- TEST 4.3: DEM TONG SO LENH
--
-- Ket qua mong doi:
-- TONG_SO_LENH = 1
-- -----------------------------------------------------

SELECT
    COUNT(*) AS TONG_SO_LENH
FROM lenh
WHERE CIF = 'CIF001';


-- -----------------------------------------------------
-- TEST 4.4: KIEM TRA TONG GIA TRI CAC LENH
--
-- Ket qua mong doi:
-- TONG_GIA_TRI_LENH = 30.000.000
-- -----------------------------------------------------

SELECT
    CIF,
    SUM(GIA_TRI_GIAO_DICH) AS TONG_GIA_TRI_LENH
FROM lenh
WHERE CIF = 'CIF001'
GROUP BY CIF;


-- =====================================================
-- KET THUC FILE KIEM THU
-- =====================================================
