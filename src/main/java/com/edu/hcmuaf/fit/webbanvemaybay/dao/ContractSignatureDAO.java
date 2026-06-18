package com.edu.hcmuaf.fit.webbanvemaybay.dao;

import com.edu.hcmuaf.fit.webbanvemaybay.Util.RSAUtils;
import com.edu.hcmuaf.fit.webbanvemaybay.models.ContractSignature;
import org.jdbi.v3.core.Jdbi;

public class ContractSignatureDAO extends   DBContext {

    public boolean addSignature(ContractSignature cs) {
        try {
            Jdbi jdbi = get();
            int rowsAffected = jdbi.withHandle(h -> {
                // Câu lệnh INSERT tương thích 100% với cấu trúc bảng thực tế của bạn
                String sql = "INSERT INTO contract_signatures (contract_id, user_key_id, snapshot_json, snapshot_hash, signature, signed_at) " +
                        "VALUES (:contractId, :userKeyId, :snapshotJson, :snapshotHash, :signature, :signedAt)";

                return h.createUpdate(sql)
                        .bindBean(cs) // Tự động lấy dữ liệu từ các hàm getContractId(), getSignature(),...
                        .execute();
            });
            return rowsAffected > 0;
        } catch (Exception e) {
            System.err.println("Lỗi xảy ra khi lưu chữ ký số vào CSDL: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    public boolean verifySignatureForContract(int contractId) {
        try {
            Jdbi jdbi = get();
            return jdbi.withHandle(h -> {
                // Lấy chữ ký + snapshot + public key
                String sql = "SELECT cs.snapshot_json, cs.signature, uk.public_key " +
                        "FROM contract_signatures cs " +
                        "JOIN user_keys uk ON cs.user_key_id = uk.id " +
                        "WHERE cs.contract_id = :contractId LIMIT 1";

                return h.createQuery(sql)
                        .bind("contractId", contractId)
                        .map((rs, ctx) -> {
                            String snapshotJson = rs.getString("snapshot_json");
                            String signature    = rs.getString("signature");
                            String publicKey    = rs.getString("public_key");
                            return RSAUtils.verifySignature(snapshotJson, signature, publicKey);
                        })
                        .findFirst()
                        .orElse(false); // Không có chữ ký = chưa ký
            });
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}