<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đặc Quyền Hội Viên - Đổi Điểm</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css?v=2">
    <style>
        .voucher-card {
            border: 2px dashed #ff474a;
            border-radius: 12px;
            background: #fff5f5;
            transition: all 0.3s ease;
        }
        .voucher-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(255, 71, 74, 0.2);
        }
        .voucher-code {
            font-family: monospace;
            font-size: 1.2rem;
            letter-spacing: 2px;
            background: #ff474a;
            color: #fff;
            padding: 5px 15px;
            border-radius: 6px;
        }
    </style>
</head>
<body>
    <header class="wm-header">
        <div class="container d-flex align-items-center justify-content-between">
            <a href="home" class="text-white text-decoration-none">
                <div class="brand-logo">WinMart</div>
            </a>
            <div class="d-flex align-items-center gap-3">
                <a href="home" class="btn btn-outline-light rounded-pill px-3"><i class="fas fa-home me-1"></i> Trang chủ</a>
            </div>
        </div>
    </header>

    <div class="container my-5">
        
        <c:if test="${not empty sessionScope.successMsg}">
            <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                <i class="fas fa-check-circle me-2"></i> ${sessionScope.successMsg}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="successMsg" scope="session"/>
        </c:if>
        
        <c:if test="${not empty sessionScope.errorMsg}">
            <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
                <i class="fas fa-exclamation-circle me-2"></i> ${sessionScope.errorMsg}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            <c:remove var="errorMsg" scope="session"/>
        </c:if>

        <div class="row mb-5">
            <div class="col-12">
                <div class="member-banner-card p-4 rounded-4 shadow d-flex flex-column flex-md-row justify-content-between align-items-center gap-3">
                    <div>
                        <h3 class="fw-bold mb-2 text-white"><i class="fas fa-gift text-warning me-2"></i> Trung Tâm Ưu Đãi Hội Viên</h3>
                        <p class="mb-0 text-white-50">Dùng điểm tích lũy của bạn để đổi lấy những mã giảm giá cực giá trị.</p>
                    </div>
                    <div class="bg-white p-3 rounded-3 text-center shadow-sm" style="min-width: 200px;">
                        <div class="text-muted small fw-bold text-uppercase mb-1">Điểm hiện có</div>
                        <h2 class="fw-bold text-danger mb-0"><fmt:formatNumber value="${sessionScope.currentUser.memberPoints}" pattern="#,###"/> <i class="fas fa-coins text-warning"></i></h2>
                    </div>
                </div>
            </div>
        </div>

        <ul class="nav nav-pills mb-4" id="offerTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active rounded-pill fw-bold px-4" id="exchange-tab" data-bs-toggle="tab" data-bs-target="#exchange" type="button" role="tab"><i class="fas fa-exchange-alt me-2"></i> Đổi Mã Giảm Giá</button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link rounded-pill fw-bold px-4 ms-2" id="myvouchers-tab" data-bs-toggle="tab" data-bs-target="#myvouchers" type="button" role="tab"><i class="fas fa-ticket-alt me-2"></i> Mã Của Tôi</button>
            </li>
        </ul>

        <div class="tab-content" id="offerTabsContent">
            <!-- Đổi mã -->
            <div class="tab-pane fade show active" id="exchange" role="tabpanel">
                <div class="row row-cols-1 row-cols-md-3 g-4">
                    <c:forEach var="v" items="${vouchers}">
                        <div class="col">
                            <div class="voucher-card p-4 text-center h-100 d-flex flex-column justify-content-between">
                                <div>
                                    <h4 class="fw-bold text-danger mb-3">GIẢM <fmt:formatNumber value="${v.discountAmount}" pattern="#,###"/>₫</h4>
                                    <div class="voucher-code d-inline-block mb-3">${v.code}</div>
                                    <p class="text-muted small">${v.description}</p>
                                </div>
                                <div class="mt-3">
                                    <div class="fw-bold mb-2">Cần: <span class="text-warning"><fmt:formatNumber value="${v.pointsRequired}" pattern="#,###"/> điểm</span></div>
                                    <form action="exchange-voucher" method="post">
                                        <input type="hidden" name="voucherId" value="${v.id}">
                                        <c:choose>
                                            <c:when test="${sessionScope.currentUser.memberPoints >= v.pointsRequired}">
                                                <button type="submit" class="btn btn-danger rounded-pill w-100 fw-bold shadow-sm" onclick="return confirm('Xác nhận dùng ${v.pointsRequired} điểm để đổi mã này?');">Đổi Ngay</button>
                                            </c:when>
                                            <c:otherwise>
                                                <button type="button" class="btn btn-secondary rounded-pill w-100 fw-bold" disabled>Không đủ điểm</button>
                                            </c:otherwise>
                                        </c:choose>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <!-- Mã của tôi -->
            <div class="tab-pane fade" id="myvouchers" role="tabpanel">
                <c:choose>
                    <c:when test="${empty myVouchers}">
                        <div class="text-center py-5">
                            <i class="fas fa-box-open fa-4x text-muted opacity-25 mb-3"></i>
                            <h5 class="text-muted">Bạn chưa có mã giảm giá nào.</h5>
                            <p class="text-muted small">Hãy dùng điểm để đổi mã ngay nhé!</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="row row-cols-1 row-cols-md-2 g-4">
                            <c:forEach var="uv" items="${myVouchers}">
                                <div class="col">
                                    <div class="card border-0 shadow-sm rounded-4 overflow-hidden h-100">
                                        <div class="row g-0 h-100">
                                            <div class="col-4 bg-danger text-white d-flex flex-column justify-content-center align-items-center p-3" style="background: linear-gradient(135deg, #ff474a, #e11b1e);">
                                                <i class="fas fa-ticket-alt fa-2x mb-2"></i>
                                                <div class="fw-bold text-center">GIẢM<br><fmt:formatNumber value="${uv.voucher.discountAmount}" pattern="#,###"/>₫</div>
                                            </div>
                                            <div class="col-8 p-3 d-flex flex-column justify-content-center">
                                                <div class="d-flex justify-content-between align-items-center mb-2">
                                                    <span class="badge bg-light text-dark border">Chưa dùng</span>
                                                    <small class="text-muted" style="font-size: 11px;">Đổi ngày: ${uv.claimedAt}</small>
                                                </div>
                                                <h5 class="fw-bold mb-1 voucher-code text-center w-100">${uv.voucher.code}</h5>
                                                <p class="text-muted small mb-0 mt-2">${uv.voucher.description}</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
