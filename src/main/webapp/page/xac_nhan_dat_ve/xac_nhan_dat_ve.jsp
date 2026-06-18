<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Xác nhận đặt vé máy bay</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/page/xac_nhan_dat_ve/xac_nhan_dat_ve.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/layout/StyleHeader.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/layout/StyleFooter.css">
</head>
<body>
<%@include file="../../layout/Header.jsp" %>

<%
    String message = (String) request.getAttribute("message");
    if (message != null) {
%>
<script>
    alert("<%= message %>")
</script>
<%
    }
%>

<div class="checkout-wrapper">
    <h1 class="checkout-page-title">Xác Nhận Đặt Vé</h1>

    <div class="checkout-container">

        <div class="checkout-card flight-card">
            <div class="card-header">
                <span class="airline-brand">✈ ${requestScope.veInfo.hangBay}</span>
                <span class="ticket-price-badge">${requestScope.veInfo.gia} VNĐ / vé</span>
            </div>

            <div class="flight-route-display">
                <div class="route-node text-right">
                    <div class="route-time">${requestScope.veInfo.thoiGianKhoiHanh}</div>
                    <div class="route-station">${requestScope.veInfo.sanBayDi}</div>
                </div>

                <div class="route-divider">
                    <span class="dot"></span>
                    <div class="line"></div>
                    <span class="plane-icon">✈</span>
                    <div class="line"></div>
                    <span class="dot"></span>
                </div>

                <div class="route-node text-left">
                    <div class="route-time">${requestScope.veInfo.thoiGianHaCanh}</div>
                    <div class="route-station">${requestScope.veInfo.sanBayDen}</div>
                </div>
            </div>
        </div>

        <div class="checkout-card options-card">
            <form action="${pageContext.request.contextPath}/DatVeController" method="post" id="updateForm">
                <input type="hidden" name="idVe" value="${requestScope.veInfo.idVe}">

                <div class="option-group quantity-group">
                    <label>Số lượng:</label>
                    <input type="number" name="soLuong" value="${requestScope.soLuong}" min="1" step="1" required data-booking-quantity class="qty-input">
                </div>

                <div class="option-group voucher-group">
                    <div class="group-heading">
                        <span>Mã giảm giá (Voucher)</span>
                        <span data-selected-voucher class="selected-highlight">Chưa chọn</span>
                    </div>

                    <div class="voucher-scroll-list">
                        <label class="voucher-option is-empty">
                            <input type="radio" name="voucherCode" value="" data-voucher-radio data-type="none" ${empty requestScope.voucherCode ? 'checked' : ''}>
                            <span>
                                <strong>Không dùng voucher</strong>
                                <small>Giữ nguyên giá vé</small>
                            </span>
                        </label>

                        <label class="voucher-option">
                            <input type="radio" name="voucherCode" value="FLIGHT50K" data-voucher-radio data-type="fixed" data-value="50000" data-max="50000" data-min="1500000" ${requestScope.voucherCode == 'FLIGHT50K' ? 'checked' : ''}>
                            <span>
                                <strong>Giảm 50.000đ</strong>
                                <small>Đơn từ 1.500.000đ</small>
                            </span>
                        </label>

                        <label class="voucher-option">
                            <input type="radio" name="voucherCode" value="BAY100K" data-voucher-radio data-type="fixed" data-value="100000" data-max="100000" data-min="3000000" ${requestScope.voucherCode == 'BAY100K' ? 'checked' : ''}>
                            <span>
                                <strong>Giảm 100.000đ</strong>
                                <small>Đơn từ 3.000.000đ</small>
                            </span>
                        </label>

                        <label class="voucher-option">
                            <input type="radio" name="voucherCode" value="WEEKEND5" data-voucher-radio data-type="percent" data-value="5" data-max="150000" data-min="2000000" ${requestScope.voucherCode == 'WEEKEND5' ? 'checked' : ''}>
                            <span>
                                <strong>Giảm 5%</strong>
                                <small>Tối đa 150.000đ, đơn từ 2.000.000đ</small>
                            </span>
                        </label>

                        <label class="voucher-option">
                            <input type="radio" name="voucherCode" value="VNA200K" data-voucher-radio data-type="fixed" data-value="200000" data-max="200000" data-min="5000000" data-airline="Vietnam Airlines" ${requestScope.voucherCode == 'VNA200K' ? 'checked' : ''}>
                            <span>
                                <strong>Vietnam Airlines -200.000đ</strong>
                                <small>Đơn từ 5tr, chỉ áp dụng vé Vietnam Airlines</small>
                            </span>
                        </label>
                    </div>
                </div>

                <div class="option-group reward-group">
                    <div class="group-heading">
                        <span>Đổi điểm thưởng</span>
                        <span class="reward-balance">Đang có ${requestScope.diemThuong} điểm</span>
                    </div>
                    <div class="reward-input-wrapper">
                        <input type="number" name="diemDoi" value="${requestScope.diemDoi}" min="0" max="${requestScope.diemThuong}" step="1" data-reward-input class="qty-input">
                        <span class="reward-rate-note">(1 điểm = ${requestScope.giaTriMotDiem} đồng)</span>
                    </div>
                </div>

                <button type="submit" class="btn-outline-update" style="display: none;">Cập nhật lại giá</button>
            </form>
        </div>

        <div class="checkout-card summary-card">

            <c:if test="${requestScope.errorOrder != null}">
                <div style="color: #d9534f; background-color: #fdf7f7; border: 1px solid #d9534f; padding: 10px; margin-bottom: 15px; border-radius: 4px; font-weight: bold; font-size: 13px;">
                    ⚠ ${requestScope.errorOrder}
                </div>
            </c:if>

            <div class="summary-details">
                <div id="voucher-summary-section" class="summary-row text-success" style="display: ${not empty requestScope.voucherCode ? 'flex' : 'none'};">
                    <span id="voucher-summary-title">✓ Mã ${requestScope.voucherCode} <c:if test="${requestScope.ptGiam > 0}">(giảm ${requestScope.ptGiam}%)</c:if></span>
                    <span id="voucher-summary-discount">-${requestScope.giamGia} đ</span>
                </div>

                <div id="reward-summary-section" class="summary-row text-success" style="display: ${requestScope.diemDoi > 0 ? 'flex' : 'none'};">
                    <span id="reward-summary-title">Đổi ${requestScope.diemDoi} điểm thưởng</span>
                    <span id="reward-summary-discount">-${requestScope.giamGiaDiem} đ</span>
                </div>

                <div class="summary-row text-muted mt-2 border-top-dash">
                    <span>Điểm thưởng nhận được:</span>
                    <span data-reward-earn>${requestScope.diemDuKienNhan} điểm</span>
                </div>
            </div>

            <div class="grand-total-row">
                <span class="total-label">Tổng thanh toán:</span>
                <span class="total-amount" data-total-payment data-unit-price="${requestScope.veInfo.gia}" data-reward-point-value="${requestScope.giaTriMotDiem}">${requestScope.tongGia}</span>
            </div>

            <form action="${pageContext.request.contextPath}/DatVeController" method="post" class="final-checkout-form" id="formThanhToanChinhThuc">
                <input type="hidden" name="action" value="confirmCheckout">
                <input type="hidden" name="idVe" value="${requestScope.veInfo.idVe}">
                <input type="hidden" name="soLuong" value="${requestScope.soLuong}" data-payment-quantity>
                <input type="hidden" name="voucherCode" value="${requestScope.voucherCode}">
                <input type="hidden" name="diemDoi" value="${requestScope.diemDoi}" data-payment-reward>
                <input type="hidden" name="rawDataToSign" id="rawDataToSign" value="">
                <c:choose>
                    <c:when test="${requestScope.hasActiveKey}">
                        <div style="background: #f4f9f4; padding: 15px; border-radius: 6px; margin: 15px 0; border: 1px dashed #5cb85c; text-align: left;">
                            <h4 style="color: #4cae4c; margin: 0 0 8px 0; font-size: 15px;" Xác Thực Bằng Chữ Ký Số (Sử dụng Tool Offline)</h4>

                            <p style="font-size: 12px; color: #333; margin: 8px 0 5px 0;">
                                <strong>Bước 1:</strong> Tải file thông tin đơn hàng dạng JSON về máy tính cá nhân của bạn:
                            </p>
                            <button type="button" onclick="downloadOrderJson()" style="background: #3498db; color: white; border: none; padding: 7px 14px; border-radius: 4px; cursor: pointer; font-size: 12px; font-weight: bold; transition: 0.2s;">
                                TẢI FILE ĐƠN HÀNG (.JSON)
                            </button>

                            <p style="font-size: 12px; color: #333; margin: 15px 0 6px 0;">
                                <strong>Bước 2:</strong> Mở phần mềm <strong>Digital Signature Tool</strong> trên máy tính của bạn, nạp file đơn hàng vừa tải, chọn tệp <code>Private Key</code> để ký.
                                <br><small style="color: #7f8c8d;">(Nếu chưa có phần mềm ký số, <a href="${pageContext.request.contextPath}/access/tools/DigitalSignatureTool.jar" style="color: #2980b9; font-weight: bold; text-decoration: underline;">bấm vào đây để tải về</a>)</small>
                            </p>

                            <p style="font-size: 12px; color: #333; margin: 10px 0 5px 0;">
                                <strong>Bước 3:</strong> Copy chuỗi kết quả chữ ký (Base64) hiển thị trên Tool và dán vào ô bên dưới:
                            </p>
                            <textarea name="clientSignature" id="clientSignature" rows="4" style="width: 100%; font-family: monospace; padding: 8px; font-size: 11px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box;" placeholder="Dán chuỗi chữ ký số (Base64) sinh ra từ Tool Swing của bạn vào đây..." required></textarea>
                        </div>

                        <button class="btn-checkout-massive" type="submit">XÁC NHẬN THANH TOÁN GIAO DỊCH</button>
                    </c:when>

                    <c:otherwise>
                        <div style="background: #fdf7f7; padding: 12px; border-radius: 6px; margin: 15px 0; border: 1px dashed #d9534f; text-align: left;">
                            <h4 style="color: #d9534f; margin: 0 0 5px 0; font-size: 14px;"> Tài Khoản Chưa Có Khóa Bảo Mật</h4>
                            <p style="font-size: 12px; color: #666;">Hệ thống yêu cầu xác thực bằng chữ ký số để bảo vệ hóa đơn. Vui lòng cập nhật khóa công khai trước khi tiếp tục.</p>
                            <a href="${pageContext.request.contextPath}/ThongTinKhachHangController" style="color: #337ab7; font-weight: bold; font-size: 12px; text-decoration: underline;">Đến trang Cài đặt Khóa bảo mật &rarr;</a>
                        </div>
                        <button class="btn-checkout-massive" type="button" disabled style="background-color: #cccccc; cursor: not-allowed;">THANH TOÁN BỊ KHÓA</button>
                    </c:otherwise>
                </c:choose>
            </form>
        </div>

    </div>
