-- =========================================================================================
-- DỮ LIỆU MẪU NHÀ HÀNG (20 BẢNG GHI / BẢNG) - CHUẨN HOÁ THEO ENTITY SPRING BOOT JPA
-- Cơ sở dữ liệu: qr_order
-- Thời gian tạo: 2026-07-10
-- =========================================================================================

SET FOREIGN_KEY_CHECKS = 0;

-- Mở rộng kích thước cột để lưu ảnh dạng Base64 (phòng trường hợp DB đang để VARCHAR 255)
ALTER TABLE product MODIFY COLUMN image_url LONGTEXT;
ALTER TABLE promotion MODIFY COLUMN promotion_image LONGTEXT;

-- Xóa dữ liệu cũ (nếu muốn reset sạch sẽ)
TRUNCATE TABLE order_detail;
TRUNCATE TABLE orders;
TRUNCATE TABLE product;
TRUNCATE TABLE dining_table;
TRUNCATE TABLE promotion;
TRUNCATE TABLE category;
TRUNCATE TABLE users;
TRUNCATE TABLE black_list_token;

SET FOREIGN_KEY_CHECKS = 1;

-- =========================================================================================
-- 1. BẢNG USERS (20 Nhân viên & Quản lý với tên tiếng Việt, mật khẩu đã mã hóa BCrypt)
-- =========================================================================================
INSERT INTO users (user_id, user_name, password_hash, full_name, role, is_active, is_first_login, created_at, updated_at) VALUES
(1, 'owner_an', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Nguyễn Văn An (Chủ nhà hàng)', 'OWNER', 1, 0, NOW(), NOW()),
(2, 'manager_mai', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Trần Thị Mai (Quản lý chung)', 'OWNER', 1, 0, NOW(), NOW()),
(3, 'cashier_hung', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Phạm Quốc Hùng (Thu ngân ca sáng)', 'CASHIER', 1, 0, NOW(), NOW()),
(4, 'cashier_lan', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Le Hoàng Lan (Thu ngân ca tối)', 'CASHIER', 1, 0, NOW(), NOW()),
(5, 'chef_tuan', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Đinh Công Tuấn (Bếp trưởng BBQ)', 'CHEF', 1, 0, NOW(), NOW()),
(6, 'chef_long', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Vũ Thành Long (Bếp phó Lẩu)', 'CHEF', 1, 0, NOW(), NOW()),
(7, 'chef_thao', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Hoàng Thanh Thảo (Bếp món lạnh & Salad)', 'CHEF', 1, 0, NOW(), NOW()),
(8, 'chef_duc', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Bùi Minh Đức (Bếp chiên xào)', 'CHEF', 1, 0, NOW(), NOW()),
(9, 'server_linh', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Nguyễn Thùy Linh (Trưởng ca Phục vụ)', 'SERVER', 1, 0, NOW(), NOW()),
(10, 'server_nam', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Trương Hải Nam (Phục vụ Tầng 1)', 'SERVER', 1, 0, NOW(), NOW()),
(11, 'server_trang', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Đỗ Huyền Trang (Phục vụ Tầng 1)', 'SERVER', 1, 0, NOW(), NOW()),
(12, 'server_khoa', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Lý Anh Khoa (Phục vụ Tầng 2)', 'SERVER', 1, 0, NOW(), NOW()),
(13, 'server_vy', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Ngô Phương Vy (Phục vụ Tầng 2)', 'SERVER', 1, 0, NOW(), NOW()),
(14, 'server_quang', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Phan Nhật Quang (Phục vụ Tầng 2)', 'SERVER', 1, 0, NOW(), NOW()),
(15, 'server_huong', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Lương Thu Hương (Phục vụ Phòng VIP)', 'SERVER', 1, 0, NOW(), NOW()),
(16, 'server_thang', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Hồ Quyết Thắng (Phục vụ Phòng VIP)', 'SERVER', 1, 0, NOW(), NOW()),
(17, 'server_ngoc', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Dương Bảo Ngọc (Phục vụ Sân Vườn)', 'SERVER', 1, 0, NOW(), NOW()),
(18, 'server_duy', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Mai Quốc Duy (Phục vụ Sân Vườn)', 'SERVER', 1, 0, NOW(), NOW()),
(19, 'server_nhung', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Tạ Cẩm Nhung (Hỗ trợ quầy bar)', 'SERVER', 1, 0, NOW(), NOW()),
(20, 'server_son', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Cao Thanh Sơn (Chạy bàn tổng hợp)', 'SERVER', 1, 0, NOW(), NOW());

-- =========================================================================================
-- 2. BẢNG CATEGORY (20 Danh mục thực đơn nhà hàng phong phú, chân thực)
-- =========================================================================================
INSERT INTO category (category_id, category_name, category_description, is_deleted, version, created_at, updated_at) VALUES
(1, 'Khai Vị & Salad', 'Các món khai vị nhẹ nhàng, gỏi truyền thống và salad tươi mát kích thích vị giác.', 0, 0, NOW(), NOW()),
(2, 'Lẩu Đặc Biệt', 'Lẩu Thái chua cay, lẩu nấm thiên nhiên, lẩu bò riêu cua thơm ngon đậm đà cho gia đình.', 0, 0, NOW(), NOW()),
(3, 'Món Nướng BBQ', 'Thịt bò Mỹ, sườn heo nướng tảng và hải sản tẩm ướp sốt độc quyền nướng than hoa.', 0, 0, NOW(), NOW()),
(4, 'Hải Sản Tươi Sống', 'Tôm hùm Alaska, cua Cà Mau, mực trứng, ốc hương chế biến tươi ngon tại bàn.', 0, 0, NOW(), NOW()),
(5, 'Thịt Bò & Bê', 'Bò tơ Tây Ninh, thăn ngoại bò Úc xào, nướng hoặc nhúng giấm truyền thống.', 0, 0, NOW(), NOW()),
(6, 'Thịt Heo Đắc Sản', 'Heo rừng lai, heo quay giòn bì, sườn sụn rang muối cực tốn bia.', 0, 0, NOW(), NOW()),
(7, 'Gà & Vịt Đồng', 'Gà đi bộ hấp lá chanh, gà nướng lu, vịt quay Bắc Kinh da giòn rụm.', 0, 0, NOW(), NOW()),
(8, 'Cá Các Loại', 'Cá tầm sapa, cá chép giòn nướng muối ớt, cá bống kho tộ chuẩn vị mẹ nấu.', 0, 0, NOW(), NOW()),
(9, 'Món Xào & Rau Xanh', 'Rau muống xào tỏi thơm lừng, măng tây xào bò, nấm hương xào dầu hào.', 0, 0, NOW(), NOW()),
(10, 'Cơm & Mì Xào', 'Cơm chiên hải sản hạt giòn, mì xào giòn thập cẩm, miến xào cua bể cực chất lượng.', 0, 0, NOW(), NOW()),
(11, 'Cháo & Súp Tinh Tế', 'Súp cua bắp non, cháo hải sản nóng hổi bồi bổ sức khỏe cho trẻ em và người lớn tuổi.', 0, 0, NOW(), NOW()),
(12, 'Món Nhậu Đưa Bia', 'Dê nướng tảng, bò khô vắt chanh, sụn gà chiên nước mắm giòn sần sật.', 0, 0, NOW(), NOW()),
(13, 'Món Chay Thanh Đạm', 'Đậu hũ tứ xuyên chay, nấm kho tiêu, canh rong biển đậu non thanh mát cho ngày rằm.', 0, 0, NOW(), NOW()),
(14, 'Combo Tiết Kiệm', 'Set menu thiết kế riêng cho nhóm 2-4-6 người với giá siêu ưu đãi giảm tới 15%.', 0, 0, NOW(), NOW()),
(15, 'Đồ Uống & Nước Ép', 'Nước cam tươi, cam cà rốt, dưa hấu mát lạnh, chanh dây giải nhiệt mùa hè.', 0, 0, NOW(), NOW()),
(16, 'Trà & Cà Phê', 'Cà phê muối đặc biệt, trà đào cam sả, trà vải hoa hồng thơm dịu nhẹ.', 0, 0, NOW(), NOW()),
(17, 'Bia & Rượu Vang', 'Bia tươi Heineken, Tiger pha lê bọc tuyết, rượu vang đỏ Chile hảo hạng cho tiệc tối.', 0, 0, NOW(), NOW()),
(18, 'Tráng Miệng & Chè', 'Chè khúc bạch thanh mát, kem tươi Vanilla, trái cây theo mùa dọn bàn tiệc.', 0, 0, NOW(), NOW()),
(19, 'Món Dành Cho Bé', 'Khoai tây chiên giòn rụm, xúc xích phô mai đút lò, gà rán không cay cho trẻ em.', 0, 0, NOW(), NOW()),
(20, 'Gia Vị & Sốt Thêm', 'Sốt phô mai trứng muối chấm thịt, sốt tiêu đen, kim chi Hàn Quốc ăn kèm.', 0, 0, NOW(), NOW());

-- =========================================================================================
-- 3. BẢNG PROMOTION (20 Chương trình khuyến mãi, ưu đãi cực hấp dẫn)
-- =========================================================================================
INSERT INTO promotion (promotion_id, promotion_name, description, promotion_image, discount_type, discount_value, start_date, end_date, is_active, is_deleted, created_at, updated_at) VALUES
(1, 'Tuần Lễ Khai Trương Giảm 10%', 'Khuyến mãi tưng bừng khai trương nhà hàng, giảm ngay 10% trên tổng hóa đơn món ăn.', 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=600', 'PERCENTAGE', 10.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(2, 'Tặng 50k Cho Hóa Đơn Trên 500k', 'Ưu đãi tiền mặt trực tiếp 50,000 VNĐ cho nhóm khách hàng đi từ 3 người có bill trên 500k.', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=600', 'FIXED_AMOUNT', 50000.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(3, 'Giờ Vàng BBQ Giảm 15%', 'Áp dụng khung giờ từ 14h00 đến 17h00 các ngày trong tuần từ thứ 2 đến thứ 6.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=600', 'PERCENTAGE', 15.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(4, 'Combo Lẩu Gia Đình Giảm 100k', 'Giảm ngay 100,000 VNĐ khi gọi Combo Lẩu Thái hoặc Lẩu Hải Sản kích cỡ lớn.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=600', 'FIXED_AMOUNT', 100000.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(5, 'Ưu Đãi Sinh Nhật Giảm 20%', 'Món quà đặc biệt dành cho chủ tiệc sinh nhật trong tháng (vui lòng xuất trình CCCD).', 'https://images.unsplash.com/photo-1464349153735-7db50ed83c84?w=600', 'PERCENTAGE', 20.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(6, 'Giảm Ngay 30k Món Hải Sản', 'Áp dụng cho các món Tôm Hùm, Cua Cà Mau hấp hoặc rang me vào cuối tuần.', 'https://images.unsplash.com/photo-1534422298391-e4f8c172dddb?w=600', 'FIXED_AMOUNT', 30000.00, '2026-07-01 00:00:00', '2026-09-30 23:59:59', 1, 0, NOW(), NOW()),
(7, 'Check-in Tặng Đồ Uống 100%', 'Giảm ngay 25,000 VNĐ tương đương 1 ly đồ uống khi chụp ảnh check-in tại nhà hàng.', 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600', 'FIXED_AMOUNT', 25000.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(8, 'Tri Ân Khách Thân Thiết 8%', 'Tự động giảm 8% trên tổng hóa đơn cho khách hàng đã đến nhà hàng trên 5 lần.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600', 'PERCENTAGE', 8.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(9, 'Ngày Hội Bia Tươi Giảm 25%', 'Thưởng thức bia tươi thỏa thích giảm ngay 25% vào tối thứ 4 hàng tuần.', 'https://images.unsplash.com/photo-1535958636474-b021ee887b13?w=600', 'PERCENTAGE', 25.00, '2026-06-01 00:00:00', '2026-10-31 23:59:59', 1, 0, NOW(), NOW()),
(10, 'Đón Thu Vàng Giảm 60k', 'Tiết kiệm 60,000 VNĐ cho các set lẩu nấm bồi bổ sức khỏe mùa thu đông.', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600', 'FIXED_AMOUNT', 60000.00, '2026-08-01 00:00:00', '2026-11-30 23:59:59', 1, 0, NOW(), NOW()),
(11, 'Đặt Bàn Trước Giảm 5%', 'Ưu đãi dành cho khách hàng đặt bàn trước qua Hotline hoặc Website ít nhất 2 giờ.', 'https://images.unsplash.com/photo-1559339352-11d035aa65de?w=600', 'PERCENTAGE', 5.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(12, 'Thứ 2 Vui Vẻ Giảm 12%', 'Khởi đầu tuần mới đầy năng lượng cùng gia đình và bạn bè với mức giảm 12%.', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=600', 'PERCENTAGE', 12.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(13, 'Siêu Sale Món Nướng 40k', 'Giảm trực tiếp 40,000 VNĐ khi gọi 2 đĩa sườn heo nướng tảng sốt BBQ Mỹ.', 'https://images.unsplash.com/photo-1529692236671-f1f6cf9683ba?w=600', 'FIXED_AMOUNT', 40000.00, '2026-07-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(14, 'Tiệc Gia Đình Giảm 200k', 'Ưu đãi cực khủng 200,000 VNĐ cho hóa đơn tiệc gia đình/công ty từ 3,000,000 VNĐ.', 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=600', 'FIXED_AMOUNT', 200000.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(15, 'Món Tráng Miệng Giảm 50%', 'Đồng giá giảm 50% cho chè khúc bạch và kem tươi khi order kèm lẩu bò.', 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=600', 'PERCENTAGE', 50.00, '2026-06-01 00:00:00', '2026-09-30 23:59:59', 1, 0, NOW(), NOW()),
(16, 'Chào Mừng Bạn Mới Giảm 35k', 'Voucher làm quen trị giá 35,000 VNĐ cho khách hàng lần đầu quét mã QR gọi món.', 'https://images.unsplash.com/photo-1509722747041-616f39b57569?w=600', 'FIXED_AMOUNT', 35000.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(17, 'Tiệc Đêm Sôi Động 18%', 'Giảm 18% cho các order sau 21h30 tối dành cho cú đêm đam mê ẩm thực.', 'https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=600', 'PERCENTAGE', 18.00, '2026-07-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(18, 'Combo Cơm Trưa Giảm 20k', 'Tiết kiệm 20,000 VNĐ cho set cơm trưa văn phòng ngon miệng, sạch sẽ từ 11h-13h.', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600', 'FIXED_AMOUNT', 20000.00, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(19, 'Ưu Đãi Ngày Rằm Giảm 15%', 'Giảm 15% cho toàn bộ thực đơn món chay thanh tịnh vào ngày 1 và 15 âm lịch.', 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=600', 'PERCENTAGE', 15.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1, 0, NOW(), NOW()),
(20, 'Thưởng Thức Bò Úc Giảm 80k', 'Tặng ngay ưu đãi 80,000 VNĐ khi gọi thăn ngoại bò Úc nướng đá phô mai tươi.', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=600', 'FIXED_AMOUNT', 80000.00, '2026-07-01 00:00:00', '2026-10-31 23:59:59', 1, 0, NOW(), NOW());

-- =========================================================================================
-- 4. BẢNG DINING_TABLE (20 Bàn ăn phân bố theo các khu vực của nhà hàng)
-- =========================================================================================
INSERT INTO dining_table (table_id, table_name, table_status, is_deleted, created_at, updated_at) VALUES
(1, 'Bàn 01 (Tầng 1 - Khu Sảnh Chính - 4 người)', 'AVAILABLE', 0, NOW(), NOW()),
(2, 'Bàn 02 (Tầng 1 - Khu Sảnh Chính - 4 người)', 'AVAILABLE', 0, NOW(), NOW()),
(3, 'Bàn 03 (Tầng 1 - Khu Cửa Sổ - 2 người)', 'AVAILABLE', 0, NOW(), NOW()),
(4, 'Bàn 04 (Tầng 1 - Khu Cửa Sổ - 2 người)', 'AVAILABLE', 0, NOW(), NOW()),
(5, 'Bàn 05 (Tầng 1 - Khu Gia Đình - 6 người)', 'OCCUPIED', 0, NOW(), NOW()),
(6, 'Bàn 06 (Tầng 1 - Khu Gia Đình - 6 người)', 'AVAILABLE', 0, NOW(), NOW()),
(7, 'Bàn 07 (Tầng 2 - Ban Công Thoáng Mát - 4 người)', 'AVAILABLE', 0, NOW(), NOW()),
(8, 'Bàn 08 (Tầng 2 - Ban Công Thoáng Mát - 4 người)', 'AVAILABLE', 0, NOW(), NOW()),
(9, 'Bàn 09 (Tầng 2 - Khu Máy Lạnh - 6 người)', 'OCCUPIED', 0, NOW(), NOW()),
(10, 'Bàn 10 (Tầng 2 - Khu Máy Lạnh - 6 người)', 'AVAILABLE', 0, NOW(), NOW()),
(11, 'Bàn 11 (Tầng 2 - Bàn Dài Tiệc Nhóm - 10 người)', 'AVAILABLE', 0, NOW(), NOW()),
(12, 'Bàn 12 (Tầng 2 - Bàn Dài Tiệc Nhóm - 10 người)', 'AVAILABLE', 0, NOW(), NOW()),
(13, 'Bàn VIP 01 (Phòng Riêng Yên Tĩnh - 6 người)', 'OCCUPIED', 0, NOW(), NOW()),
(14, 'Bàn VIP 02 (Phòng Riêng Karaoke - 12 người)', 'AVAILABLE', 0, NOW(), NOW()),
(15, 'Bàn VIP 03 (Phòng Riêng Sang Trọng - 8 người)', 'AVAILABLE', 0, NOW(), NOW()),
(16, 'Bàn Sân Vườn 01 (Khu Ngoài Trời Lãng Mạn - 4 người)', 'AVAILABLE', 0, NOW(), NOW()),
(17, 'Bàn Sân Vườn 02 (Khu Ngoài Trời Lãng Mạn - 4 người)', 'AVAILABLE', 0, NOW(), NOW()),
(18, 'Bàn Sân Vườn 03 (Dưới Tán Cây Xanh - 6 người)', 'OCCUPIED', 0, NOW(), NOW()),
(19, 'Bàn Sân Vườn 04 (Khu Cạnh Hồ Cá Koi - 4 người)', 'AVAILABLE', 0, NOW(), NOW()),
(20, 'Bàn 20 (Quầy Bar Siêu Tốc - 1 người)', 'AVAILABLE', 0, NOW(), NOW());

-- =========================================================================================
-- 5. BẢNG PRODUCT (20 Món ăn & Đồ uống chân thực với giá chuẩn, hình ảnh hấp dẫn)
-- =========================================================================================
INSERT INTO product (product_id, product_name, product_description, image_url, product_price, category_id, promotion_id, is_best_seller, is_deleted, created_at, updated_at) VALUES
(1, 'Lẩu Thái Hải Sản Bò Mỹ (Nồi Lớn)', 'Nước lẩu Thái chua cay đậm vị, kèm bò Mỹ thái lát mỏng, tôm sú tươi, mực ống và nấm các loại.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=600', 389000.00, 2, 4, 1, 0, NOW(), NOW()),
(2, 'Thăn Ngoại Bò Úc Nướng Đá Sốt Tiêu Đen', 'Thăn ngoại bò Úc thượng hạng nướng trên phiến đá núi lửa giữ nguyên độ mềm ngọt tự nhiên.', 'https://images.unsplash.com/photo-1558030006-450675393462?w=600', 289000.00, 3, 20, 1, 0, NOW(), NOW()),
(3, 'Tôm Hùm Alaska Hấp Bơ Tỏi (500g)', 'Tôm hùm nguyên con tươi rói hấp cùng bơ tỏi thơm lừng, thịt tôm ngọt dai cực chất lượng.', 'https://images.unsplash.com/photo-1534422298391-e4f8c172dddb?w=600', 650000.00, 4, 6, 1, 0, NOW(), NOW()),
(4, 'Sườn Heo Nướng Tảng Sốt BBQ Mỹ', 'Sườn heo nguyên tảng tẩm ướp sốt BBQ mật ong 8 tiếng, nướng mềm róc xương.', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=600', 245000.00, 3, 13, 1, 0, NOW(), NOW()),
(5, 'Gỏi Bò Thái Lan Cà Pháo Vị Cay Ngọt', 'Thịt bò tái chanh trộn cùng cà pháo giòn sần sật, hành tây, rau thơm và nước mắm chua cay.', 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=600', 129000.00, 1, 1, 0, 0, NOW(), NOW()),
(6, 'Salad Cá Hồi Xông Khói Sốt Chanh Dây', 'Cá hồi xông khói nhập khẩu kết hợp rau xà lách tươi, quả bơ, cà chua bi sấy và sốt chanh dây.', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=600', 145000.00, 1, NULL, 0, 0, NOW(), NOW()),
(7, 'Gà Đi Bộ Hấp Lá Chanh (Nửa Con)', 'Gà ta chăn thả tự nhiên da vàng giòn, thịt chắc ngọt hấp cùng lá chanh và sả tươi.', 'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?w=600', 175000.00, 7, NULL, 1, 0, NOW(), NOW()),
(8, 'Vịt Quay Bắc Kinh Da Giòn Sốt Thần Thánh', 'Vịt quay tẩm ướp thảo mộc, lớp da nổ giòn tan ăn kèm bánh tráng mỏng và hành chẻ.', 'https://images.unsplash.com/photo-1518492104633-130d0cc84637?w=600', 260000.00, 7, 3, 1, 0, NOW(), NOW()),
(9, 'Cá Tầm Sapa Nướng Muối Ớt Mắc Khén', 'Cá tầm sapa tươi sụn giòn, ướp muối ớt xanh và hạt mắc khén Tây Bắc thơm nồng.', 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?w=600', 320000.00, 8, NULL, 0, 0, NOW(), NOW()),
(10, 'Cơm Chiên Hải Sản Hạt Giòn Bỏ Lò', 'Cơm rang giòn rụm với thịt cua bể lột, tôm tươi, lạp xưởng và rau củ quả màu sắc.', 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600', 135000.00, 10, 18, 1, 0, NOW(), NOW()),
(11, 'Miến Xào Cua Bể Nấm Hương Nguyên Chất', 'Miến dong dai mềm xào cùng thịt nạc cua gỡ, nấm hương rừng và giá hẹ thơm nức mũi.', 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=600', 165000.00, 10, NULL, 0, 0, NOW(), NOW()),
(12, 'Sụn Gà Chiên Nước Mắm Tỏi Ớt Giòn Tan', 'Sụn gà non chiên vàng giòn rụm, áo đều lớp sốt nước mắm tỏi ớt mặn ngọt cực tốn bia.', 'https://images.unsplash.com/photo-1562967914-608f82629710?w=600', 115000.00, 12, 9, 1, 0, NOW(), NOW()),
(13, 'Rau Muống Xào Tỏi Bắc Thơm Lừng', 'Rau muống non xanh mướt xào lửa lớn với tỏi đập dập giòn ngọt, giữ trọn dưỡng chất.', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600', 55000.00, 9, NULL, 0, 0, NOW(), NOW()),
(14, 'Đậu Hũ Tứ Xuyên Chay Sốt Nấm Đông Cô', 'Đậu hũ non mềm mịn nấu cùng sốt tương cay Tứ Xuyên và nấm đông cô thái lựu đậm đà.', 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=600', 89000.00, 13, 19, 0, 0, NOW(), NOW()),
(15, 'Combo Tiệc Gia Đình BBQ & Lẩu (4-6 Người)', 'Set tổng hợp gồm Thăn bò Mỹ nướng, Sườn heo BBQ, Lẩu Thái hải sản và 4 ly trà đào.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=600', 899000.00, 14, 14, 1, 0, NOW(), NOW()),
(16, 'Nước Cam Ép Tươi Nguyên Chất 100%', 'Cam sành vắt tươi mỗi ngày không pha đường hóa học, bổ sung vitamin C sảng khoái.', 'https://images.unsplash.com/photo-1613478223719-2ab802602423?w=600', 45000.00, 15, 7, 0, 0, NOW(), NOW()),
(17, 'Trà Đào Cam Sả Đặc Biệt Thơm Mát', 'Trà đen ủ lạnh kết hợp sả tươi đập dập, cam vàng sấy khô và đào miếng giòn ngọt.', 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=600', 49000.00, 16, NULL, 1, 0, NOW(), NOW()),
(18, 'Tháp Bia Tươi Tiger Pha Lê (3 Lít)', 'Bia tươi ướp lạnh bọc tuyết sảng khoái cho bàn tiệc đông vui cùng chiến hữu.', 'https://images.unsplash.com/photo-1535958636474-b021ee887b13?w=600', 239000.00, 17, 9, 1, 0, NOW(), NOW()),
(19, 'Chè Khúc Bạch Hạnh Nhân Vị Trà Xanh', 'Thạch khúc bạch phô mai béo ngậy, sữa tươi thanh mát rắc hạnh Nhân rang giòn.', 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=600', 45000.00, 18, 15, 0, 0, NOW(), NOW()),
(20, 'Set Khoai Tây Chiên & Xúc Xích Phô Mai Bé Yêu', 'Khoai tây cọng dài chiên giòn ăn kèm xúc xích Đức nhân phô mai tan chảy thơm ngon.', 'https://images.unsplash.com/photo-1576107232684-1279f3908594?w=600', 79000.00, 19, NULL, 0, 0, NOW(), NOW());

-- =========================================================================================
-- 6. BẢNG ORDERS (20 Hóa đơn đặt món với các trạng thái và phương thức thanh toán)
-- =========================================================================================
INSERT INTO orders (order_id, table_id, status, total_price, note, payment_method, created_at, updated_at) VALUES
(1, 5, 'UNPAID', 823000.00, 'Khách dặn lẩu không cho sa tế vì có trẻ em, thịt bò thái mỏng.', NULL, '2026-07-10 11:30:00', '2026-07-10 11:30:00'),
(2, 9, 'UNPAID', 1250000.00, 'Bàn tiệc sinh nhật bé gái, lên món nướng trước rồi mới lên lẩu.', NULL, '2026-07-10 12:00:00', '2026-07-10 12:00:00'),
(3, 13, 'UNPAID', 2150000.00, 'Phòng VIP tiếp khách công ty, cần phục vụ chia món tận bàn và đá lạnh.', NULL, '2026-07-10 12:15:00', '2026-07-10 12:15:00'),
(4, 18, 'UNPAID', 645000.00, 'Bàn ngoài trời sân vườn, xin thêm 2 chén nước mắm tỏi ớt cay.', NULL, '2026-07-10 12:30:00', '2026-07-10 12:30:00'),
(5, 1, 'PAID', 450000.00, 'Khách đã thanh toán qua mã QR PayOS tại quầy thu ngân.', 'BANK_TRANSFER', '2026-07-10 10:00:00', '2026-07-10 11:15:00'),
(6, 2, 'PAID', 789000.00, 'Khách dùng tiền mặt, đã thối lại tiền dư cho khách đầy đủ.', 'CASH', '2026-07-10 10:15:00', '2026-07-10 11:30:00'),
(7, 3, 'PAID', 290000.00, 'Khách cặp đôi, khen món sườn heo BBQ rất mềm và ngon.', 'BANK_TRANSFER', '2026-07-10 10:30:00', '2026-07-10 11:45:00'),
(8, 4, 'PAID', 520000.00, 'Thanh toán bằng chuyển khoản ngân hàng Techcombank thành công.', 'BANK_TRANSFER', '2026-07-10 10:45:00', '2026-07-10 12:00:00'),
(9, 6, 'PAID', 1450000.00, 'Bàn gia đình 6 người, đã áp dụng khuyến mãi giảm 100k combo.', 'CASH', '2026-07-09 18:30:00', '2026-07-09 20:15:00'),
(10, 7, 'PAID', 920000.00, 'Khách đặt bàn trước qua Fanpage, phục vụ đúng giờ.', 'BANK_TRANSFER', '2026-07-09 19:00:00', '2026-07-09 20:45:00'),
(11, 8, 'PAID', 680000.00, 'Khách yêu cầu hóa đơn VAT (đã gửi thông tin cho kế toán).', 'BANK_TRANSFER', '2026-07-09 19:15:00', '2026-07-09 21:00:00'),
(12, 10, 'PAID', 3400000.00, 'Tiệc liên hoan phòng ban, đã tiêu thụ 2 tháp bia Tiger Pha Lê.', 'CASH', '2026-07-09 19:30:00', '2026-07-09 22:00:00'),
(13, 11, 'PAID', 1890000.00, 'Khách quen của quản lý Mai, đã áp dụng chiết khấu 8%.', 'BANK_TRANSFER', '2026-07-09 20:00:00', '2026-07-09 21:30:00'),
(14, 12, 'PAID', 560000.00, 'Khách nước ngoài Hàn Quốc, khen món gỏi bò Thái rất hợp khẩu vị.', 'CASH', '2026-07-09 20:15:00', '2026-07-09 21:15:00'),
(15, 14, 'PAID', 2850000.00, 'Phòng VIP Karaoke, khách uống thêm 2 chai rượu vang Chile.', 'BANK_TRANSFER', '2026-07-08 18:00:00', '2026-07-08 21:30:00'),
(16, 15, 'PAID', 1150000.00, 'Khách thanh toán nhanh bằng tiền mặt 1,200,000 VNĐ.', 'CASH', '2026-07-08 18:30:00', '2026-07-08 20:00:00'),
(17, 16, 'PAID', 740000.00, 'Khách ngồi sân vườn lúc trời mưa nhẹ, đã hỗ trợ chuyển vào mái che.', 'BANK_TRANSFER', '2026-07-08 19:00:00', '2026-07-08 20:30:00'),
(18, 17, 'CANCELLED', 0.00, 'Khách có việc đột xuất phải đi sân bay gấp nên hủy đơn ngay sau khi đặt 5 phút.', NULL, '2026-07-10 09:00:00', '2026-07-10 09:05:00'),
(19, 19, 'CANCELLED', 0.00, 'Khách đặt nhầm bàn số 19 (thực tế khách ngồi bàn số 09) đã hủy và lên đơn lại.', NULL, '2026-07-10 11:00:00', '2026-07-10 11:02:00'),
(20, 20, 'PAID', 145000.00, 'Khách ngồi quầy Bar ăn nhẹ món Salad cá hồi và uống trà đào rồi đi.', 'CASH', '2026-07-10 08:30:00', '2026-07-10 09:15:00');

-- =========================================================================================
-- 7. BẢNG ORDER_DETAIL (20 Chi tiết đơn hàng tương ứng với các hóa đơn trên)
-- =========================================================================================
INSERT INTO order_detail (order_detail_id, order_id, product_id, quantity, price, note) VALUES
(1, 1, 1, 1, 389000.00, 'Lẩu Thái không cay, nước dùng trong cho trẻ em'),
(2, 1, 4, 1, 245000.00, 'Sườn heo cắt miếng nhỏ sẵn cho gia đình'),
(3, 1, 10, 1, 135000.00, 'Cơm rang dòn nhiều hành phi và hải sản'),
(4, 1, 13, 1, 55000.00, 'Rau muống xào chín tới, nhiều tỏi cô đơn'),
(5, 2, 2, 2, 289000.00, 'Thăn bò Úc nướng tái chín vừa (Medium Rare) sốt tiêu đen'),
(6, 2, 3, 1, 650000.00, 'Tôm hùm chẻ đôi hấp bơ tỏi thơm lừng'),
(7, 3, 15, 2, 899000.00, '2 Combo Tiệc Gia Đình BBQ & Lẩu đầy đủ cho 10 người'),
(8, 3, 18, 1, 239000.00, '1 Tháp bia tươi Tiger Pha Lê ướp thật lạnh'),
(9, 4, 8, 1, 260000.00, 'Vịt quay da giòn kèm thêm 1 chén sốt chẻ hành'),
(10, 4, 12, 2, 115000.00, '2 đĩa sụn gà chiên nước mắm tỏi ớt làm món nhậu'),
(11, 4, 17, 3, 49000.00, '3 ly trà đào cam sả ít đá, nhiều đào miếng'),
(12, 5, 4, 1, 245000.00, 'Sườn heo BBQ nướng kỹ phần xương sụn'),
(13, 5, 11, 1, 165000.00, 'Miến xào cua bể dai ngon không bị nát'),
(14, 6, 1, 2, 389000.00, '2 nồi Lẩu Thái hải sản bò Mỹ cho đại gia đình'),
(15, 7, 5, 1, 129000.00, 'Gỏi bò Thái Lan cà pháo vị chua cay chuẩn vị'),
(16, 7, 10, 1, 135000.00, 'Cơm chiên hải sản cho 2 người ăn vừa vặn'),
(17, 8, 9, 1, 320000.00, 'Cá tầm nướng muối ớt sụn giòn vàng đều'),
(18, 8, 16, 4, 45000.00, '4 ly nước cam tươi nguyên chất không đá không đường'),
(19, 12, 15, 3, 899000.00, '3 Combo Tiệc Gia Đình cho liên hoan công ty 15 người'),
(20, 20, 6, 1, 145000.00, 'Salad cá hồi xông khói sốt chanh dây cho khách ngồi quầy bar');

-- =========================================================================================
-- 8. BẢNG BLACK_LIST_TOKEN (20 Token mẫu đã hết hạn hoặc đăng xuất để kiểm thử Bảo mật)
-- =========================================================================================
INSERT INTO black_list_token (token, expires_at, created_at) VALUES
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJvd25lcl9hbiIsImlhdCI6MTcyMDUwMDAwMCwiZXhwIjoxNzIwNTg2NDAwfQ.sample_blacklisted_token_hash_01', '2026-07-09 12:00:00', '2026-07-08 12:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJtYW5hZ2VyX21haSIsImlhdCI6MTcyMDUwMTAwMCwiZXhwIjoxNzIwNTg3NDAwfQ.sample_blacklisted_token_hash_02', '2026-07-09 13:00:00', '2026-07-08 13:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJjYXNoaWVyX2h1bmciLCJpYXQiOjE3MjA1MDIwMDAsImV4cCI6MTcyMDU4ODQwMH0.sample_blacklisted_token_hash_03', '2026-07-09 14:00:00', '2026-07-08 14:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJjaGVmX3R1YW4iLCJpYXQiOjE3MjA1MDMwMDAsImV4cCI6MTcyMDU4OTQwMH0.sample_blacklisted_token_hash_04', '2026-07-09 15:00:00', '2026-07-08 15:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfbGluaCIsImlhdCI6MTcyMDUwNDAwMCwiZXhwIjoxNzIwNTkwNDAwfQ.sample_blacklisted_token_hash_05', '2026-07-09 16:00:00', '2026-07-08 16:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJvd25lcl9hbiIsImlhdCI6MTcyMDUwNTAwMCwiZXhwIjoxNzIwNTkxNDAwfQ.sample_blacklisted_token_hash_06', '2026-07-09 17:00:00', '2026-07-08 17:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJjYXNoaWVyX2xhbiIsImlhdCI6MTcyMDUwNjAwMCwiZXhwIjoxNzIwNTkyNDAwfQ.sample_blacklisted_token_hash_07', '2026-07-09 18:00:00', '2026-07-08 18:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJjaGVmX2xvcbmciLCJpYXQiOjE3MjA1MDcwMDAsImV4cCI6MTcyMDU5MzQwMH0.sample_blacklisted_token_hash_08', '2026-07-09 19:00:00', '2026-07-08 19:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfbmFtIiwiYXQiOjE3MjA1MDgwMDAsImV4cCI6MTcyMDU5NDQwMH0.sample_blacklisted_token_hash_09', '2026-07-09 20:00:00', '2026-07-08 20:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfdHJhbmciLCJpYXQiOjE3MjA1MDkwMDAsImV4cCI6MTcyMDU5NTQwMH0.sample_blacklisted_token_hash_10', '2026-07-09 21:00:00', '2026-07-08 21:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJjaGVmX3RoYW8iLCJpYXQiOjE3MjA1MTAwMDAsImV4cCI6MTcyMDU5NjQwMH0.sample_blacklisted_token_hash_11', '2026-07-09 22:00:00', '2026-07-08 22:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfa2hvYSIsImlhdCI6MTcyMDUxMTAwMCwiZXhwIjoxNzIwNTk3NDAwfQ.sample_blacklisted_token_hash_12', '2026-07-09 23:00:00', '2026-07-08 23:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfdnkiLCJpYXQiOjE3MjA1MTIwMDAsImV4cCI6MTcyMDU5ODQwMH0.sample_blacklisted_token_hash_13', '2026-07-10 00:00:00', '2026-07-09 00:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfcXVhbmciLCJpYXQiOjE3MjA1MTMwMDAsImV4cCI6MTcyMDU5OTQwMH0.sample_blacklisted_token_hash_14', '2026-07-10 01:00:00', '2026-07-09 01:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfaHVvbmciLCJpYXQiOjE3MjA1MTQwMDAsImV4cCI6MTcyMDYwMDQwMH0.sample_blacklisted_token_hash_15', '2026-07-10 02:00:00', '2026-07-09 02:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJjaGVmX2R1YyIsImlhdCI6MTcyMDUxNTAwMCwiZXhwIjoxNzIwNjAxNDAwfQ.sample_blacklisted_token_hash_16', '2026-07-10 03:00:00', '2026-07-09 03:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfdGhhbmciLCJpYXQiOjE3MjA1MTYwMDAsImV4cCI6MTcyMDYwMjQwMH0.sample_blacklisted_token_hash_17', '2026-07-10 04:00:00', '2026-07-09 04:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfbmdvYyIsImlhdCI6MTcyMDUxNzAwMCwiZXhwIjoxNzIwNjAzNDAwfQ.sample_blacklisted_token_hash_18', '2026-07-10 05:00:00', '2026-07-09 05:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfZHV5IiwiYXQiOjE3MjA1MTgwMDAsImV4cCI6MTcyMDYwNDQwMH0.sample_blacklisted_token_hash_19', '2026-07-10 06:00:00', '2026-07-09 06:00:00'),
('eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJzZXJ2ZXJfbmh1bmciLCJpYXQiOjE3MjA1MTkwMDAsImV4cCI6MTcyMDYwNTQwMH0.sample_blacklisted_token_hash_20', '2026-07-10 07:00:00', '2026-07-09 07:00:00');

-- =========================================================================================
-- HOÀN TẤT THÊM DỮ LIỆU MẪU CHUẨN ĐẸP!
-- =========================================================================================
