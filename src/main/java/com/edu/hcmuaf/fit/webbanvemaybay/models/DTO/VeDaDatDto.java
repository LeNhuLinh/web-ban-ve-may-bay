package com.edu.hcmuaf.fit.webbanvemaybay.models.DTO;

public class VeDaDatDto {
    private VeDto veDto;
    private int soLuong;

    // Thuộc tính mới lưu trữ trạng thái kiểm tra chữ ký số
    // 0 = Chưa bảo mật bằng chữ ký số
    // 1 = Chữ ký số HỢP LỆ (Dữ liệu an toàn, trùng khớp 100% với CSDL)
    // 2 = CẢNH BÁO (Dữ liệu trong CSDL đã bị chỉnh sửa hoặc can thiệp trái phép sau khi ký)
    private int signatureStatus;

    public VeDto getVeDto() {
        return veDto;
    }

    public void setVeDto(VeDto veDto) {
        this.veDto = veDto;
    }

    public int getSoLuong() {
        return soLuong;
    }

    public void setSoLuong(int soLuong) {
        this.soLuong = soLuong;
    }

    // Getter cho signatureStatus
    public int getSignatureStatus() {
        return signatureStatus;
    }

    // Setter cho signatureStatus
    public void setSignatureStatus(int signatureStatus) {
        this.signatureStatus = signatureStatus;
    }
}