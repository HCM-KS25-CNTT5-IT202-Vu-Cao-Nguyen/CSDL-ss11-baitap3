-- 1 Xác định và đề xuất lại tham số như: 
-- em sẽ dùng tham số OUT để trả về hai giá trị cùng lúc 

-- 2 Các bước thực hiện:

/* Bước 1: Kiểm tra p_total_cost < 0
         Nếu đúng: p_final_amount = 0, p_message = 'Lỗi: Chi phí không hợp lệ', kết thúc.

Bước 2: Kiểm tra p_patient_type
         'BHYT'   : p_final_amount = p_total_cost * 0.20
         'VIP'    : p_final_amount = p_total_cost * 0.90
         'THUONG' : p_final_amount = p_total_cost * 1.00

Bước 3: Gán p_message = 'Đã tính toán xong' */


-- 3: Triển khai mã nguồn: 

DROP PROCEDURE IF EXISTS TinhTienXuatVien;

DELIMITER //

CREATE PROCEDURE TinhTienXuatVien(
    IN  p_total_cost    DECIMAL(15,2),
    IN  p_patient_type  VARCHAR(10),
    OUT p_final_amount  DECIMAL(15,2),
    OUT p_message       VARCHAR(100)
)
BEGIN
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';

    ELSEIF p_patient_type = 'BHYT' THEN
        SET p_final_amount = p_total_cost * 0.20;
        SET p_message = 'Đã tính toán xong';

    ELSEIF p_patient_type = 'VIP' THEN
        SET p_final_amount = p_total_cost * 0.90;
        SET p_message = 'Đã tính toán xong';

    ELSEIF p_patient_type = 'THUONG' THEN
        SET p_final_amount = p_total_cost * 1.00;
        SET p_message = 'Đã tính toán xong';

    ELSE
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Diện bệnh nhân không hợp lệ';
    END IF;
END //

DELIMITER ;

-- 4 Kiểm thử:

-- Test 1: BHYT - đóng 20% của 1,000,000
CALL TinhTienXuatVien(1000000, 'BHYT', @so_tien, @thong_bao);
SELECT @so_tien AS SoTienPhaiThu, @thong_bao AS ThongBao;

-- Test 2: VIP - giảm 10% của 2,000,000
CALL TinhTienXuatVien(2000000, 'VIP', @so_tien, @thong_bao);
SELECT @so_tien AS SoTienPhaiThu, @thong_bao AS ThongBao;

-- Test 3: THUONG - đóng 100% của 500,000
CALL TinhTienXuatVien(500000, 'THUONG', @so_tien, @thong_bao);
SELECT @so_tien AS SoTienPhaiThu, @thong_bao AS ThongBao;

-- Test 4: Chi phí âm - chặn lỗi
CALL TinhTienXuatVien(-500000, 'BHYT', @so_tien, @thong_bao);
SELECT @so_tien AS SoTienPhaiThu, @thong_bao AS ThongBao;