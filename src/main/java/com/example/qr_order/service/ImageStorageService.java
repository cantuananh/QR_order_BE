package com.example.qr_order.service;

import net.coobird.thumbnailator.Thumbnails;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.ByteArrayOutputStream;
import java.util.Base64;

import lombok.extern.slf4j.Slf4j;

@Service
@Slf4j
public class ImageStorageService {

    /**
     * Chuyển đổi và xử lý ảnh sang dạng chuỗi Base64 bất đồng bộ (Lưu trực tiếp vào DB).
     */
    @Async("imageUploadExecutor")
    public void uploadImage(MultipartFile file, String folderName, java.util.function.Consumer<String> onSuccess) {
        if (file == null || file.isEmpty()) {
            return;
        }

        try {
            String imageUrl = processAndToBase64(file);
            if (onSuccess != null) {
                onSuccess.accept(imageUrl);
            }
        } catch (Exception e) {
            log.error("CRITICAL: Failed to process image to Base64. Error: {}", e.getMessage(), e);
        }
    }

    /**
     * Chuyển đổi và xử lý ảnh sang dạng chuỗi Base64 đồng bộ cho ProductService & PromotionService.
     */
    public String uploadImageSync(MultipartFile file, String folderName) {
        if (file == null || file.isEmpty()) {
            return null;
        }

        try {
            return processAndToBase64(file);
        } catch (Exception e) {
            log.error("CRITICAL: Failed to process image to Base64. Error: {}", e.getMessage(), e);
            throw new RuntimeException("Lỗi khi xử lý và lưu trữ ảnh vào Database!");
        }
    }

    private String processAndToBase64(MultipartFile file) throws Exception {
        byte[] buffer;
        String contentType = file.getContentType();
        if (contentType == null || contentType.isEmpty()) {
            contentType = "image/jpeg";
        }

        String lowerType = contentType.toLowerCase();
        // KIỂM TRA ĐỊNH DẠNG: Bỏ qua nén đối với WebP, GIF, SVG, AVIF, HEIC, ICO
        if (lowerType.contains("webp") || lowerType.contains("gif") || lowerType.contains("svg")
                || lowerType.contains("avif") || lowerType.contains("heic") || lowerType.contains("ico")) {
            buffer = file.getBytes();
        } else {
            try {
                ByteArrayOutputStream os = new ByteArrayOutputStream();
                if (lowerType.contains("png")) {
                    // PNG không hỗ trợ outputQuality(0.8) trong ImageIO chuẩn của Java, chỉ resize
                    Thumbnails.of(file.getInputStream())
                            .size(800, 800)
                            .toOutputStream(os);
                } else {
                    // JPG/JPEG hỗ trợ nén chất lượng
                    Thumbnails.of(file.getInputStream())
                            .size(800, 800)
                            .outputQuality(0.8)
                            .toOutputStream(os);
                }
                buffer = os.toByteArray();
            } catch (Exception thumbnailEx) {
                log.warn("Thumbnails processing failed for file format {}: {}. Falling back to raw file bytes.", contentType, thumbnailEx.getMessage());
                // Fallback an toàn: lấy trực tiếp mảng byte của file gốc nếu Thumbnailator không đọc/nén được
                buffer = file.getBytes();
            }
        }

        String base64String = Base64.getEncoder().encodeToString(buffer);
        return "data:" + contentType + ";base64," + base64String;
    }
}
