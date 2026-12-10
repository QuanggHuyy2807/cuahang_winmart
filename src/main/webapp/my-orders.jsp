<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Lịch Sử Đơn Hàng - WinMart</title>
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
            <div class="d-flex align-items-center gap-3">
                <a href="home" class="text-white text-decoration-none"><i class="fas fa-home me-1"></i> Trang chủ</a>
                <a href="cart" class="text-white text-decoration-none"><i class="fas fa-shopping-cart me-1"></i> Giỏ hàng</a>
                <a href="logout" class="text-white text-decoration-none"><i class="fas fa-sign-out-alt me-1"></i> Đăng xuất</a>
            </div>
        </div>
    </header>

    <div class="container my-4">
        <div class="d-flex align-items-center gap-3 mb-4">
            <a href="home" class="btn btn-outline-danger btn-sm rounded-pill px-3"><i class="fas fa-arrow-left me-1"></i> Trang chủ</a>
            <h4 class="fw-bold m-0"><i class="fas fa-receipt text-danger me-2"></i> Lịch Sử Đơn Hàng</h4>
        </div>

        <c:if test="${not empty sessionScope.orderMsg}">
            <div class="alert alert-success alert-dismissible fade show rounded-3 mb-4" role="alert">
                <i class="fas fa-check-circle me-2"></i> ${sessionScope.orderMsg}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <c:remove var="orderMsg" scope="session" />
        </c:if>

        <c:if test="${not empty sessionScope.orderError}">
            <div class="alert alert-danger alert-dismissible fade show rounded-3 mb-4" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i> ${sessionScope.orderError}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
            <c:remove var="orderError" scope="session" />
        </c:if>

        <c:choose>
            <c:when test="${empty orders}">
                <div class="text-center py-5">
                    <i class="fas fa-box-open fa-4x text-muted mb-3 opacity-50"></i>
                    <h5 class="text-muted fw-semibold">Bạn chưa có đơn hàng nào!</h5>
                    <a href="home" class="btn btn-danger rounded-pill px-4 py-2 fw-semibold mt-3" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none;">
                        <i class="fas fa-shopping-bag me-1"></i> Mua sắm ngay
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row g-3">
                    <c:forEach var="o" items="${orders}">
                        <div class="col-12">
                            <div class="card border-0 shadow-sm rounded-3">
                                <div class="card-body p-4">
                                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
                                        <div>
                                            <h6 class="fw-bold mb-1">
                                                Đơn hàng <span class="text-danger">#${o.id}</span>
                                                <span class="badge ${o.statusBadgeClass} ms-2 rounded-pill px-3">${o.statusText}</span>
                                            </h6>
                                            <div class="text-muted small">
                                                <i class="fas fa-calendar-alt me-1"></i> ${o.createdAt}
                                                <span class="mx-2">|</span>
                                                <i class="fas fa-map-marker-alt me-1"></i> ${o.shippingAddress}
                                            </div>
                                        </div>
                                        <div class="text-end d-flex flex-column align-items-end">
                                            <div class="fw-bold text-danger fs-5"><fmt:formatNumber value="${o.totalAmount}" pattern="#,###"/> ₫</div>
                                            <div class="d-flex gap-2 mt-2">
                                                <a href="order-detail?id=${o.id}" class="btn btn-sm btn-outline-danger rounded-pill px-3">
                                                    <i class="fas fa-eye me-1"></i> Chi tiết
                                                </a>
                                                <c:if test="${o.status eq 'pending'}">
                                                    <a href="cancel-order?id=${o.id}" class="btn btn-sm btn-outline-secondary rounded-pill px-3" onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng #${o.id}?');">
                                                        <i class="fas fa-times me-1"></i> Hủy đơn
                                                    </a>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
