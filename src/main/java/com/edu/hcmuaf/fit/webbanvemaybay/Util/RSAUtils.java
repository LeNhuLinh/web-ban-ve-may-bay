package com.edu.hcmuaf.fit.webbanvemaybay.Util;

import java.nio.charset.StandardCharsets;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.Signature;
import java.security.spec.X509EncodedKeySpec;
import java.util.Base64;

public class RSAUtils {

    /**
     * Xác thực tính toàn vẹn của dữ liệu bằng chữ ký số RSA (SHA256withRSA)
     * * @param rawData          Chuỗi dữ liệu gốc dạng JSON (ví dụ lấy từ cột snapshot_json)
     * @param base64Signature  Chuỗi chữ ký số dạng Base64 (lấy từ cột signature)
     * @param base64PublicKey  Khóa công khai của người dùng dạng Base64 (lấy từ bảng user_keys)
     * @return true nếu chữ ký hợp lệ và dữ liệu nguyên vẹn, ngược lại trả về false
     */
    public static boolean verifySignature(String rawData, String base64Signature, String base64PublicKey) {
        try {
            // Kiểm tra tính hợp lệ sơ bộ của các tham số đầu vào nhằm tránh lỗi NullPointerException
            if (rawData == null ||
                    base64Signature == null || base64Signature.trim().isEmpty() ||
                    base64PublicKey == null || base64PublicKey.trim().isEmpty()) {
                return false;
            }

            // 1. Loại bỏ các ký tự xuống dòng hoặc khoảng trắng thừa trong chuỗi Public Key và giải mã Base64
            String cleanPublicKey = base64PublicKey.trim().replaceAll("\\s+", "");
            byte[] publicBytes = Base64.getDecoder().decode(cleanPublicKey);

            // 2. Khôi phục lại đối tượng PublicKey từ mảng byte dựa trên định dạng X509
            X509EncodedKeySpec keySpec = new X509EncodedKeySpec(publicBytes);
            KeyFactory keyFactory = KeyFactory.getInstance("RSA");
            PublicKey publicKey = keyFactory.generatePublic(keySpec);

            // 3. Khởi tạo đối tượng Signature với thuật toán SHA256withRSA đồng bộ với Tool Swing
            Signature sig = Signature.getInstance("SHA256withRSA");
            sig.initVerify(publicKey);

            // 4. Nạp dữ liệu thô cần đối chứng dưới dạng byte mã hóa UTF-8
            sig.update(rawData.getBytes(StandardCharsets.UTF_8));

            // 5. Giải mã chuỗi chữ ký số từ Base64 sang mảng byte và tiến hành xác thực toán học
            byte[] signatureBytes = Base64.getDecoder().decode(base64Signature.trim());
            return sig.verify(signatureBytes);

        } catch (Exception e) {
            // In ra lỗi trong bảng điều khiển console để lập trình viên dễ dàng debug khi cấu hình sai thuật toán
            System.err.println("Lỗi xảy ra trong quá trình xác thực chữ ký số RSA: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}