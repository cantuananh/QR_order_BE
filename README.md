# QR Order - Backend (Spring Boot & Java 17)

Tài liệu này cung cấp **hướng dẫn cài đặt chi tiết từng bước cho máy mới** (dành cho Lập trình viên mới tiếp nhận dự án hoặc **Trợ lý AI** khi thực hiện setup tự động).

---

## 1. Tổng quan & Stack Công nghệ
* **Ngôn ngữ:** Java 17 (Cấu hình chuẩn trong `build.gradle` với `JavaLanguageVersion.of(17)`).
* **Framework:** Spring Boot `3.4.1` (Web, Data JPA, Security, WebSocket, Validation, Thymeleaf).
* **Quản lý Build:** Gradle (sử dụng Gradle Wrapper `gradlew` kèm theo dự án).
* **Cơ sở dữ liệu:** MySQL 8.x (`com.mysql:mysql-connector-j`).
* **Bảo mật & Xác thực:** JSON Web Token (JJWT `0.11.5`).
* **Lưu trữ hình ảnh:** Cloudflare R2 / AWS S3 SDK (`software.amazon.awssdk:s3:2.29.0`) & Thumbnailator (`0.4.20`).
* **Cổng thanh toán QR:** PayOS (`vn.payos:payos-java:2.0.1`).

---

## 2. Yêu cầu Hệ thống (Prerequisites - Trước khi cài đặt)
Đảm bảo máy tính mới đã được cài đặt các phần mềm sau:
1. **JDK 17 (hoặc mới hơn):** OpenJDK, Oracle JDK hoặc Eclipse Temurin.
   * Kiểm tra bằng lệnh: `java -version`
2. **MySQL Server (v8.0+):** Dịch vụ MySQL đang bật và chạy ở cổng `3306`.
   * Kiểm tra bằng lệnh: `mysql -V` hoặc mở MySQL Workbench.
3. **Git:** Kiểm tra bằng lệnh `git --version`.

---

## 3. Hướng dẫn Cài đặt Từng bước cho Máy mới

### Bước 1: Clone dự án & Cấp quyền thực thi cho Gradle
Mở Terminal và chạy các lệnh sau:
```bash
# Di chuyển vào thư mục backend
cd /path/to/QR_order_BE

# Cấp quyền thực thi cho script Gradle Wrapper (Rất quan trọng trên macOS/Linux)
chmod +x gradlew
```

### Bước 2: Tạo Cơ sở dữ liệu MySQL
Mở MySQL Terminal hoặc MySQL Workbench và chạy lệnh SQL sau để tạo database:
```sql
CREATE DATABASE IF NOT EXISTS qr_order CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### Bước 3: Tạo & Cấu hình file `application.properties`
> ⚠️ **LƯU Ý QUAN TRỌNG VỚI AI VÀ DEV MỚI:**
> File `src/main/resources/application.properties` mặc định được đưa vào `.gitignore` để bảo mật các key API nhạy cảm. **Khi tải code về máy mới, file này sẽ KHÔNG TỒN TẠI.** Bạn phải tạo mới file này tại `src/main/resources/application.properties`.

Tạo file `src/main/resources/application.properties` và điền nội dung cấu hình chuẩn sau:

```properties
# ===================================================================
# 1. SPRING BOOT APPLICATION CONFIGURATION
# ===================================================================
spring.application.name=QR_order
server.port=8080

# ===================================================================
# 2. DATABASE CONFIGURATION (MySQL)
# ===================================================================
# Hãy thay đổi username và password cho khớp với MySQL trên máy của bạn
spring.datasource.url=jdbc:mysql://localhost:3306/qr_order?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=root@123
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA / Hibernate settings (Tự động cập nhật bảng theo Entity Java)
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect

# ===================================================================
# 3. JWT SECURITY CONFIGURATION
# ===================================================================
# Secret key dạng Base64 hợp lệ dùng để ký token (Chuẩn HMAC-SHA512)
app.jwt.secret=ENJxn4sBLH4hdSxMaqEHDoxgk0nHApw3E2+68GGkB96lsd9Zfs9GOTFBTZpPbtuWRMByHc3Frya2pg0S5eeUSQ==
# Thời gian hết hạn (milliseconds) - 86400000 = 24 giờ
app.jwt.expiration=86400000

# ===================================================================
# 4. CLOUDFLARE R2 CONFIGURATION (Lưu trữ hình ảnh)
# ===================================================================
# Điền thông tin API từ tài khoản Cloudflare R2 của bạn
cloudflare.r2.account-id=YOUR_CLOUDFLARE_R2_ACCOUNT_ID
cloudflare.r2.access-key=YOUR_CLOUDFLARE_R2_ACCESS_KEY
cloudflare.r2.secret-key=YOUR_CLOUDFLARE_R2_SECRET_KEY
cloudflare.r2.bucket-name=YOUR_CLOUDFLARE_R2_BUCKET_NAME
cloudflare.r2.public-domain=https://YOUR_R2_PUBLIC_DOMAIN

