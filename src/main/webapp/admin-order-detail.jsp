<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Chi Tiết Đơn Hàng #${order.id} - WinMart Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/admin.css">
</head>
<body>

    <!-- TOP NAVBAR -->
    <div class="top-navbar">
        <h5 class="m-0 brand-header"><i class="fas fa-store me-2 text-danger"></i> WinMart Management System</h5>
        <div class="d-flex align-items-center gap-3">
            <div class="dropdown">
                <a href="#" class="text-dark text-decoration-none dropdown-toggle fw-semibold d-flex align-items-center" data-bs-toggle="dropdown">
                    <div class="bg-danger text-white rounded-circle d-flex justify-content-center align-items-center me-2 shadow-sm" style="width: 35px; height: 35px;">
                        <i class="fas fa-user-shield"></i>
                    </div>
                    ${sessionScope.currentUser.fullName} <span class="badge bg-danger ms-2 shadow-sm">Admin</span>
                </a>
                <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0 mt-2 rounded-3">
                    <li><a class="dropdown-item py-2" href="home"><i class="fas fa-home me-2 text-muted"></i> Xem trang chủ</a></li>
                    <li><hr class="dropdown-divider"></li>
                    <li><a class="dropdown-item text-danger py-2 fw-semibold" href="logout"><i class="fas fa-sign-out-alt me-2"></i> Đăng xuất</a></li>
                </ul>
            </div>
        </div>
    </div>

    <!-- SIDEBAR -->
    <div class="sidebar">
        <div class="brand-area text-center">
            <h3 class="fw-bold fst-italic m-0" style="color: #e11b1e !important; letter-spacing: -1px; text-shadow: 0 2px 4px rgba(0,0,0,0.5);">WinMart</h3>
            <small class="text-muted" style="font-size: 12px; letter-spacing: 0.5px; text-transform: uppercase;">Quản Trị Hệ Thống</small>
        </div>
        <div class="px-3 mb-2 text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 1px;">Menu Chính</div>
        <a href="admin-dashboard"><i class="fas fa-chart-line"></i> Tổng quan thống kê</a>
        <a href="admin-products"><i class="fas fa-boxes"></i> Quản lý Sản phẩm</a>
        <a href="admin-orders" class="active"><i class="fas fa-shopping-cart"></i> Quản lý Đơn hàng</a>
        <a href="admin-members"><i class="fas fa-users"></i> Quản lý Hội viên</a>
        <div class="px-3 mb-2 mt-4 text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 1px;">Liên Kết</div>
        <a href="home" style="color: #f6c23e;"><i class="fas fa-external-link-alt"></i> Storefront (Trang chủ)</a>
    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content">
        
        <div class="d-flex align-items-center gap-3 mb-4">
            <a href="admin-orders" class="btn btn-outline-danger btn-sm rounded-pill px-3"><i class="fas fa-arrow-left me-1"></i> Quay lại</a>
            <h3 class="fw-bold text-dark m-0">Chi Tiết Đơn Hàng <span class="text-danger">#${order.id}</span></h3>
            <span class="badge ${order.statusBadgeClass} rounded-pill px-3 py-2 fs-6">${order.statusText}</span>
        </div>

        <div class="row g-4">
            <!-- Thông tin đơn hàng -->
            <div class="col-md-5">
                <div class="content-card h-100">
                    <h6 class="fw-bold mb-4"><i class="fas fa-info-circle text-primary me-2"></i> Thông Tin Đơn Hàng</h6>
                    
                    <div class="d-flex justify-content-between py-2 border-bottom">
                        <span class="text-muted">Mã đơn hàng:</span>
                        <strong class="text-danger">#${order.id}</strong>
                    </div>
                    <div class="d-flex justify-content-between py-2 border-bottom">
                        <span class="text-muted">Khách hàng:</span>
                        <strong>${order.userName}</strong>
                    </div>
                    <div class="d-flex justify-content-between py-2 border-bottom">
                        <span class="text-muted">Số điện thoại:</span>
                        <strong>${order.phone}</strong>
                    </div>
                    <div class="d-flex justify-content-between py-2 border-bottom">
                        <span class="text-muted">Địa chỉ giao:</span>
                        <strong class="text-end" style="max-width: 250px;">${order.shippingAddress}</strong>
                    </div>
                    <c:if test="${not empty order.note}">
                        <div class="d-flex justify-content-between py-2 border-bottom">
                            <span class="text-muted">Ghi chú:</span>
                            <strong class="text-end" style="max-width: 250px;">${order.note}</strong>
                        </div>
                    </c:if>
                    <div class="d-flex justify-content-between py-2 border-bottom">
                        <span class="text-muted">Ngày đặt:</span>
                        <strong>${order.createdAt}</strong>
                    </div>
                    <div class="d-flex justify-content-between py-3">
                        <span class="fw-bold fs-5">Tổng cộng:</span>
                        <span class="fw-bold fs-5 text-danger"><fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/> ₫</span>
                    </div>

                    <!-- Nút cập nhật trạng thái -->
                    <div class="d-flex gap-2 mt-2">
                        <c:if test="${order.status == 'pending'}">
                            <a href="admin-update-order-status?id=${order.id}&status=shipping" class="btn btn-primary fw-semibold flex-grow-1 rounded-3" onclick="return confirm('Xác nhận giao đơn #${order.id}?')">
                                <i class="fas fa-truck me-1"></i> Xác nhận giao hàng
                            </a>
                            <a href="admin-update-order-status?id=${order.id}&status=cancelled" class="btn btn-outline-danger fw-semibold rounded-3" onclick="return confirm('Hủy đơn #${order.id}?')">
                                <i class="fas fa-times me-1"></i> Hủy
                            </a>
                        </c:if>
                        <c:if test="${order.status == 'shipping'}">
                            <a href="admin-update-order-status?id=${order.id}&status=completed" class="btn btn-success fw-semibold flex-grow-1 rounded-3" onclick="return confirm('Xác nhận đã giao thành công đơn #${order.id}?')">
                                <i class="fas fa-check-circle me-1"></i> Xác nhận hoàn thành
                            </a>
                        </c:if>
                    </div>
                </div>
            </div>

            <!-- Danh sách sản phẩm -->
            <div class="col-md-7">
                <div class="content-card h-100">
                    <h6 class="fw-bold mb-4"><i class="fas fa-boxes text-danger me-2"></i> Sản Phẩm Trong Đơn</h6>
                    <div class="table-responsive">
                        <table class="table align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th style="width: 60px;">Ảnh</th>
                                    <th>Sản phẩm</th>
                                    <th class="text-center">SL</th>
                                    <th class="text-end">Đơn giá</th>
                                    <th class="text-end">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="item" items="${orderItems}">
                                    <tr>
                                        <td><img src="${item.productImage}" width="45" height="45" class="object-fit-contain border rounded-3 p-1 bg-white"></td>
                                        <td class="fw-semibold" style="font-size: 13px;">${item.productName}</td>
                                        <td class="text-center">${item.quantity}</td>
                                        <td class="text-end text-muted"><fmt:formatNumber value="${item.price}" pattern="#,###"/> ₫</td>
                                        <td class="text-end fw-bold text-danger"><fmt:formatNumber value="${item.subtotal}" pattern="#,###"/> ₫</td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                            <tfoot class="table-light">
                                <tr>
                                    <td colspan="4" class="text-end fw-bold">Tổng cộng:</td>
                                    <td class="text-end fw-bold text-danger fs-5"><fmt:formatNumber value="${order.totalAmount}" pattern="#,###"/> ₫</td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
