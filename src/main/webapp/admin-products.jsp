<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Sản Phẩm - WinMart Admin</title>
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
        <a href="admin-products" class="active"><i class="fas fa-boxes"></i> Quản lý Sản phẩm</a>
        <a href="admin-orders"><i class="fas fa-shopping-cart"></i> Quản lý Đơn hàng</a>
        <a href="admin-members"><i class="fas fa-users"></i> Quản lý Hội viên</a>
        <div class="px-3 mb-2 mt-4 text-uppercase text-muted fw-bold" style="font-size: 11px; letter-spacing: 1px;">Liên Kết</div>
        <a href="home" style="color: #f6c23e;"><i class="fas fa-external-link-alt"></i> Storefront (Trang chủ)</a>
    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content">
        
        <!-- HEADER -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold text-dark m-0"><i class="fas fa-boxes text-danger me-2"></i> Quản Lý Sản Phẩm</h3>
                <p class="text-muted m-0 small mt-1">Tổng cộng <strong class="text-dark">${fn:length(products)}</strong> sản phẩm trong hệ thống kho hàng.</p>
            </div>
            <div>
                <button class="btn btn-danger shadow-sm fw-semibold rounded-3 px-4 py-2" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none;" data-bs-toggle="modal" data-bs-target="#addProductModal">
                    <i class="fas fa-plus-circle me-1"></i> Thêm sản phẩm mới
                </button>
            </div>
        </div>

        <!-- BỘ LỌC NHANH -->
        <div class="content-card mb-4" style="padding: 15px 20px;">
            <div class="d-flex align-items-center gap-3 flex-wrap">
                <div class="input-group" style="width: 350px;">
                    <span class="input-group-text bg-white border-end-0"><i class="fas fa-search text-muted"></i></span>
                    <input type="text" class="form-control border-start-0 ps-0" id="searchProduct" placeholder="Tìm kiếm sản phẩm..." style="box-shadow: none;" onkeyup="filterProducts()">
                </div>
                <select class="form-select" id="filterCategory" style="width: 220px;" onchange="filterProducts()">
                    <option value="">Tất cả danh mục</option>
                    <c:forEach var="cat" items="${categories}">
                        <option value="${cat.name}">${cat.name}</option>
                    </c:forEach>
                </select>
                <div class="ms-auto text-muted small fw-semibold">
                    Hiển thị: <span id="visibleCount" class="text-dark">${fn:length(products)}</span> / ${fn:length(products)} sản phẩm
                </div>
            </div>
        </div>

        <!-- BẢNG SẢN PHẨM -->
        <div class="content-card">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0" id="productTable">
                    <thead class="table-dark">
                        <tr>
                            <th style="width: 55px; border-top-left-radius: 8px;">ID</th>
                            <th style="width: 70px;">Ảnh</th>
                            <th>Tên Sản Phẩm</th>
                            <th>Danh Mục</th>
                            <th>Giá Bán</th>
                            <th style="width: 70px;">Giảm</th>
                            <th style="width: 90px;">Tồn Kho</th>
                            <th class="text-center" style="width: 120px; border-top-right-radius: 8px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${products}">
                            <tr>
                                <td class="fw-semibold text-muted small">#${p.id}</td>
                                <td><img src="${p.imageUrl}" width="45" height="45" class="object-fit-contain border rounded-3 p-1 bg-white"></td>
                                <td>
                                    <div class="fw-bold text-dark" style="font-size: 13px;">${p.name}</div>
                                </td>
                                <td>
                                    <span class="badge bg-light text-dark border fw-normal px-2 py-1" style="font-size: 12px;">${p.categoryName}</span>
                                </td>
                                <td>
                                    <span class="text-danger fw-bold"><fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫</span>
                                    <c:if test="${p.oldPrice > p.price}">
                                        <div class="small text-muted text-decoration-line-through"><fmt:formatNumber value="${p.oldPrice}" pattern="#,###"/> ₫</div>
                                    </c:if>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.discountBadge > 0}">
                                            <span class="badge bg-danger rounded-pill">-${p.discountBadge}%</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-light text-muted border rounded-pill">0%</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.stockQuantity <= 10}">
                                            <span class="badge bg-warning bg-opacity-10 text-warning-emphasis border border-warning border-opacity-25 px-2 py-1">
                                                <i class="fas fa-exclamation-triangle me-1"></i>${p.stockQuantity}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-2 py-1">
                                                <i class="fas fa-check-circle me-1"></i>${p.stockQuantity}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-center">
                                    <div class="d-flex gap-1 justify-content-center">
                                        <button class="btn btn-sm btn-light action-btn text-primary border" title="Sửa"
                                                onclick="openEditModal(${p.id}, '${p.name}', ${p.price}, ${p.oldPrice}, '${p.imageUrl}', ${p.discountBadge}, ${p.categoryId}, ${p.stockQuantity})">
                                            <i class="fas fa-edit"></i>
                                        </button>
                                        <a href="admin-delete-product?id=${p.id}" class="btn btn-sm btn-light action-btn text-danger border" title="Xóa" onclick="return confirm('Xóa sản phẩm: ${p.name}?')">
                                            <i class="fas fa-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <c:if test="${empty products}">
                <div class="text-center py-5 text-muted">
                    <i class="fas fa-box-open fa-3x mb-3 opacity-50"></i>
                    <p class="fw-semibold">Chưa có sản phẩm nào. Hãy thêm sản phẩm đầu tiên!</p>
                </div>
            </c:if>
        </div>
    </div>

    <!-- MODAL THÊM SẢN PHẨM -->
    <div class="modal fade" id="addProductModal" tabindex="-1">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg rounded-4">
                <div class="modal-header border-0 pb-0 px-4 pt-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-plus-circle text-danger me-2"></i> Thêm Sản Phẩm Mới</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="admin-add-product" method="post">
                    <div class="modal-body px-4 pt-3">
                        <div class="row g-3">
                            <div class="col-md-8">
                                <label class="form-label fw-semibold small">Tên sản phẩm <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="productName" placeholder="VD: Sữa tươi Vinamilk 1 lít" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Danh mục <span class="text-danger">*</span></label>
                                <select class="form-select" name="productCategory" required>
                                    <option value="">-- Chọn --</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat.id}">${cat.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Giá bán (₫) <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" name="productPrice" placeholder="35000" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Giá cũ (₫)</label>
                                <input type="number" class="form-control" name="productOldPrice" placeholder="Để trống nếu không giảm">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">% Giảm giá</label>
                                <input type="number" class="form-control" name="productDiscount" placeholder="15" min="0" max="99">
                            </div>
                            <div class="col-md-8">
                                <label class="form-label fw-semibold small">Link ảnh sản phẩm</label>
                                <input type="text" class="form-control" name="productImage" placeholder="https://cdn-crownx.winmart.vn/images/...">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Số lượng tồn kho</label>
                                <input type="number" class="form-control" name="productStock" placeholder="100" value="100">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0 px-4 pb-4">
                        <button type="button" class="btn btn-light fw-semibold px-4" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-danger fw-semibold px-4 shadow-sm" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none;">
                            <i class="fas fa-save me-1"></i> Lưu Sản Phẩm
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- MODAL CHỈNH SỬA SẢN PHẨM -->
    <div class="modal fade" id="editProductModal" tabindex="-1">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg rounded-4">
                <div class="modal-header border-0 pb-0 px-4 pt-4">
                    <h5 class="modal-title fw-bold"><i class="fas fa-edit text-primary me-2"></i> Chỉnh Sửa Sản Phẩm</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="admin-edit-product" method="post">
                    <input type="hidden" name="editProductId" id="editProductId">
                    <div class="modal-body px-4 pt-3">
                        <div class="row g-3">
                            <div class="col-md-8">
                                <label class="form-label fw-semibold small">Tên sản phẩm <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="editProductName" id="editProductName" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Danh mục <span class="text-danger">*</span></label>
                                <select class="form-select" name="editProductCategory" id="editProductCategory" required>
                                    <option value="">-- Chọn --</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat.id}">${cat.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Giá bán (₫) <span class="text-danger">*</span></label>
                                <input type="number" class="form-control" name="editProductPrice" id="editProductPrice" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Giá cũ (₫)</label>
                                <input type="number" class="form-control" name="editProductOldPrice" id="editProductOldPrice">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">% Giảm giá</label>
                                <input type="number" class="form-control" name="editProductDiscount" id="editProductDiscount" min="0" max="99">
                            </div>
                            <div class="col-md-8">
                                <label class="form-label fw-semibold small">Link ảnh sản phẩm</label>
                                <input type="text" class="form-control" name="editProductImage" id="editProductImage">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label fw-semibold small">Số lượng tồn kho</label>
                                <input type="number" class="form-control" name="editProductStock" id="editProductStock">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0 px-4 pb-4">
                        <button type="button" class="btn btn-light fw-semibold px-4" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary fw-semibold px-4 shadow-sm">
                            <i class="fas fa-save me-1"></i> Cập Nhật
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        function filterProducts() {
            var input = document.getElementById("searchProduct").value.toLowerCase();
            var catFilter = document.getElementById("filterCategory").value.toLowerCase();
            var rows = document.querySelectorAll("#productTable tbody tr");
            var visibleCount = 0;
            rows.forEach(function(row) {
                var name = row.cells[2].textContent.toLowerCase();
                var category = row.cells[3].textContent.toLowerCase().trim();
                var matchName = name.includes(input);
                var matchCat = catFilter === "" || category.includes(catFilter);
                if (matchName && matchCat) {
                    row.style.display = "";
                    visibleCount++;
                } else {
                    row.style.display = "none";
                }
            });
            document.getElementById("visibleCount").textContent = visibleCount;
        }

        function openEditModal(id, name, price, oldPrice, imageUrl, discount, categoryId, stock) {
            document.getElementById('editProductId').value = id;
            document.getElementById('editProductName').value = name;
            document.getElementById('editProductPrice').value = price;
            document.getElementById('editProductOldPrice').value = oldPrice > 0 ? oldPrice : '';
            document.getElementById('editProductImage').value = imageUrl;
            document.getElementById('editProductDiscount').value = discount > 0 ? discount : '';
            document.getElementById('editProductCategory').value = categoryId;
            document.getElementById('editProductStock').value = stock;
            var modal = new bootstrap.Modal(document.getElementById('editProductModal'));
            modal.show();
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
