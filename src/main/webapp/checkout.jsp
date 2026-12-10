<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Thanh Toán - WinMart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <!-- HEADER -->
    <header class="wm-header">
        <div class="container d-flex align-items-center justify-content-between">
            <a href="home" class="text-white text-decoration-none">
                <div class="brand-logo">WinMart</div>
            </a>
            <div class="text-white fw-semibold"><i class="fas fa-lock me-1"></i> Thanh toán an toàn</div>
        </div>
    </header>

    <div class="container my-4">
        <h4 class="fw-bold mb-4"><i class="fas fa-credit-card text-danger me-2"></i> Thanh Toán Đơn Hàng</h4>

        <c:if test="${not empty error}">
            <div class="alert alert-danger border-0 rounded-3 shadow-sm">
                <i class="fas fa-exclamation-circle me-1"></i> ${error}
            </div>
        </c:if>

        <form action="place-order" method="post">
            <div class="row g-4">
                <!-- Thông tin giao hàng -->
                <div class="col-lg-7">
                    <div class="card border-0 shadow-sm rounded-4">
                        <div class="card-body p-4">
                            <h5 class="fw-bold mb-4"><i class="fas fa-truck text-primary me-2"></i> Thông tin giao hàng</h5>
                            
                            <div class="mb-3">
                                <label class="form-label fw-semibold small">Họ và tên <span class="text-danger">*</span></label>
                                <input type="text" class="form-control rounded-3" value="${sessionScope.currentUser.fullName}" readonly>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label fw-semibold small">Số điện thoại <span class="text-danger">*</span></label>
                                <input type="text" class="form-control rounded-3" name="phone" value="${sessionScope.currentUser.phoneNumber}" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label fw-semibold small">Địa chỉ giao hàng <span class="text-danger">*</span></label>
                                <textarea class="form-control rounded-3" name="address" rows="3" placeholder="Nhập địa chỉ đầy đủ: Số nhà, đường, phường/xã, quận/huyện, tỉnh/thành phố" required></textarea>
                            </div>
                            
                            <div class="mb-4">
                                <label class="form-label fw-bold text-danger"><i class="fas fa-ticket-alt me-1"></i> Mã giảm giá (Voucher)</label>
                                <c:choose>
                                    <c:when test="${empty myVouchers}">
                                        <div class="text-muted small fst-italic">Bạn chưa có mã giảm giá nào. <a href="offers" class="text-danger fw-semibold">Đổi điểm ngay</a></div>
                                    </c:when>
                                    <c:otherwise>
                                        <select class="form-select border-danger rounded-3" name="selectedVoucherId" id="voucherSelect" onchange="updateTotal()">
                                            <option value="">-- Không sử dụng mã giảm giá --</option>
                                            <c:forEach var="uv" items="${myVouchers}">
                                                <option value="${uv.id}" data-discount="${uv.voucher.discountAmount}">
                                                    ${uv.voucher.code} - Giảm <fmt:formatNumber value="${uv.voucher.discountAmount}" pattern="#,###"/> ₫
                                                </option>
                                            </c:forEach>
                                        </select>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-semibold small">Ghi chú</label>
                                <textarea class="form-control rounded-3" name="note" rows="2" placeholder="VD: Giao giờ hành chính, gọi trước khi giao..."></textarea>
                            </div>

                            <div class="p-3 rounded-3 border" style="background: #fff8e1;">
                                <i class="fas fa-info-circle text-warning me-1"></i>
                                <span class="small fw-semibold">Phương thức thanh toán: <strong>Thanh toán khi nhận hàng (COD)</strong></span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Tóm tắt đơn hàng -->
                <div class="col-lg-5">
                    <div class="card border-0 shadow-sm rounded-4 sticky-top" style="top: 20px;">
                        <div class="card-body p-4">
                            <h5 class="fw-bold mb-4"><i class="fas fa-shopping-bag text-danger me-2"></i> Đơn hàng của bạn</h5>
                            
                            <c:forEach var="item" items="${cartItems}">
                                <div class="d-flex justify-content-between align-items-center py-2 border-bottom">
                                    <div class="d-flex align-items-center gap-2">
                                        <img src="${item.product.imageUrl}" width="45" height="45" class="object-fit-contain border rounded p-1 bg-white">
                                        <div>
                                            <div class="fw-semibold" style="font-size: 13px;">${item.product.name}</div>
                                            <div class="text-muted small">x${item.quantity}</div>
                                        </div>
                                    </div>
                                    <div class="fw-bold text-danger" style="font-size: 13px;">
                                        <fmt:formatNumber value="${item.subtotal}" pattern="#,###"/> ₫
                                    </div>
                                </div>
                            </c:forEach>
                            
                            <div class="mt-3">
                                <div class="d-flex justify-content-between mb-2">
                                    <span class="text-muted">Tạm tính:</span>
                                    <span class="fw-semibold"><fmt:formatNumber value="${cartTotal}" pattern="#,###"/> ₫</span>
                                </div>
                                <div class="d-flex justify-content-between mb-2" id="discountRow" style="display: none !important;">
                                    <span class="text-danger">Voucher giảm giá:</span>
                                    <span class="fw-bold text-danger" id="discountAmountText">-0 ₫</span>
                                </div>
                                <div class="d-flex justify-content-between mb-2">
                                    <span class="text-muted">Phí vận chuyển:</span>
                                    <span class="fw-semibold text-success">Miễn phí</span>
                                </div>
                                <hr>
                                <div class="d-flex justify-content-between mb-4">
                                    <span class="fw-bold fs-5">Tổng cộng:</span>
                                    <span class="fw-bold fs-5 text-danger" id="finalTotalText"><fmt:formatNumber value="${cartTotal}" pattern="#,###"/> ₫</span>
                                </div>
                            </div>
                            
                            <div class="alert alert-success small py-2 mb-3 shadow-sm border-0 bg-opacity-10" id="pointEarnedPreview">
                                <i class="fas fa-coins text-warning me-1"></i> Bạn sẽ được tích thêm <strong><span id="earnedPointsValue"><fmt:formatNumber value="${cartTotal * 0.05}" pattern="#,###"/></span> điểm</strong>
                            </div>
                            
                            <button type="submit" class="btn btn-danger w-100 fw-bold py-3 rounded-3 shadow-sm" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none; font-size: 16px;">
                                <i class="fas fa-check-circle me-2"></i> Xác Nhận Đặt Hàng
                            </button>
                            <a href="cart" class="btn btn-outline-secondary w-100 fw-semibold py-2 rounded-3 mt-2">
                                <i class="fas fa-arrow-left me-1"></i> Quay lại giỏ hàng
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const cartTotal = ${cartTotal};
        
        function updateTotal() {
            const select = document.getElementById('voucherSelect');
            let discount = 0;
            
            if(select && select.selectedIndex > 0) {
                const option = select.options[select.selectedIndex];
                discount = parseFloat(option.getAttribute('data-discount')) || 0;
            }
            
            let finalAmount = cartTotal - discount;
            if (finalAmount < 0) finalAmount = 0;
            
            const earnedPoints = Math.floor(finalAmount * 0.05);
            
            const discountRow = document.getElementById('discountRow');
            if(discount > 0) {
                discountRow.style.setProperty('display', 'flex', 'important');
                document.getElementById('discountAmountText').innerText = "-" + discount.toLocaleString('vi-VN') + " ₫";
            } else {
                discountRow.style.setProperty('display', 'none', 'important');
            }
            
            document.getElementById('finalTotalText').innerText = finalAmount.toLocaleString('vi-VN') + " ₫";
            document.getElementById('earnedPointsValue').innerText = earnedPoints.toLocaleString('vi-VN');
        }
    </script>
</body>
</html>
