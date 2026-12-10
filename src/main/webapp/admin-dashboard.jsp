<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<fmt:setLocale value="vi_VN"/>
<!DOCTYPE html>
<html>
<head>
    <title>Tổng Quan Thống Kê - WinMart Admin</title>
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
        <a href="admin-dashboard" class="active"><i class="fas fa-chart-line"></i> Tổng quan thống kê</a>
        <a href="admin-products"><i class="fas fa-boxes"></i> Quản lý Sản phẩm</a>
        <a href="admin-orders"><i class="fas fa-shopping-cart"></i> Quản lý Đơn hàng</a>
        <a href="admin-members"><i class="fas fa-users"></i> Quản lý Hội viên</a>
        <div class="px-3 mb-2 mt-4 text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 1px;">Liên Kết</div>
        <a href="home" style="color: #f6c23e;"><i class="fas fa-external-link-alt"></i> Storefront (Trang chủ)</a>
    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content">
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold text-dark m-0">Tổng Quan Thống Kê</h3>
                <p class="text-muted m-0 small mt-1">Dữ liệu kinh doanh và hoạt động hệ thống theo thời gian thực.</p>
            </div>
            <div class="text-muted small"><i class="fas fa-calendar-alt me-1"></i> Hôm nay, <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date()) %></div>
        </div>

        <!-- ROW 1: KPI CARDS CHÍNH -->
        <div class="row row-cols-1 row-cols-md-4 g-4 mb-4">
            <!-- Doanh thu -->
            <div class="col">
                <div class="stat-card border-danger">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <span class="text-muted small fw-bold text-uppercase" style="letter-spacing: 0.5px;">Tổng Doanh Thu</span>
                            <h3 class="fw-bold text-dark mb-0 mt-2"><fmt:formatNumber value="${totalRevenue}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₫</h3>
                            <div class="mt-2 text-success small fw-semibold bg-success bg-opacity-10 px-2 py-1 rounded d-inline-block">
                                <i class="fas fa-check-circle me-1"></i> <fmt:formatNumber value="${completedRevenue}" type="number" groupingUsed="true" maxFractionDigits="0"/> ₫ đã thực thu
                            </div>
                        </div>
                        <div class="stat-icon bg-danger"><i class="fas fa-wallet"></i></div>
                    </div>
                </div>
            </div>
            <!-- Đơn hàng -->
            <div class="col">
                <div class="stat-card border-primary">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <span class="text-muted small fw-bold text-uppercase" style="letter-spacing: 0.5px;">Tổng Đơn Hàng</span>
                            <h3 class="fw-bold text-dark mb-0 mt-2">${totalOrders} Đơn</h3>
                            <div class="mt-2 text-warning small fw-semibold bg-warning bg-opacity-10 px-2 py-1 rounded d-inline-block">
                                <i class="fas fa-clock me-1"></i> ${pendingOrders} đơn chờ xử lý
                            </div>
                        </div>
                        <div class="stat-icon bg-primary"><i class="fas fa-shopping-cart"></i></div>
                    </div>
                </div>
            </div>
            <!-- Sản phẩm -->
            <div class="col">
                <div class="stat-card border-warning">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <span class="text-muted small fw-bold text-uppercase" style="letter-spacing: 0.5px;">Sản Phẩm Kho</span>
                            <h3 class="fw-bold text-dark mb-0 mt-2">${totalProducts} SP</h3>
                            <c:choose>
                                <c:when test="${lowStockProducts > 0}">
                                    <div class="mt-2 text-danger small fw-semibold bg-danger bg-opacity-10 px-2 py-1 rounded d-inline-block">
                                        <i class="fas fa-exclamation-triangle me-1"></i> ${lowStockProducts} sắp hết hàng
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <div class="mt-2 text-success small fw-semibold bg-success bg-opacity-10 px-2 py-1 rounded d-inline-block">
                                        <i class="fas fa-check-circle me-1"></i> Kho đủ hàng
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="stat-icon bg-warning"><i class="fas fa-boxes"></i></div>
                    </div>
                </div>
            </div>
            <!-- Hội viên -->
            <div class="col">
                <div class="stat-card border-success">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <span class="text-muted small fw-bold text-uppercase" style="letter-spacing: 0.5px;">Hội Viên</span>
                            <h3 class="fw-bold text-dark mb-0 mt-2">${totalMembers} Người</h3>
                            <div class="mt-2 text-muted small fw-semibold bg-light px-2 py-1 rounded d-inline-block">
                                <i class="fas fa-layer-group me-1"></i> ${totalCategories} danh mục
                            </div>
                        </div>
                        <div class="stat-icon bg-success"><i class="fas fa-users"></i></div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- ROW 1.5: BIỂU ĐỒ (CHARTS) -->
        <div class="row g-4 mb-4">
            <!-- Biểu đồ Miền (Area Chart) - Doanh thu từng ngày -->
            <div class="col-md-8">
                <div class="content-card h-100">
                    <h6 class="fw-bold mb-4"><i class="fas fa-chart-area text-primary me-2"></i> Doanh Thu Theo Ngày</h6>
                    <div style="height: 300px; width: 100%;">
                        <canvas id="revenueChart"></canvas>
                    </div>
                </div>
            </div>
            
            <!-- Biểu đồ Tròn (Doughnut Chart) - Tỷ trọng sản phẩm -->
            <div class="col-md-4">
                <div class="content-card h-100">
                    <h6 class="fw-bold mb-4"><i class="fas fa-chart-pie text-warning me-2"></i> Tỷ Trọng Sản Phẩm</h6>
                    <div style="height: 300px; width: 100%; display: flex; justify-content: center;">
                        <canvas id="categoryChart"></canvas>
                    </div>
                </div>
            </div>
        </div>

        <!-- ROW 2: CHI TIẾT ĐƠN HÀNG + TOP SẢN PHẨM -->
        <div class="row g-4 mb-4">
            <!-- Trạng thái đơn hàng -->
            <div class="col-md-5">
                <div class="content-card h-100">
                    <h6 class="fw-bold mb-4"><i class="fas fa-clipboard-list text-primary me-2"></i> Trạng Thái Đơn Hàng</h6>
                    
                    <div class="d-flex justify-content-between align-items-center py-3 border-bottom">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-circle d-flex align-items-center justify-content-center" style="width:40px;height:40px;background:rgba(255,193,7,0.1)"><i class="fas fa-clock text-warning"></i></div>
                            <div>
                                <div class="fw-semibold">Chờ xử lý</div>
                                <div class="small text-muted">Đơn hàng mới chưa xác nhận</div>
                            </div>
                        </div>
                        <span class="badge bg-warning text-dark fs-6 px-3 py-2 rounded-pill">${pendingOrders}</span>
                    </div>
                    
                    <div class="d-flex justify-content-between align-items-center py-3 border-bottom">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-circle d-flex align-items-center justify-content-center" style="width:40px;height:40px;background:rgba(13,110,253,0.1)"><i class="fas fa-truck text-primary"></i></div>
                            <div>
                                <div class="fw-semibold">Đang giao hàng</div>
                                <div class="small text-muted">Shipper đang vận chuyển</div>
                            </div>
                        </div>
                        <span class="badge bg-primary fs-6 px-3 py-2 rounded-pill">${shippingOrders}</span>
                    </div>
                    
                    <div class="d-flex justify-content-between align-items-center py-3 border-bottom">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-circle d-flex align-items-center justify-content-center" style="width:40px;height:40px;background:rgba(25,135,84,0.1)"><i class="fas fa-check-circle text-success"></i></div>
                            <div>
                                <div class="fw-semibold">Hoàn thành</div>
                                <div class="small text-muted">Giao hàng thành công</div>
                            </div>
                        </div>
                        <span class="badge bg-success fs-6 px-3 py-2 rounded-pill">${completedOrders}</span>
                    </div>
                    
                    <div class="d-flex justify-content-between align-items-center py-3">
                        <div class="d-flex align-items-center gap-3">
                            <div class="rounded-circle d-flex align-items-center justify-content-center" style="width:40px;height:40px;background:rgba(220,53,69,0.1)"><i class="fas fa-times-circle text-danger"></i></div>
                            <div>
                                <div class="fw-semibold">Đã hủy</div>
                                <div class="small text-muted">Đơn hàng bị hủy bỏ</div>
                            </div>
                        </div>
                        <span class="badge bg-danger fs-6 px-3 py-2 rounded-pill">${cancelledOrders}</span>
                    </div>
                </div>
            </div>
            
            <!-- Top sản phẩm bán chạy -->
            <div class="col-md-7">
                <div class="content-card h-100">
                    <h6 class="fw-bold mb-4"><i class="fas fa-fire text-danger me-2"></i> Top 5 Sản Phẩm Bán Chạy</h6>
                    
                    <c:set var="rank" value="0"/>
                    <c:forEach var="entry" items="${topProducts}">
                        <c:set var="rank" value="${rank + 1}"/>
                        <div class="d-flex justify-content-between align-items-center py-3 ${rank < 5 ? 'border-bottom' : ''}">
                            <div class="d-flex align-items-center gap-3">
                                <div class="rounded-circle d-flex align-items-center justify-content-center fw-bold ${rank <= 3 ? 'text-white' : 'text-muted bg-light'}" 
                                     style="width:36px;height:36px;font-size:14px;${rank == 1 ? 'background:linear-gradient(135deg,#ff6b35,#e11b1e)' : rank == 2 ? 'background:linear-gradient(135deg,#6ba2ff,#4e73df)' : rank == 3 ? 'background:linear-gradient(135deg,#3ce4a5,#1cc88a)' : ''}">
                                    #${rank}
                                </div>
                                <div>
                                    <div class="fw-semibold text-dark" style="font-size: 14px;">${entry.key}</div>
                                </div>
                            </div>
                            <div class="text-end">
                                <span class="fw-bold text-danger">${entry.value} đã bán</span>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <c:if test="${empty topProducts}">
                        <div class="text-center text-muted py-4"><i class="fas fa-chart-bar fa-2x mb-2 opacity-50"></i><p class="small">Chưa có dữ liệu bán hàng</p></div>
                    </c:if>
                </div>
            </div>
        </div>

        <!-- ROW 3: PHÂN BỐ SẢN PHẨM THEO DANH MỤC -->
        <div class="content-card">
            <h6 class="fw-bold mb-4"><i class="fas fa-chart-pie text-warning me-2"></i> Phân Bố Sản Phẩm Theo Danh Mục</h6>
            <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-3">
                <c:forEach var="entry" items="${categoryStats}">
                    <div class="col">
                        <div class="text-center p-3 rounded-3 border" style="transition: 0.2s;" onmouseover="this.style.boxShadow='0 4px 12px rgba(0,0,0,0.08)';this.style.transform='translateY(-3px)'" onmouseout="this.style.boxShadow='none';this.style.transform='none'">
                            <div class="fw-bold text-danger fs-4">${entry.value}</div>
                            <div class="small text-muted fw-semibold mt-1" style="font-size: 12px;">${entry.key}</div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <!-- ROW 4: QUICK LINKS -->
        <div class="row g-4 mt-2">
            <div class="col-md-4">
                <a href="admin-products" class="text-decoration-none">
                    <div class="content-card text-center" style="transition:0.3s;cursor:pointer" onmouseover="this.style.transform='translateY(-5px)';this.style.boxShadow='0 10px 25px rgba(225,27,30,0.1)'" onmouseout="this.style.transform='none';this.style.boxShadow='var(--shadow-soft)'">
                        <i class="fas fa-boxes fa-2x text-danger mb-3"></i>
                        <h6 class="fw-bold">Quản Lý Sản Phẩm</h6>
                        <p class="small text-muted mb-0">Thêm, sửa, xóa sản phẩm</p>
                    </div>
                </a>
            </div>
            <div class="col-md-4">
                <a href="admin-orders" class="text-decoration-none">
                    <div class="content-card text-center" style="transition:0.3s;cursor:pointer" onmouseover="this.style.transform='translateY(-5px)';this.style.boxShadow='0 10px 25px rgba(13,110,253,0.1)'" onmouseout="this.style.transform='none';this.style.boxShadow='var(--shadow-soft)'">
                        <i class="fas fa-shopping-cart fa-2x text-primary mb-3"></i>
                        <h6 class="fw-bold">Quản Lý Đơn Hàng</h6>
                        <p class="small text-muted mb-0">Xem và xử lý đơn hàng</p>
                    </div>
                </a>
            </div>
            <div class="col-md-4">
                <a href="admin-members" class="text-decoration-none">
                    <div class="content-card text-center" style="transition:0.3s;cursor:pointer" onmouseover="this.style.transform='translateY(-5px)';this.style.boxShadow='0 10px 25px rgba(25,135,84,0.1)'" onmouseout="this.style.transform='none';this.style.boxShadow='var(--shadow-soft)'">
                        <i class="fas fa-users fa-2x text-success mb-3"></i>
                        <h6 class="fw-bold">Quản Lý Hội Viên</h6>
                        <p class="small text-muted mb-0">Danh sách thành viên</p>
                    </div>
                </a>
            </div>
        </div>

    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        // Dữ liệu từ Backend
        const rawCategoryStats = ${jsonCategoryStats};
        const rawDailyRevenue = ${jsonDailyRevenue};

        // 1. Vẽ Biểu đồ Tròn (Tỷ trọng Sản phẩm)
        const catLabels = Object.keys(rawCategoryStats);
        const catData = Object.values(rawCategoryStats);

        const ctxPie = document.getElementById('categoryChart').getContext('2d');
        new Chart(ctxPie, {
            type: 'doughnut',
            data: {
                labels: catLabels,
                datasets: [{
                    data: catData,
                    backgroundColor: [
                        '#e11b1e', '#ffc107', '#0d6efd', '#198754', '#0dcaf0', '#6f42c1', '#fd7e14'
                    ],
                    borderWidth: 0,
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: { boxWidth: 12, font: { size: 11 } }
                    }
                },
                cutout: '65%'
            }
        });

        // 2. Vẽ Biểu đồ Miền (Doanh thu Từng ngày)
        const revLabels = Object.keys(rawDailyRevenue);
        const revData = Object.values(rawDailyRevenue);

        const ctxArea = document.getElementById('revenueChart').getContext('2d');
        
        // Tạo gradient màu đỏ cho Area chart
        let gradient = ctxArea.createLinearGradient(0, 0, 0, 300);
        gradient.addColorStop(0, 'rgba(225, 27, 30, 0.5)'); // Đỏ WinMart mờ
        gradient.addColorStop(1, 'rgba(225, 27, 30, 0.0)');

        new Chart(ctxArea, {
            type: 'line',
            data: {
                labels: revLabels,
                datasets: [{
                    label: 'Doanh thu (VNĐ)',
                    data: revData,
                    fill: true,
                    backgroundColor: gradient,
                    borderColor: '#e11b1e',
                    borderWidth: 2,
                    pointBackgroundColor: '#fff',
                    pointBorderColor: '#e11b1e',
                    pointBorderWidth: 2,
                    pointRadius: 4,
                    pointHoverRadius: 6,
                    tension: 0.4 // Làm mượt đường cong
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                let value = context.raw || 0;
                                return value.toLocaleString('vi-VN') + ' ₫';
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        grid: { borderDash: [2, 4], color: '#e9ecef' },
                        ticks: {
                            callback: function(value) {
                                if(value >= 1000000) return (value/1000000) + ' Tr';
                                if(value >= 1000) return (value/1000) + ' K';
                                return value;
                            }
                        }
                    },
                    x: {
                        grid: { display: false }
                    }
                }
            }
        });
    </script>
</body>
</html>