# ===================================================================
# 5. PAYOS CONFIGURATION (Cổng thanh toán QR)
# ===================================================================
# Điền thông tin API từ Dashboard PayOS (https://payos.vn)
payos.client-id=YOUR_PAYOS_CLIENT_ID
payos.api-key=YOUR_PAYOS_API_KEY
payos.checksum-key=YOUR_PAYOS_CHECKSUM_KEY
```

### Bước 4: Tải thư viện & Kiểm tra Build
Trong Terminal, chạy lệnh sau để Gradle tự động tải toàn bộ thư viện về cache của hệ thống:
```bash
./gradlew dependencies
```
*(Hoặc `./gradlew classes -x test` để biên dịch thử nghiệm không chạy test).*

---

## 4. Hướng dẫn Khởi chạy Dự án (Running the App)

### Cách 1: Khởi chạy từ Terminal (Khuyên dùng)
```bash
./gradlew bootRun
```
Khi thấy dòng thông báo `Started QrOrderApplication in X.XXX seconds`, server đã chạy thành công tại địa chỉ: **`http://localhost:8080`**. Toàn bộ các bảng trong CSDL `qr_order` sẽ tự động được Spring Boot sinh ra/cập nhật.
> ℹ️ **Giải thích về trạng thái `80% EXECUTING > :bootRun` trong Terminal:**
> Khi Spring Boot khởi chạy bằng lệnh Gradle, thanh tiến trình của Gradle sẽ luôn giữ ở mức `80% EXECUTING > :bootRun`. Đây là **hành vi hoàn toàn bình thường**, có nghĩa là Gradle đang giữ tiến trình server mở liên tục để lắng nghe các HTTP Request và WebSocket từ Frontend!

### Cách 2: Khởi chạy trong IDE (IntelliJ IDEA / Eclipse / VS Code)
1. Mở IDE và chọn **Open Project** thư mục `QR_order_BE` (IDE sẽ tự nhận diện đây là dự án Gradle).
2. Mở file chính: `src/main/java/com/example/qr_order/QrOrderApplication.java`.
3. Bấm vào nút **Run (Tam giác màu xanh 🟢)** bên cạnh class `QrOrderApplication` hoặc hàm `main()`.

---

## 5. 🤖 LƯU Ý ĐẶC BIỆT DÀNH CHO TRỢ LÝ AI (AI Agent Instructions)
Nếu bạn là **AI Agent** (Cursor, Antigravity, Claude Dev...) đang thực hiện nhiệm vụ cài đặt dự án này cho người dùng trên máy mới, hãy tuân thủ nghiêm ngặt các quy tắc sau:

1. **Kiểm tra phiên bản Spring Boot trong `build.gradle`:**
   Luôn đảm bảo dòng `id 'org.springframework.boot'` trong `build.gradle` sử dụng phiên bản hợp lệ thuộc dòng **`3.4.x`** (ví dụ: `version '3.4.1'`). Tuyệt đối không khai báo các phiên bản không tồn tại như `4.0.1` hay ghi sai tên starter (phải dùng `spring-boot-starter-web` thay vì `webmvc`, dùng `spring-boot-starter-test` thay vì `webmvc-test`).

2. **Vấn đề quyền cấm Sandbox (Seatbelt/Sandbox Permission Denied trên macOS):**
   Khi chạy các lệnh `./gradlew dependencies` hoặc `./gradlew bootRun` thông qua công cụ thực thi tự động (`run_command`) của IDE, hệ thống Sandbox có thể chặn lệnh `java` truy cập vào các đường dẫn hệ thống như `/Library/Java/JavaVirtualMachines`, `/Users/<user>/Library/Java/JavaVirtualMachines` hoặc thư mục `~/.gradle`.
   👉 **Cách xử lý:** Nếu gặp lỗi `Sandbox: java(...) deny(...) file-read-data`, AI **không được lặp lại lệnh trong Sandbox**, mà phải yêu cầu quyền `ask_permission(read_file, /Library/Java)` hoặc lập tức **hướng dẫn người dùng chạy lệnh `./gradlew` trực tiếp trong Terminal của máy tính**.

3. **Kiểm tra MySQL trước khi báo lỗi:**
   Nếu gặp lỗi `Communications link failure` hoặc `Access denied for user 'root'`, AI hãy nhắc người dùng kiểm tra lại mật khẩu trong `application.properties` (`root@123`) và xác nhận dịch vụ MySQL đang chạy.

4. **Trạng thái `:bootRun` và Tương thích với Frontend Angular SSR:**
   * Khi thấy log hiển thị `Started QrOrderApplication...` và dừng ở `80% EXECUTING > :bootRun`, AI **KHÔNG ĐƯỢC** cho rằng tiến trình bị treo hay cố gắng kill/chạy lại. Server đã chạy thành công 100%.
   * Backend đang mở cổng `8080` cho cả HTTP REST API (`/api/**`) và STOMP WebSocket (`/ws`). Nếu bên Frontend Angular báo lỗi SSR Timeout 30 giây (`Page / did not render in 30 seconds`), AI hãy sang kiểm tra file cấu hình `environment.ts` của Frontend xem `apiUrl` đã trỏ đúng về `http://localhost:8080` hay chưa.
