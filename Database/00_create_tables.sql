DROP DATABASE IF EXISTS vsii_db;
CREATE DATABASE vsii_db;
USE vsii_db;

-- ==========================================
-- FILE: 00_create_tables.sql
-- MO TA: Tao 3 bang theo yeu cau
-- ==========================================

-- 1. Bang Danh muc HMGD
CREATE TABLE IF NOT EXISTS danh_muc_hmgd (
    ID BIGINT AUTO_INCREMENT PRIMARY KEY,
    GIA_TRI DECIMAL(18, 2) NOT NULL,
    THOI_HAN DATE NOT NULL
) ENGINE = InnoDB;


-- 2. Bang Khach hang
CREATE TABLE IF NOT EXISTS khach_hang (
    ID BIGINT AUTO_INCREMENT PRIMARY KEY,
    MA_KHACH_HANG VARCHAR(50) NOT NULL,
    CIF VARCHAR(50) NOT NULL,
    TGD DECIMAL(18, 2) NOT NULL DEFAULT 0,
    DANH_MUC_HMGD_ID BIGINT NOT NULL,

    -- CIF la ma dinh danh duy nhat
    CONSTRAINT UK_KHACH_HANG_CIF UNIQUE (CIF),

    -- Lien ket voi bang Danh muc HMGD
    CONSTRAINT FK_KHACH_HANG_HMGD
        FOREIGN KEY (DANH_MUC_HMGD_ID)
        REFERENCES danh_muc_hmgd(ID)
) ENGINE = InnoDB;


-- 3. Bang Lenh
CREATE TABLE IF NOT EXISTS lenh (
    ID BIGINT AUTO_INCREMENT PRIMARY KEY,
    MA_LENH VARCHAR(50) NOT NULL,
    CIF VARCHAR(50) NOT NULL,
    GIA_TRI_GIAO_DICH DECIMAL(18, 2) NOT NULL,
    NGAY_DAT_LENH DATE NOT NULL,

    -- Ma lenh khong duoc trung
    CONSTRAINT UK_LENH_MA_LENH UNIQUE (MA_LENH),

    -- Lien ket voi khach hang thong qua CIF
    CONSTRAINT FK_LENH_CIF
        FOREIGN KEY (CIF)
        REFERENCES khach_hang(CIF)
) ENGINE = InnoDB;

-- 1. Them danh muc HMGD
INSERT INTO danh_muc_hmgd (
    ID,
    GIA_TRI,
    THOI_HAN
)
VALUES (
    1,
    100000000,
    '2026-12-31'
);

-- 2. Them khach hang
INSERT INTO khach_hang (
    ID,
    MA_KHACH_HANG,
    CIF,
    TGD,
    DANH_MUC_HMGD_ID
)
VALUES (
    1,
    'KH001',
    'CIF001',
    50000000,
    1
);