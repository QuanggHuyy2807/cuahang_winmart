<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Kết Quả Tìm Kiếm: ${keyword} - WinMart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css?v=2">
</head>
<body>
    <!-- HEADER -->
    <header class="wm-header">
        <div class="container d-flex align-items-center justify-content-between">
            <a href="home" class="text-white text-decoration-none">
                <div class="brand-logo">WinMart</div>
            </a>
            <div class="input-group w-50 search-container">
                <form action="search" method="get" class="w-100 d-flex">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" name="q" class="form-control search-bar" placeholder="Tìm kiếm sản phẩm..." value="${keyword}">
                </form>
            </div>
            <div class="d-flex align-items-center gap-2">
                <button type="button" class="btn btn-outline-light btn-sm rounded-pill px-3" data-bs-toggle="offcanvas" data-bs-target="#wishlistOffcanvas">
                    <i class="fas fa-heart text-danger me-1"></i> Yêu thích
                </button>
                <a href="cart" class="cart-btn"><i class="fas fa-shopping-cart"></i> Giỏ hàng (<c:out value="${sessionScope.cartCount != null ? sessionScope.cartCount : 0}"/>)</a>
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <div class="dropdown">
                            <a href="#" class="text-white text-decoration-none dropdown-toggle member-btn" data-bs-toggle="dropdown">
                                <i class="fas fa-user-circle fs-5"></i> ${sessionScope.currentUser.fullName}
                            </a>
                            <ul class="dropdown-menu shadow-lg border-0 rounded-3 mt-2">
                                <li><a class="dropdown-item py-2" href="my-orders"><i class="fas fa-receipt text-muted me-2"></i> Đơn hàng của tôi</a></li>
                                <c:if test="${sessionScope.currentUser.role == 'admin'}">
                                    <li><a class="dropdown-item py-2 fw-semibold" href="admin-dashboard"><i class="fas fa-cog text-danger me-2"></i> Quản trị hệ thống</a></li>
                                </c:if>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger py-2 fw-semibold" href="logout"><i class="fas fa-sign-out-alt me-2"></i> Đăng xuất</a></li>
                            </ul>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="login" class="member-btn"><i class="fas fa-user"></i> Đăng nhập</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </header>

    <div class="container my-4">
        <!-- Breadcrumb & Tiêu đề -->
        <div class="d-flex align-items-center justify-content-between mb-3 flex-wrap gap-2">
            <div class="d-flex align-items-center gap-3">
                <a href="home" class="btn btn-outline-danger btn-sm rounded-pill px-3"><i class="fas fa-arrow-left me-1"></i> Trang chủ</a>
                <h5 class="m-0 fw-bold">
                    <c:choose>
                        <c:when test="${not empty keyword}">
                            Kết quả tìm kiếm cho: "<span class="text-danger">${keyword}</span>"
                            <span class="text-muted fw-normal" style="font-size: 14px;">(${totalResults != null ? totalResults : fn:length(products)} sản phẩm)</span>
                        </c:when>
                        <c:otherwise>
                            Tất cả sản phẩm (${totalResults != null ? totalResults : fn:length(products)})
                        </c:otherwise>
                    </c:choose>
                </h5>
            </div>
        </div>

        <!-- BỘ LỌC & SẮP XẾP SẢN PHẨM -->
        <div class="card border-0 shadow-sm rounded-4 p-3 mb-4 bg-white">
            <form action="search" method="get" id="filterForm" class="d-flex align-items-center justify-content-between flex-wrap gap-3">
                <input type="hidden" name="q" value="${keyword}">
                
                <!-- Lọc theo khoảng giá -->
                <div class="d-flex align-items-center gap-2 flex-wrap">
                    <span class="small fw-bold text-secondary"><i class="fas fa-filter text-danger me-1"></i> Khoảng giá:</span>
                    <a href="search?q=${keyword}&sort=${selectedSort}&catId=${selectedCatId}" class="btn btn-sm rounded-pill ${empty selectedPriceRange ? 'btn-danger' : 'btn-outline-secondary'}">Tất cả</a>
                    <a href="search?q=${keyword}&priceRange=under50k&sort=${selectedSort}&catId=${selectedCatId}" class="btn btn-sm rounded-pill ${selectedPriceRange eq 'under50k' ? 'btn-danger' : 'btn-outline-secondary'}">&lt; 50.000₫</a>
                    <a href="search?q=${keyword}&priceRange=50k-100k&sort=${selectedSort}&catId=${selectedCatId}" class="btn btn-sm rounded-pill ${selectedPriceRange eq '50k-100k' ? 'btn-danger' : 'btn-outline-secondary'}">50k - 100k</a>
                    <a href="search?q=${keyword}&priceRange=above100k&sort=${selectedSort}&catId=${selectedCatId}" class="btn btn-sm rounded-pill ${selectedPriceRange eq 'above100k' ? 'btn-danger' : 'btn-outline-secondary'}">&gt; 100.000₫</a>
                </div>

                <!-- Sắp xếp theo -->
                <div class="d-flex align-items-center gap-2">
                    <span class="small fw-bold text-secondary"><i class="fas fa-sort-amount-down text-danger me-1"></i> Sắp xếp:</span>
                    <select name="sort" class="form-select form-select-sm rounded-pill shadow-none" style="width: 170px;" onchange="this.form.submit()">
                        <option value="" ${empty selectedSort ? 'selected' : ''}>Mặc định</option>
                        <option value="price_asc" ${selectedSort eq 'price_asc' ? 'selected' : ''}>Giá: Thấp đến Cao</option>
                        <option value="price_desc" ${selectedSort eq 'price_desc' ? 'selected' : ''}>Giá: Cao đến Thấp</option>
                        <option value="discount_desc" ${selectedSort eq 'discount_desc' ? 'selected' : ''}>Khuyến mãi nhiều nhất</option>
                        <option value="name_asc" ${selectedSort eq 'name_asc' ? 'selected' : ''}>Tên A - Z</option>
                    </select>
                </div>
            </form>
        </div>

        <c:choose>
            <c:when test="${empty products}">
                <div class="text-center py-5">
                    <i class="fas fa-search fa-4x text-muted mb-3 opacity-50"></i>
                    <h5 class="text-muted fw-semibold">Không tìm thấy sản phẩm nào!</h5>
                    <p class="text-muted">Thử tìm kiếm với từ khóa khác hoặc bỏ các bộ lọc nhé.</p>
                    <a href="search" class="btn btn-outline-danger rounded-pill px-4 py-2 mt-2">Xem tất cả sản phẩm</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row row-cols-1 row-cols-sm-2 row-cols-md-4 row-cols-lg-5 g-4">
                    <c:forEach var="p" items="${products}">
                        <div class="col">
                            <div class="product-card position-relative">
                                <!-- Nút Yêu thích (Wishlist) -->
                                <button type="button" class="btn btn-sm position-absolute top-0 end-0 m-2 rounded-circle p-1 wm-wishlist-toggle-btn border-0 shadow-sm" style="background: rgba(255,255,255,0.85); width: 32px; height: 32px; z-index: 5;" data-product-id="${p.id}" onclick="window.toggleWishlist(${p.id}, '${p.name}', ${p.price}, '${p.imageUrl}', '<fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫', this)">
                                    <i class="far fa-heart"></i>
                                </button>

                                <c:if test="${p.discountBadge > 0}">
                                    <div class="discount-badge">-${p.discountBadge}%</div>
                                </c:if>
                                <a href="product?id=${p.id}" class="text-decoration-none">
                                    <div class="product-img-wrapper">
                                        <img src="${p.imageUrl}" class="product-img" alt="${p.name}">
                                    </div>
                                    <div class="product-name text-dark">${p.name}</div>
                                </a>
                                <div class="price-container mt-auto">
                                    <div class="d-flex align-items-end gap-2 mb-1">
                                        <div class="price-current"><fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫</div>
                                        <c:choose>
                                            <c:when test="${p.oldPrice > p.price}">
                                                <div class="price-old"><fmt:formatNumber value="${p.oldPrice}" pattern="#,###"/> ₫</div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="price-old" style="visibility: hidden;">0 ₫</div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    
                                    <!-- Member Price & Points -->
                                    <div class="member-price-box bg-light border border-danger border-opacity-25 rounded-2 p-2 mt-2">
                                        <div class="d-flex justify-content-between align-items-center">
                                            <span class="badge bg-danger text-white rounded-1 fw-bold" style="font-size: 9px; padding: 3px 5px;">HỘI VIÊN WIN</span>
                                            <span class="fw-bold text-danger" style="font-size: 13px;"><fmt:formatNumber value="${p.price * 0.95}" pattern="#,###"/> ₫</span>
                                        </div>
                                        <div class="text-success mt-1 fw-semibold" style="font-size: 11px;">
                                            <i class="fas fa-coins me-1 text-warning"></i> Tích <fmt:formatNumber value="${p.price * 0.05}" pattern="#,###"/> điểm
                                        </div>
                                    </div>
                                </div>
                                <button type="button" class="btn btn-add-cart" onclick="window.ajaxAddToCart(${p.id}, 1, this)"><i class="fas fa-cart-plus me-1"></i> Thêm vào giỏ</button>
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
