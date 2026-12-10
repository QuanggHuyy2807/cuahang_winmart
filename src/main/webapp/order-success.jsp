<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đặt Hàng Thành Công - WinMart</title>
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

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card border-0 shadow-sm rounded-4 text-center p-5">
                    <div class="mb-4">
                        <div class="rounded-circle bg-success bg-opacity-10 d-inline-flex align-items-center justify-content-center" style="width: 100px; height: 100px;">
                            <i class="fas fa-check-circle text-success" style="font-size: 50px;"></i>
                        </div>
                    </div>
                    <h3 class="fw-bold text-success mb-3">Đặt Hàng Thành Công!</h3>
                    <p class="text-muted mb-1">Mã đơn hàng của bạn: <strong class="text-dark fs-5">#${orderId}</strong></p>
                    <p class="text-muted mb-4">Chúng tôi sẽ liên hệ xác nhận và giao hàng sớm nhất có thể.</p>
                    
                    <div class="p-3 rounded-3 mb-4" style="background: #e8f5e9;">
                        <i class="fas fa-info-circle text-success me-1"></i>
                        <span class="small fw-semibold text-success">Thanh toán khi nhận hàng (COD) — Vui lòng chuẩn bị tiền mặt.</span>
                    </div>

                    <div class="d-flex gap-2 justify-content-center">
                        <a href="my-orders" class="btn btn-outline-danger fw-semibold px-4 py-2 rounded-pill">
                            <i class="fas fa-receipt me-1"></i> Xem đơn hàng
                        </a>
                        <a href="home" class="btn btn-danger fw-semibold px-4 py-2 rounded-pill shadow-sm" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none;">
                            <i class="fas fa-shopping-bag me-1"></i> Tiếp tục mua sắm
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
