<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Giỏ Hàng - WinMart</title>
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
                <a href="home" class="text-white text-decoration-none"><i class="fas fa-home me-1"></i> Tiếp tục mua sắm</a>
                <c:if test="${not empty sessionScope.currentUser}">
                    <a href="my-orders" class="text-white text-decoration-none"><i class="fas fa-receipt me-1"></i> Đơn hàng</a>
                    <a href="logout" class="text-white text-decoration-none"><i class="fas fa-sign-out-alt me-1"></i> Đăng xuất</a>
                </c:if>
            </div>
        </div>
    </header>

    <div class="container my-4">
        <h4 class="fw-bold mb-4"><i class="fas fa-shopping-cart text-danger me-2"></i> Giỏ Hàng Của Bạn</h4>

        <c:choose>
            <c:when test="${empty cartItems}">
                <div class="text-center py-5">
                    <i class="fas fa-shopping-basket fa-4x text-muted mb-3 opacity-50"></i>
                    <h5 class="text-muted fw-semibold">Giỏ hàng trống!</h5>
                    <p class="text-muted">Hãy thêm sản phẩm yêu thích vào giỏ hàng ngay nhé.</p>
                    <a href="home" class="btn btn-danger rounded-pill px-4 py-2 fw-semibold mt-2" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none;">
                        <i class="fas fa-arrow-left me-1"></i> Quay lại mua sắm
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row g-4">
                    <!-- Danh sách sản phẩm -->
                    <div class="col-lg-8">
                        <div class="card border-0 shadow-sm rounded-4">
                            <div class="card-body p-0">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th style="width: 80px; border-top-left-radius: 16px;">Ảnh</th>
                                            <th>Sản phẩm</th>
                                            <th class="text-center" style="width: 100px;">Đơn giá</th>
                                            <th class="text-center" style="width: 140px;">Số lượng</th>
                                            <th class="text-center" style="width: 110px;">Thành tiền</th>
                                            <th style="width: 50px; border-top-right-radius: 16px;"></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="item" items="${cartItems}">
                                            <tr>
                                                <td>
                                                    <img src="${item.product.imageUrl}" width="60" height="60" class="object-fit-contain border rounded-3 p-1 bg-white">
                                                </td>
                                                <td>
                                                    <a href="product?id=${item.product.id}" class="text-decoration-none text-dark fw-semibold" style="font-size: 14px;">
                                                        ${item.product.name}
                                                    </a>
                                                </td>
                                                <td class="text-center text-danger fw-bold" style="font-size: 13px;">
                                                    <fmt:formatNumber value="${item.product.price}" pattern="#,###"/> ₫
                                                </td>
                                                <td class="text-center">
                                                    <form action="update-cart" method="post" class="d-inline-flex align-items-center gap-1">
                                                        <input type="hidden" name="id" value="${item.product.id}">
                                                        <button type="submit" name="quantity" value="${item.quantity - 1}" class="btn btn-sm btn-outline-secondary rounded-circle" style="width:30px;height:30px;padding:0;">−</button>
                                                        <span class="fw-bold px-2" style="min-width: 30px; text-align: center;">${item.quantity}</span>
                                                        <button type="submit" name="quantity" value="${item.quantity + 1}" class="btn btn-sm btn-outline-secondary rounded-circle" style="width:30px;height:30px;padding:0;">+</button>
                                                    </form>
                                                </td>
                                                <td class="text-center fw-bold text-danger">
                                                    <fmt:formatNumber value="${item.subtotal}" pattern="#,###"/> ₫
                                                </td>
                                                <td>
                                                    <a href="remove-cart?id=${item.product.id}" class="text-muted" title="Xóa" onclick="return confirm('Xóa sản phẩm này khỏi giỏ hàng?')">
                                                        <i class="fas fa-trash-alt"></i>
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <!-- Tổng tiền -->
                    <div class="col-lg-4">
                        <div class="card border-0 shadow-sm rounded-4 sticky-top" style="top: 20px;">
                            <div class="card-body p-4">
                                <h5 class="fw-bold mb-4"><i class="fas fa-receipt text-danger me-2"></i> Tóm tắt đơn hàng</h5>
                                
                                <div class="d-flex justify-content-between mb-2">
                                    <span class="text-muted">Tạm tính:</span>
                                    <span class="fw-semibold"><fmt:formatNumber value="${cartTotal}" pattern="#,###"/> ₫</span>
                                </div>
                                <div class="d-flex justify-content-between mb-2">
                                    <span class="text-muted">Phí vận chuyển:</span>
                                    <span class="fw-semibold text-success">Miễn phí</span>
                                </div>
                                <hr>
                                <div class="d-flex justify-content-between mb-4">
                                    <span class="fw-bold fs-5">Tổng cộng:</span>
                                    <span class="fw-bold fs-5 text-danger"><fmt:formatNumber value="${cartTotal}" pattern="#,###"/> ₫</span>
                                </div>
                                
                                <a href="checkout" class="btn btn-danger w-100 fw-semibold py-2 rounded-3 shadow-sm" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none; font-size: 16px;">
                                    <i class="fas fa-credit-card me-2"></i> Tiến hành thanh toán
                                </a>
                                <a href="home" class="btn btn-outline-secondary w-100 fw-semibold py-2 rounded-3 mt-2">
                                    <i class="fas fa-arrow-left me-1"></i> Tiếp tục mua sắm
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