</div>

<%@ include file="../../layout/Footer.jsp" %>

<script>
    var globalTotal = 0;


    function downloadOrderJson() {
        var userId = '${sessionScope.user.id}';
        var idVe = '${requestScope.veInfo.idVe}';
        var quantity = document.querySelector('[data-booking-quantity]').value;

        var orderData = {
            userId: userId,
            ticketId: idVe,
            quantity: parseInt(quantity, 10),
            totalPrice: globalTotal
        };

        var jsonString = JSON.stringify(orderData);

        document.getElementById('rawDataToSign').value = jsonString;

        var blob = new Blob([jsonString], { type: "application/json;charset=utf-8;" });
        var link = document.createElement("a");
        link.href = URL.createObjectURL(blob);
        link.download = "Ve_May_bay" + idVe + ".json";
        link.style.display = 'none';
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
    }

    document.addEventListener('DOMContentLoaded', function () {
        var quantityInput = document.querySelector('[data-booking-quantity]');
        var rewardInput = document.querySelector('[data-reward-input]');
        var paymentQuantityInput = document.querySelector('[data-payment-quantity]');
        var paymentRewardInput = document.querySelector('[data-payment-reward]');
        var paymentVoucherInput = document.querySelector('input[type="hidden"][name="voucherCode"]');
        var totalElement = document.querySelector('[data-total-payment]');
        var rewardEarnElement = document.querySelector('[data-reward-earn]');

        var voucherRadios = document.querySelectorAll('[data-voucher-radio]');
        var selectedVoucherText = document.querySelector('[data-selected-voucher]');

        var voucherSummarySection = document.getElementById('voucher-summary-section');
        var voucherSummaryTitle = document.getElementById('voucher-summary-title');
        var voucherSummaryDiscount = document.getElementById('voucher-summary-discount');

        var rewardSummarySection = document.getElementById('reward-summary-section');
        var rewardSummaryTitle = document.getElementById('reward-summary-title');
        var rewardSummaryDiscount = document.getElementById('reward-summary-discount');

        if (!quantityInput || !totalElement) {
            return;
        }

        var diemThuong = parseInt('${requestScope.diemThuong}', 10) || 0;
        var ticketAirline = '${requestScope.veInfo.hangBay}';

        function parseMoney(value) {
            return Number(String(value).replace(/[^\d]/g, '')) || 0;
        }

        function formatMoney(value) {
            return new Intl.NumberFormat('vi-VN').format(Math.max(Math.floor(value), 0)) + ' đồng';
        }

        function updateBookingTotal() {
            var quantity = parseInt(quantityInput.value, 10);
            if (isNaN(quantity) || quantity < 1) {
                quantity = 1;
                quantityInput.value = quantity;
            }

            var unitPrice = parseMoney(totalElement.dataset.unitPrice);
            var subtotal = unitPrice * quantity;

            var selectedRadio = null;
            var emptyRadio = null;

            voucherRadios.forEach(function (radio) {
                var option = radio.closest('.voucher-option');
                if (radio.dataset.type === 'none') {
                    emptyRadio = radio;
                    return;
                }

                var minOrder = parseMoney(radio.dataset.min);
                var airlineLimit = radio.dataset.airline || '';
                var isAvailable = subtotal >= minOrder && (!airlineLimit || ticketAirline.indexOf(airlineLimit) !== -1);

                radio.disabled = !isAvailable;
                if (option) {
                    option.classList.toggle('is-disabled', !isAvailable);
                }

                if (!isAvailable && radio.checked) {
                    radio.checked = false;
                }
            });

            var anyChecked = false;
            voucherRadios.forEach(function (radio) {
                if (radio.checked) {
                    anyChecked = true;
                    selectedRadio = radio;
                }
            });

            if (!anyChecked && emptyRadio) {
                emptyRadio.checked = true;
                selectedRadio = emptyRadio;
            }

            voucherRadios.forEach(function (radio) {
                var option = radio.closest('.voucher-option');
                if (option) {
                    option.classList.toggle('is-selected', radio.checked);
                }
            });

            var voucherDiscount = 0;
            if (selectedRadio && selectedRadio.dataset.type !== 'none') {
                var val = parseMoney(selectedRadio.dataset.value);
                var maxDiscount = parseMoney(selectedRadio.dataset.max);
                if (selectedRadio.dataset.type === 'percent') {
                    voucherDiscount = subtotal * val / 100;
                } else {
                    voucherDiscount = val;
                }
                voucherDiscount = Math.min(Math.min(voucherDiscount, maxDiscount), subtotal);
            }

            if (selectedVoucherText) {
                selectedVoucherText.textContent = (selectedRadio && selectedRadio.value) ? selectedRadio.value : 'Chưa chọn';
            }

            if (voucherDiscount > 0) {
                voucherSummarySection.style.display = 'flex';
                var pctText = selectedRadio.dataset.type === 'percent' ? ' (giảm ' + selectedRadio.dataset.value + '%)' : '';
                voucherSummaryTitle.textContent = '✓ Đã áp dụng mã ' + selectedRadio.value + pctText;
                voucherSummaryDiscount.textContent = '-' + formatMoney(voucherDiscount);
            } else {
                voucherSummarySection.style.display = 'none';
            }

            var tongSauVoucher = subtotal - voucherDiscount;
            var rewardPointValue = Number(totalElement.dataset.rewardPointValue) || 1000;
            var maxRewardPoints = Math.min(diemThuong, Math.floor((tongSauVoucher * 0.1) / rewardPointValue));

            if (rewardInput) {
                rewardInput.max = maxRewardPoints;
                var rewardPoints = parseInt(rewardInput.value, 10) || 0;
                if (rewardPoints < 0) {
                    rewardPoints = 0;
                }
                if (rewardPoints > maxRewardPoints) {
                    rewardPoints = maxRewardPoints;
                }
                rewardInput.value = rewardPoints;

                var rewardDiscount = rewardPoints * rewardPointValue;
                var total = tongSauVoucher - rewardDiscount;

                if (rewardPoints > 0) {
                    rewardSummarySection.style.display = 'flex';
                    rewardSummaryTitle.textContent = 'Đổi ' + rewardPoints + ' điểm thưởng';
                    rewardSummaryDiscount.textContent = '-' + formatMoney(rewardDiscount);
                } else {
                    rewardSummarySection.style.display = 'none';
                }

                if (paymentRewardInput) {
                    paymentRewardInput.value = rewardPoints;
                }
            } else {
                var total = tongSauVoucher;
            }

            // Đồng bộ giá trị hóa đơn cuối cùng vào biến toàn cục cho file JSON
            globalTotal = total;

            if (paymentQuantityInput) {
                paymentQuantityInput.value = quantity;
            }
            if (paymentVoucherInput) {
                paymentVoucherInput.value = (selectedRadio && selectedRadio.value) ? selectedRadio.value : '';
            }

            totalElement.textContent = formatMoney(total);
            if (rewardEarnElement) {
                rewardEarnElement.textContent = Math.floor(total / 100000) + ' điểm';
            }
        }

        quantityInput.addEventListener('input', updateBookingTotal);
        quantityInput.addEventListener('blur', updateBookingTotal);
        if (rewardInput) {
            rewardInput.addEventListener('input', updateBookingTotal);
            rewardInput.addEventListener('blur', updateBookingTotal);
        }
        voucherRadios.forEach(function (radio) {
            radio.addEventListener('change', updateBookingTotal);
        });
        updateBookingTotal();
    });
</script>
</body>
</html>