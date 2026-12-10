<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Đơn Hàng - WinMart Admin</title>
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
        
        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold text-dark m-0"><i class="fas fa-shopping-cart text-danger me-2"></i> Quản Lý Đơn Hàng</h3>
                <p class="text-muted m-0 small mt-1">Tổng cộng <strong class="text-dark">${fn:length(orders)}</strong> đơn hàng trong hệ thống.</p>
            </div>
        </div>

        <!-- BỘ LỌC TRẠNG THÁI -->
        <div class="content-card mb-4" style="padding: 15px 20px;">
            <div class="d-flex align-items-center gap-2 flex-wrap">
                <a href="admin-orders" class="btn btn-sm ${empty statusFilter ? 'btn-danger' : 'btn-outline-secondary'} rounded-pill px-3 fw-semibold">Tất cả</a>
                <a href="admin-orders?status=pending" class="btn btn-sm ${statusFilter == 'pending' ? 'btn-warning' : 'btn-outline-secondary'} rounded-pill px-3 fw-semibold">Chờ xử lý</a>
                <a href="admin-orders?status=shipping" class="btn btn-sm ${statusFilter == 'shipping' ? 'btn-primary' : 'btn-outline-secondary'} rounded-pill px-3 fw-semibold">Đang giao</a>
                <a href="admin-orders?status=completed" class="btn btn-sm ${statusFilter == 'completed' ? 'btn-success' : 'btn-outline-secondary'} rounded-pill px-3 fw-semibold">Hoàn thành</a>
                <a href="admin-orders?status=cancelled" class="btn btn-sm ${statusFilter == 'cancelled' ? 'btn-danger' : 'btn-outline-secondary'} rounded-pill px-3 fw-semibold">Đã hủy</a>
            </div>
        </div>

        <!-- BẢNG ĐƠN HÀNG -->
        <div class="content-card">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0" id="orderTable">
                    <thead class="table-dark">
                        <tr>
                            <th style="border-top-left-radius: 8px;">Mã ĐH</th>
                            <th>Khách hàng</th>
                            <th>SĐT</th>
                            <th>Tổng tiền</th>
                            <th>Trạng thái</th>
                            <th>Ngày đặt</th>
                            <th class="text-center" style="border-top-right-radius: 8px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="o" items="${orders}">
                            <c:if test="${empty statusFilter || o.status == statusFilter}">
                                <tr>
                                    <td class="fw-bold text-danger">#${o.id}</td>
                                    <td class="fw-semibold">${o.userName}</td>
                                    <td class="text-muted small">${o.phone}</td>
                                    <td class="fw-bold text-danger"><fmt:formatNumber value="${o.totalAmount}" pattern="#,###"/> ₫</td>
                                    <td>
                                        <span class="badge ${o.statusBadgeClass} rounded-pill px-3 py-2">${o.statusText}</span>
                                    </td>
                                    <td class="text-muted small">${o.createdAt}</td>
                                    <td class="text-center">
                                        <div class="d-flex gap-1 justify-content-center">
                                            <a href="admin-order-detail?id=${o.id}" class="btn btn-sm btn-light border text-primary" title="Xem chi tiết">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                            <c:if test="${o.status == 'pending'}">
                                                <a href="admin-update-order-status?id=${o.id}&status=shipping" class="btn btn-sm btn-light border text-primary" title="Xác nhận giao hàng" onclick="return confirm('Xác nhận giao đơn #${o.id}?')">
                                                    <i class="fas fa-truck"></i>
                                                </a>
                                                <a href="admin-update-order-status?id=${o.id}&status=cancelled" class="btn btn-sm btn-light border text-danger" title="Hủy đơn" onclick="return confirm('Hủy đơn #${o.id}?')">
                                                    <i class="fas fa-times"></i>
                                                </a>
                                            </c:if>
                                            <c:if test="${o.status == 'shipping'}">
                                                <a href="admin-update-order-status?id=${o.id}&status=completed" class="btn btn-sm btn-light border text-success" title="Đã giao thành công" onclick="return confirm('Xác nhận hoàn thành đơn #${o.id}?')">
                                                    <i class="fas fa-check"></i>
                                                </a>
                                            </c:if>
                                        </div>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <c:if test="${empty orders}">
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-inbox fa-3x mb-3 opacity-50"></i>
                    <p class="fw-semibold">Chưa có đơn hàng nào.</p>
                </div>
            </c:if>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
