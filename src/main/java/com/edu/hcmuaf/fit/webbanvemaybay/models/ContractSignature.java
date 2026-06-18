package com.edu.hcmuaf.fit.webbanvemaybay.models;

import java.time.LocalDateTime;

public class ContractSignature {
    private int id;
    private int contractId;    // tương ứng với cột contract_id (mã đơn đặt vé)
    private long userKeyId;    // tương ứng với cột user_key_id (mã khóa của user)
    private String snapshotJson; // tương ứng với cột snapshot_json (dữ liệu đóng băng lúc ký)
    private String snapshotHash; // tương ứng với cột snapshot_hash
    private String signature;    // tương ứng với cột signature (chuỗi Base64 ký từ client)
    private LocalDateTime signedAt; // tương ứng với cột signed_at

    // Hàm khởi tạo không tham số (Bắt buộc cho JDBI mapToBean)
    public ContractSignature() {}

    // Getter và Setter cho các thuộc tính
    public long getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getContractId() {
        return contractId;
    }

    public void setContractId(int contractId) {
        this.contractId = contractId;
    }

    public long getUserKeyId() {
        return userKeyId;
    }

    public void setUserKeyId(long userKeyId) {
        this.userKeyId = userKeyId;
    }

    public String getSnapshotJson() {
        return snapshotJson;
    }

    public void setSnapshotJson(String snapshotJson) {
        this.snapshotJson = snapshotJson;
    }

    public String getSnapshotHash() {
        return snapshotHash;
    }

    public void setSnapshotHash(String snapshotHash) {
        this.snapshotHash = snapshotHash;
    }

    public String getSignature() {
        return signature;
    }

    public void setSignature(String signature) {
        this.signature = signature;
    }

    public LocalDateTime getSignedAt() {
        return signedAt;
    }

    public void setSignedAt(LocalDateTime signedAt) {
        this.signedAt = signedAt;
    }
}