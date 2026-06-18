package com.edu.hcmuaf.fit.webbanvemaybay.models;

import java.util.Date;

public class DatVe {
    private int id;
    private int idUser;
    private int soLuong;
    private int idVe;
    private String ngayDat;

    // Các thuộc tính map với bảng contract_signatures thông qua câu lệnh JOIN
    private String contractSignature; // Map với cột cs.signature
    private String snapshotJson;      // Map với cột cs.snapshot_json
    private long userKeyId;           // Map với cột cs.user_key_id

    public DatVe() {}

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdUser() {
        return idUser;
    }

    public void setIdUser(int idUser) {
        this.idUser = idUser;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    public int getIdVe() {
        return idVe;
    }

    public void setIdVe(int idVe) {
        this.idVe = idVe;
    }

    public String getNgayDat() {
        return ngayDat;
    }

    public void setNgayDat(String ngayDat) {
        this.ngayDat = ngayDat;
    }

    // =========================================================================
    // PHƯƠNG THỨC GETTER VÀ SETTER CHO CÁC THUỘC TÍNH CHỮ KÝ SỐ (MỚI BỔ SUNG)
    // =========================================================================

    public String getContractSignature() {
        return contractSignature;
    }

    public void setContractSignature(String contractSignature) {
        this.contractSignature = contractSignature;
    }

    public String getSnapshotJson() {
        return snapshotJson;
    }

    public void setSnapshotJson(String snapshotJson) {
        this.snapshotJson = snapshotJson;
    }

    public long getUserKeyId() {
        return userKeyId;
    }

    public void setUserKeyId(long userKeyId) {
        this.userKeyId = userKeyId;
    }
}