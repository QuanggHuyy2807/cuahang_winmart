<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi Tiết Đơn Hàng #${order.id} - WinMart</title>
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
        </div>
    </header>

    <div class="container my-4">
        <div class="d-flex align-items-center justify-content-between mb-4 flex-wrap gap-2">
            <div class="d-flex align-items-center gap-3">
                <a href="my-orders" class="btn btn-outline-danger btn-sm rounded-pill px-3"><i class="fas fa-arrow-left me-1"></i> Quay lại</a>
                <h4 class="fw-bold m-0">Chi Tiết Đơn Hàng <span class="text-danger">#${order.id}</span></h4>
                <span class="badge ${order.statusBadgeClass} rounded-pill px-3 py-2">${order.statusText}</span>
            </div>
            <c:if test="${order.status eq 'pending'}">
                <button type="button" class="btn btn-outline-danger rounded-pill px-3 btn-sm" data-bs-toggle="modal" data-bs-target="#cancelOrderModal">
                    <i class="fas fa-ban me-1"></i> Hủy đơn hàng
                </button>
            </c:if>
        </div>

        <div class="row g-4">
            <!-- Thông tin đơn hàng -->
            <div class="col-md-5">
                <div class="card border-0 shadow-sm rounded-4">
                    <div class="card-body p-4">
                        <h6 class="fw-bold mb-3"><i class="fas fa-info-circle text-primary me-2"></i> Thông tin giao hàng</h6>
                        <div class="mb-2"><span class="text-muted small">Ngày đặt:</span> <strong>${order.createdAt}</strong></div>
                        <div class="mb-2"><span class="text-muted small">Số điện thoại:</span> <strong>${order.phone}</strong></div>
                        <div class="mb-2"><span class="text-muted small">Địa chỉ:</span> <strong>${order.shippingAddress}</strong></div>
                        <c:if test="${not empty order.note}">
                            <div class="mb-2"><span class="text-muted small">Ghi chú:</span> <strong>${order.note}</strong></div>
                        </c:if>
                        <hr>
                        <div class="d-flex justify-content-between">
                            <span class="fw-bold fs-5">Tổng cộng:</span>
                            <span class="fw-bold fs-5 text-danger"><fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/> ₫</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Danh sách sản phẩm -->
            <div class="col-md-7">
                <div class="card border-0 shadow-sm rounded-4">
                    <div class="card-body p-4">
                        <h6 class="fw-bold mb-3"><i class="fas fa-boxes text-danger me-2"></i> Sản phẩm trong đơn</h6>
                        <c:forEach var="item" items="${orderItems}">
                            <div class="d-flex justify-content-between align-items-center py-3 border-bottom">
                                <div class="d-flex align-items-center gap-3">
                                    <img src="${item.productImage}" width="55" height="55" class="object-fit-contain border rounded-3 p-1 bg-white">
                                    <div>
                                        <div class="fw-semibold" style="font-size: 14px;">${item.productName}</div>
                                        <div class="text-muted small">SL: ${item.quantity} x <fmt:formatNumber value="${item.price}" pattern="#,###"/> ₫</div>
                                    </div>
                                </div>
                                <div class="fw-bold text-danger">
                                    <fmt:formatNumber value="${item.subtotal}" pattern="#,###"/> ₫
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal xác nhận hủy đơn hàng -->
    <c:if test="${order.status eq 'pending'}">
        <div class="modal fade" id="cancelOrderModal" tabindex="-1" aria-labelledby="cancelOrderModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content border-0 rounded-4 shadow">
                    <div class="modal-header border-0 pb-0">
                        <h5 class="modal-title fw-bold text-danger" id="cancelOrderModalLabel">
                            <i class="fas fa-exclamation-triangle me-2"></i> Xác nhận hủy đơn hàng
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body py-4">
                        <p class="mb-2">Bạn có chắc chắn muốn hủy đơn hàng <strong>#${order.id}</strong> không?</p>
                        <p class="text-muted small mb-3">Sau khi hủy, số lượng sản phẩm sẽ được hoàn trả lại hệ thống kho WinMart.</p>
                        <div class="bg-light p-3 rounded-3">
                            <label class="form-label small fw-semibold text-secondary mb-1">Lý do hủy đơn (tùy chọn):</label>
                            <select class="form-select form-select-sm rounded-2">
                                <option>Đổi ý không muốn mua nữa</option>
                                <option>Muốn thay đổi địa chỉ nhận hàng</option>
                                <option>Muốn thêm bớt sản phẩm khác</option>
                                <option>Tìm thấy sản phẩm có giá tốt hơn</option>
                                <option>Lý do khác</option>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer border-0 pt-0">
                        <button type="button" class="btn btn-light rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
                        <a href="cancel-order?id=${order.id}" class="btn btn-danger rounded-pill px-4 fw-semibold shadow-sm">
                            <i class="fas fa-trash-alt me-1"></i> Xác nhận hủy đơn
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
