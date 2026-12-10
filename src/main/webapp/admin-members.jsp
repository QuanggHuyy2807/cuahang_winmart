<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Hội Viên - WinMart Admin</title>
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
        <a href="admin-orders"><i class="fas fa-shopping-cart"></i> Quản lý Đơn hàng</a>
        <a href="admin-members" class="active"><i class="fas fa-users"></i> Quản lý Hội viên</a>
        <div class="px-3 mb-2 mt-4 text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 1px;">Liên Kết</div>
        <a href="home" style="color: #f6c23e;"><i class="fas fa-external-link-alt"></i> Storefront (Trang chủ)</a>
    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content">
        
        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold text-dark m-0"><i class="fas fa-users text-danger me-2"></i> Quản Lý Hội Viên</h3>
                <p class="text-muted m-0 small mt-1">Tổng cộng <strong class="text-dark">${fn:length(members)}</strong> hội viên trong hệ thống.</p>
            </div>
        </div>

        <!-- BỘ LỌC -->
        <div class="content-card mb-4" style="padding: 15px 20px;">
            <div class="d-flex align-items-center gap-3">
                <div class="input-group" style="width: 350px;">
                    <span class="input-group-text bg-white border-end-0"><i class="fas fa-search text-muted"></i></span>
                    <input type="text" class="form-control border-start-0 ps-0" id="searchMember" placeholder="Tìm kiếm hội viên..." style="box-shadow: none;" onkeyup="filterMembers()">
                </div>
                <div class="ms-auto text-muted small fw-semibold">
                    Hiển thị: <span id="visibleCount" class="text-dark">${fn:length(members)}</span> / ${fn:length(members)} hội viên
                </div>
            </div>
        </div>

        <!-- BẢNG HỘI VIÊN -->
        <div class="content-card">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0" id="memberTable">
                    <thead class="table-dark">
                        <tr>
                            <th style="width: 55px; border-top-left-radius: 8px;">ID</th>
                            <th>Họ và Tên</th>
                            <th>Số Điện Thoại</th>
                            <th>Ngày Sinh</th>
                            <th>Giới Tính</th>
                            <th>Mã Giới Thiệu</th>
                            <th class="text-center" style="width: 80px; border-top-right-radius: 8px;">Xóa</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="m" items="${members}">
                            <tr>
                                <td class="fw-semibold text-muted small">#${m.id}</td>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="rounded-circle d-flex align-items-center justify-content-center text-white fw-bold" 
                                             style="width:35px;height:35px;font-size:13px;background:linear-gradient(135deg, #ff6b35, #e11b1e);">
                                            ${fn:substring(m.fullName, 0, 1)}
                                        </div>
                                        <div class="fw-bold text-dark" style="font-size: 13px;">${m.fullName}</div>
                                    </div>
                                </td>
                                <td class="fw-semibold">${m.phoneNumber}</td>
                                <td class="text-muted small">${m.dob}</td>
                                <td>
                                    <span class="badge ${m.gender == 'Nam' ? 'bg-primary' : 'bg-pink'} bg-opacity-10 ${m.gender == 'Nam' ? 'text-primary' : 'text-danger'} border fw-normal px-2 py-1" style="font-size: 12px;">
                                        <i class="fas ${m.gender == 'Nam' ? 'fa-mars' : 'fa-venus'} me-1"></i>${m.gender}
                                    </span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty m.referralCode}">
                                            <span class="badge bg-success bg-opacity-10 text-success border fw-normal px-2 py-1" style="font-size: 12px;">${m.referralCode}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted small">—</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-center">
                                    <a href="admin-delete-member?id=${m.id}" class="btn btn-sm btn-light action-btn text-danger border" title="Xóa" onclick="return confirm('Xóa hội viên: ${m.fullName}?')">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <c:if test="${empty members}">
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-users fa-3x mb-3 opacity-50"></i>
                    <p class="fw-semibold">Chưa có hội viên nào.</p>
                </div>
            </c:if>
        </div>
    </div>

    <script>
        function filterMembers() {
            var input = document.getElementById("searchMember").value.toLowerCase();
            var rows = document.querySelectorAll("#memberTable tbody tr");
            var visibleCount = 0;
            rows.forEach(function(row) {
                var name = row.cells[1].textContent.toLowerCase();
                var phone = row.cells[2].textContent.toLowerCase();
                if (name.includes(input) || phone.includes(input)) {
                    row.style.display = "";
                    visibleCount++;
                } else {
                    row.style.display = "none";
                }
            });
            document.getElementById("visibleCount").textContent = visibleCount;
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
