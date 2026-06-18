package com.edu.hcmuaf.fit.webbanvemaybay.dao;

import com.edu.hcmuaf.fit.webbanvemaybay.models.DatVe;
import org.jdbi.v3.core.Jdbi;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.List;

public class VeDaDatDAO extends DBContext {

    public boolean addVeDaDat(DatVe datVe) {
        try {
            Jdbi jdbi = get();
            int soLuong = jdbi.withHandle(h -> {
                String q = "insert into ve_da_dat(id, id_user, so_luong, id_ve, ngay_dat) " +
                        "values (:id, :idUser, :soLuong, :idVe, :ngayDat)";
                return h.createUpdate(q).bindBean(datVe).execute();
            });
            return soLuong > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<DatVe> getAllVeDaDatByUser(int idUser) {
        try {
            Jdbi jdbi = get();
            List<DatVe> listVeDaDat = jdbi.withHandle(h -> {
                String q = "SELECT vdd.*, " +
                        "       cs.signature AS contractSignature, " +
                        "       cs.snapshot_json AS snapshotJson, " +
                        "       cs.user_key_id AS userKeyId " +
                        "FROM ve_da_dat vdd " +
                        "LEFT JOIN contract_signatures cs ON vdd.id = cs.contract_id " +
                        "WHERE vdd.id_user = :idUser " +
                        "ORDER BY vdd.id DESC";

                return h.createQuery(q)
                        .bind("idUser", idUser)
                        .mapToBean(DatVe.class)
                        .list();
            });
            return listVeDaDat;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean remoteVeById(String idVe, int idUser) {
        try {
            Jdbi jdbi = get();
            int soLuong = jdbi.withHandle(h -> {
                String q = "delete from ve_da_dat where id_ve = :idVe and id_user = :idUser";
                return h.createUpdate(q).bind("idVe", idVe).bind("idUser", idUser).execute();
            });
            return soLuong > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean addVeKemChuKySo(DatVe datVe, String signatureValue, String snapshotJson, long userKeyId) {
        try {
            Jdbi jdbi = get();
            return jdbi.inTransaction(h -> {
                String qOrder = "insert into ve_da_dat(id_user, so_luong, id_ve, ngay_dat) " +
                        "values (:idUser, :soLuong, :idVe, :ngayDat)";

                int generatedId = h.createUpdate(qOrder)
                        .bindBean(datVe)
                        .executeAndReturnGeneratedKeys("id")
                        .mapTo(Integer.class)
                        .one();

                if (signatureValue != null && !signatureValue.trim().isEmpty()) {
                    // ← THÊM snapshot_hash vào query
                    String qSig = "insert into contract_signatures(contract_id, user_key_id, snapshot_json, snapshot_hash, signature, signed_at) " +
                            "values (:contractId, :userKeyId, :snapshotJson, :snapshotHash, :signature, NOW())";

                    h.createUpdate(qSig)
                            .bind("contractId", generatedId)
                            .bind("userKeyId", userKeyId)
                            .bind("snapshotJson", snapshotJson)
                            .bind("snapshotHash", sha256(snapshotJson))  // ← tính SHA-256
                            .bind("signature", signatureValue)
                            .execute();
                }

                return true;
            });
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Hàm tính SHA-256
    private String sha256(String input) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder hex = new StringBuilder();
            for (byte b : hash) {
                hex.append(String.format("%02x", b));
            }
            return hex.toString();
        } catch (Exception e) {
            return "";
        }
    }
}