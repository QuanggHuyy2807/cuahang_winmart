    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Siêu thị WinMart - Trang Chủ & Đặc Quyền Hội Viên</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css?v=3">
    <style>
        .category-section-header {
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 12px;
            margin-bottom: 20px;
        }
        .btn-view-all-cat {
            transition: all 0.25s ease;
        }
        .btn-view-all-cat:hover {
            transform: translateX(4px);
        }
        .flash-sale-badge {
            background: linear-gradient(135deg, #ff4d4f 0%, #d32029 100%);
            color: #fff;
            font-weight: 700;
        }
        .countdown-box {
            font-family: 'Consolas', 'Courier New', monospace;
            min-width: 32px;
            text-align: center;
        }
        .category-nav-pill {
            transition: all 0.2s ease;
        }
        .category-nav-pill:hover {
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <!-- HEADER WINMART -->
    <header class="wm-header">
        <div class="container d-flex align-items-center justify-content-between">
            <a href="home" class="text-white text-decoration-none">
                <div class="brand-logo">WinMart</div>
            </a>
            
            <div class="input-group w-50 search-container">
                <form action="search" method="get" class="w-100 d-flex">
                    <i class="fas fa-search search-icon"></i>
                    <input type="text" name="q" id="searchInput" class="form-control search-bar" placeholder="Giảm thêm 20% Rau WinEco & Thịt MeatDeli">
                </form>
            </div>

            <div class="d-flex align-items-center gap-2">
                <button type="button" class="btn btn-outline-light btn-sm rounded-pill px-3 fw-semibold text-white d-flex align-items-center gap-1 border-opacity-50" data-bs-toggle="offcanvas" data-bs-target="#wishlistOffcanvas" style="background: rgba(255,255,255,0.15);">
                    <i class="fas fa-heart text-danger"></i> Yêu thích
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
                        <div class="d-flex gap-2">
                            <a href="login" class="member-btn"><i class="fas fa-user"></i> Đăng nhập</a>
                            <a href="register" class="btn-register-header text-decoration-none">Đăng ký hội viên</a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </header>

    <!-- SUB-NAV VỚI MEGA MENU DANH MỤC -->
    <div class="nav-categories">
        <div class="container d-flex justify-content-between align-items-center">
            <!-- NÚT DANH MỤC VỚI DROPDOWN -->
            <div class="category-dropdown-wrapper">
                <div class="fw-bold text-danger category-toggle" id="categoryToggle">
                    <i class="fas fa-bars me-2"></i> Danh mục sản phẩm toàn hệ thống <i class="fas fa-chevron-down ms-1" style="font-size: 11px;"></i>
                </div>
                
                <!-- MEGA MENU -->
                <div class="category-mega-menu" id="categoryMenu">
                    <div class="mega-menu-list">
                        <a href="offers" class="mega-menu-item bg-danger text-white" style="font-weight: 700;">
                            <span><i class="fas fa-tag me-2"></i> Giá Siêu Rẻ - Flash Sale</span>
                        </a>
                        <a href="offers" class="mega-menu-item">
                            <span><i class="fas fa-crown text-warning me-2"></i> Ưu Đãi Hội Viên</span>
                            <i class="fas fa-chevron-right mega-menu-arrow"></i>
                        </a>
                        <c:forEach var="cat" items="${categories}">
                            <a href="home?catId=${cat.id}" class="mega-menu-item ${cat.id == selectedCatId ? 'active' : ''}">
                                <span><i class="${cat.icon} text-danger me-2"></i> ${cat.name}</span>
                                <i class="fas fa-chevron-right mega-menu-arrow"></i>
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>
            
            <div class="text-muted d-flex gap-4">
                <a href="home" class="text-decoration-none ${empty selectedCatId ? 'text-danger fw-bold' : 'text-muted'}">
                    <i class="fas fa-fire me-1"></i> Trang chủ
                </a>
                <span><i class="fas fa-headset me-1"></i> Tổng đài: 1900 636 683</span>
            </div>
        </div>
    </div>

    <div class="container mb-5">
        <!-- VIP MEMBER CARD -->
        <c:if test="${not empty sessionScope.currentUser}">
            <div class="member-banner-card mb-4 mt-2 d-flex flex-column flex-md-row justify-content-between align-items-center gap-3">
                <div>
                    <h4 class="fw-bold mb-2 d-flex align-items-center">
                        <i class="fas fa-id-card me-2 text-warning"></i> Thẻ Hội Viên WinMart VIP
                    </h4>
                    <p class="mb-0 text-light" style="opacity: 0.9;">
                        Xin chào, <strong class="text-white">${sessionScope.currentUser.fullName}</strong> — Tận hưởng đặc quyền tích điểm và giảm giá trực tiếp.
                    </p>
                </div>
                <div class="member-stats-box text-center text-md-end">
                    <div class="small text-uppercase mb-1" style="color: #ccc; letter-spacing: 0.5px;">Hạng thẻ: <strong class="badge bg-warning text-dark ms-1">${sessionScope.currentUser.memberTier}</strong></div>
                    <div class="fw-bold text-warning" style="font-size: 24px;">
                        <fmt:formatNumber value="${sessionScope.currentUser.memberPoints}" pattern="#,###"/> Điểm
                    </div>
                    <a href="offers" class="btn btn-outline-warning btn-sm rounded-pill mt-2 fw-bold px-3">
                        <i class="fas fa-gift me-1"></i> Đổi Điểm
                    </a>
                </div>
            </div>
        </c:if>

        <c:choose>
            <%-- ==================== TRƯỜNG HỢP 1: XEM CHI TIẾT TẤT CẢ SẢN PHẨM CỦA 1 DANH MỤC ==================== --%>
            <c:when test="${not empty selectedCatId}">
                <!-- Category Banner Header -->
                <div class="category-header-banner p-4 rounded-3 text-white mb-4 mt-3 shadow-sm position-relative overflow-hidden" style="background: linear-gradient(135deg, #d31118, #9c0c11);">
                    <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 position-relative" style="z-index: 2;">
                        <div>
                            <a href="home" class="btn btn-light btn-sm rounded-pill px-3 fw-bold text-danger mb-2 shadow-sm">
                                <i class="fas fa-arrow-left me-1"></i> Quay lại trang chủ
                            </a>
                            <h3 class="fw-bold m-0 d-flex align-items-center">
                                <i class="${currentCategory.icon} text-warning me-2"></i> ${currentCategory.name}
                            </h3>
                            <p class="mb-0 text-white-50 small mt-1">
                                Hiển thị tất cả <strong>${totalCategoryProducts}</strong> sản phẩm chất lượng chuẩn WinMart
                            </p>
                        </div>
                        <!-- Danh mục khác -->
                        <div class="d-flex gap-1 flex-wrap">
                            <c:forEach var="cItem" items="${categories}">
                                <a href="home?catId=${cItem.id}" class="btn btn-sm rounded-pill category-nav-pill ${cItem.id == selectedCatId ? 'btn-warning text-dark fw-bold' : 'btn-outline-light'}" style="font-size: 12px;">
                                    ${cItem.name}
                                </a>
                            </c:forEach>
                        </div>
                    </div>
                </div>

                <!-- BỘ LỌC & SẮP XẾP CHO DANH MỤC -->
                <div class="card border-0 shadow-sm rounded-4 p-3 mb-4 bg-white">
                    <div class="d-flex align-items-center justify-content-between flex-wrap gap-3">
                        <!-- Lọc theo khoảng giá -->
                        <div class="d-flex align-items-center gap-2 flex-wrap">
                            <span class="small fw-bold text-secondary"><i class="fas fa-filter text-danger me-1"></i> Khoảng giá:</span>
                            <a href="home?catId=${selectedCatId}&sort=${selectedSort}" class="btn btn-sm rounded-pill ${empty selectedPriceRange ? 'btn-danger' : 'btn-outline-secondary'}">Tất cả</a>
                            <a href="home?catId=${selectedCatId}&priceRange=under50k&sort=${selectedSort}" class="btn btn-sm rounded-pill ${selectedPriceRange eq 'under50k' ? 'btn-danger' : 'btn-outline-secondary'}">&lt; 50.000₫</a>
                            <a href="home?catId=${selectedCatId}&priceRange=50k-100k&sort=${selectedSort}" class="btn btn-sm rounded-pill ${selectedPriceRange eq '50k-100k' ? 'btn-danger' : 'btn-outline-secondary'}">50k - 100k</a>
                            <a href="home?catId=${selectedCatId}&priceRange=above100k&sort=${selectedSort}" class="btn btn-sm rounded-pill ${selectedPriceRange eq 'above100k' ? 'btn-danger' : 'btn-outline-secondary'}">&gt; 100.000₫</a>
                        </div>

                        <!-- Sắp xếp theo -->
                        <div class="d-flex align-items-center gap-2">
                            <span class="small fw-bold text-secondary"><i class="fas fa-sort-amount-down text-danger me-1"></i> Sắp xếp:</span>
                            <select class="form-select form-select-sm rounded-pill shadow-none" style="width: 170px;" onchange="location.href='home?catId=${selectedCatId}&priceRange=${selectedPriceRange}&sort=' + this.value;">
                                <option value="" ${empty selectedSort ? 'selected' : ''}>Mặc định</option>
                                <option value="price_asc" ${selectedSort eq 'price_asc' ? 'selected' : ''}>Giá: Thấp đến Cao</option>
                                <option value="price_desc" ${selectedSort eq 'price_desc' ? 'selected' : ''}>Giá: Cao đến Thấp</option>
                                <option value="discount_desc" ${selectedSort eq 'discount_desc' ? 'selected' : ''}>Khuyến mãi nhiều nhất</option>
                                <option value="name_asc" ${selectedSort eq 'name_asc' ? 'selected' : ''}>Tên A - Z</option>
                            </select>
                        </div>
                    </div>
                </div>

                <!-- Danh sách toàn bộ sản phẩm của danh mục -->
                <div class="product-grid-container mt-0 rounded-3">
                    <c:choose>
                        <c:when test="${empty products}">
                            <div class="text-center py-5 text-muted">
                                <i class="fas fa-box-open fa-3x mb-3 opacity-50"></i>
                                <p class="fw-semibold">Chưa có sản phẩm nào phù hợp với bộ lọc trong danh mục này.</p>
                                <a href="home?catId=${selectedCatId}" class="btn btn-outline-danger btn-sm rounded-pill px-3">Xóa bộ lọc</a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="row row-cols-1 row-cols-sm-2 row-cols-md-4 row-cols-lg-5 g-4">
                                <c:forEach var="p" items="${products}">
                                    <div class="col">
                                        <div class="product-card position-relative">
                                            <!-- Nút Yêu thích (Wishlist) -->
                                            <button type="button" class="btn btn-sm position-absolute top-0 end-0 m-2 rounded-circle p-1 wm-wishlist-toggle-btn border-0 shadow-sm" style="background: rgba(255,255,255,0.85); width: 30px; height: 30px; z-index: 5;" data-product-id="${p.id}" onclick="window.toggleWishlist(${p.id}, '${p.name}', ${p.price}, '${p.imageUrl}', '<fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫', this)">
                                                <i class="far fa-heart"></i>
                                            </button>

                                            <c:if test="${p.discountBadge > 0}">
                                                <div class="discount-badge">-${p.discountBadge}%</div>
                                            </c:if>
                                            
                                            <a href="product?id=${p.id}" class="text-decoration-none">
                                                <div class="product-img-wrapper">
                                                    <img src="${p.imageUrl}" class="product-img" alt="${p.name}" loading="lazy" onerror="this.src='https://images.unsplash.com/photo-1542838132-92c53300491e?w=500&h=500&fit=crop'">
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
            </c:when>

            <%-- ==================== TRƯỜNG HỢP 2: TRANG CHỦ MẶC ĐỊNH (CHIA THEO CÁC DANH MỤC) ==================== --%>
            <c:otherwise>
                <!-- BANNER QUẢNG CÁO ĐẸP ĐÚNG CHUẨN WINMART -->
                <div class="row g-2 mb-4 mt-2">
                    <div class="col-md-8">
                        <div class="banner-main rounded-3 overflow-hidden position-relative h-100 shadow-sm" style="background: linear-gradient(135deg, #d31118, #9c0c11); min-height: 320px;">
                            <div class="p-4 p-md-5 text-white position-relative" style="z-index: 2;">
                                <div class="d-flex align-items-center mb-2">
                                    <span class="fw-bold me-2 text-uppercase" style="letter-spacing: 1px; font-size: 14px;">Đặc quyền dành riêng cho hội viên</span>
                                    <span class="badge bg-white text-danger rounded-pill px-3 fst-italic fw-bold border border-warning" style="font-size: 14px; box-shadow: 0 2px 5px rgba(0,0,0,0.2);">WIN</span>
                                </div>
                                <h3 class="fw-bold mb-0" style="color: #ffeb3b; text-shadow: 2px 2px 4px rgba(0,0,0,0.3); font-size: 1.8rem; text-transform: uppercase;">Được tặng điểm bằng</h3>
                                <div class="d-flex align-items-end mt-2">
                                    <h1 class="fw-bold fst-italic mb-0 lh-1" style="color: #ffeb3b; font-size: 7rem; text-shadow: 4px 4px 8px rgba(0,0,0,0.3); letter-spacing: -2px;">20<span style="font-size: 4rem;">%</span></h1>
                                    <div class="ms-3 pb-3">
                                        <h3 class="fw-bold text-white mb-0" style="text-shadow: 2px 2px 4px rgba(0,0,0,0.3);">GIÁ TRỊ SẢN PHẨM</h3>
                                        <div class="badge bg-danger border border-white rounded-pill px-3 py-2 mt-2 fst-italic shadow-sm">Mọi món đều ngon với MEATDeli & WinEco</div>
                                    </div>
                                </div>
                            </div>
                            <div class="position-absolute rounded-circle" style="width: 200px; height: 200px; background: rgba(255,255,255,0.1); top: -50px; right: -50px;"></div>
                            <div class="position-absolute rounded-circle" style="width: 300px; height: 300px; background: rgba(255,255,255,0.05); bottom: -100px; right: 10%;"></div>
                        </div>
                    </div>
                    <div class="col-md-4 d-flex flex-column gap-2">
                        <div class="banner-sub rounded-3 overflow-hidden position-relative shadow-sm" style="background: linear-gradient(135deg, #e32228, #b8161b); flex: 1; padding: 25px;">
                            <div class="text-white position-relative" style="z-index: 2;">
                                <span class="fw-bold text-uppercase" style="font-size: 11px; letter-spacing: 0.5px; opacity: 0.9;">Đặc quyền dành riêng cho Hội Viên</span>
                                <h4 class="fw-bold mt-2 mb-1" style="color: #ffeb3b; font-size: 22px;">TẶNG ĐIỂM BẰNG 20%</h4>
                                <div class="text-white fw-bold" style="font-size: 14px;">GIÁ TRỊ SẢN PHẨM</div>
                            </div>
                            <div class="position-absolute rounded-circle" style="width: 150px; height: 150px; background: rgba(255,255,255,0.1); bottom: -50px; right: -20px;"></div>
                        </div>
                        <div class="banner-sub rounded-3 overflow-hidden position-relative shadow-sm" style="background: linear-gradient(135deg, #cc1c21, #a31317); flex: 1; padding: 25px;">
                            <div class="text-white position-relative" style="z-index: 2;">
                                <span class="fw-bold text-uppercase" style="font-size: 11px; letter-spacing: 0.5px; opacity: 0.9;">Mọi món đều ngon với</span>
                                <h3 class="fw-bold text-white mt-2 mb-1 fst-italic">MEATDeli</h3>
                                <div class="fw-bold" style="color: #ffeb3b; font-size: 15px;">GIÁ SIÊU RẺ - TƯƠI NGON</div>
                            </div>
                            <div class="position-absolute rounded-circle" style="width: 100px; height: 100px; background: rgba(255,255,255,0.1); top: -20px; right: -20px;"></div>
                        </div>
                    </div>
                </div>

                <!-- 1. SẢN PHẨM ƯU ĐÃI HỘI VIÊN -->
                <div class="d-flex align-items-center justify-content-between mb-3 mt-5 border-bottom pb-2">
                    <h4 class="fw-bold m-0 d-flex align-items-center text-danger">
                        <i class="fas fa-crown text-warning me-2"></i> ƯU ĐÃI ĐẶC QUYỀN HỘI VIÊN WIN
                    </h4>
                    <a href="offers" class="text-decoration-none text-danger fw-semibold">Khám phá tất cả ưu đãi <i class="fas fa-angle-right ms-1"></i></a>
                </div>
                
                <div class="row row-cols-1 row-cols-sm-2 row-cols-md-4 row-cols-lg-5 g-3 mb-5">
                    <c:forEach var="p" items="${vipOffers}">
                        <div class="col">
                            <div class="product-card border-warning border shadow-sm position-relative">
                                <!-- Nút Yêu thích (Wishlist) -->
                                <button type="button" class="btn btn-sm position-absolute top-0 end-0 m-2 rounded-circle p-1 wm-wishlist-toggle-btn border-0 shadow-sm" style="background: rgba(255,255,255,0.85); width: 30px; height: 30px; z-index: 5;" data-product-id="${p.id}" onclick="window.toggleWishlist(${p.id}, '${p.name}', ${p.price}, '${p.imageUrl}', '<fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫', this)">
                                    <i class="far fa-heart"></i>
                                </button>

                                <c:if test="${p.discountBadge > 0}">
                                    <div class="discount-badge bg-warning text-dark border-0">-${p.discountBadge}%</div>
                                </c:if>
                                <a href="product?id=${p.id}" class="text-decoration-none">
                                    <div class="product-img-wrapper">
                                        <img src="${p.imageUrl}" class="product-img" alt="${p.name}" loading="lazy" onerror="this.src='https://images.unsplash.com/photo-1542838132-92c53300491e?w=500&h=500&fit=crop'">
                                    </div>
                                    <div class="product-name text-dark">${p.name}</div>
                                </a>
                                <div class="price-container mt-auto">
                                    <div class="d-flex align-items-end gap-2 mb-1">
                                        <div class="price-current text-muted text-decoration-line-through fs-6"><fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫</div>
                                    </div>
                                    <!-- Member Price & Points -->
                                    <div class="member-price-box bg-danger bg-opacity-10 border border-danger border-opacity-50 rounded-2 p-2 mt-2">
                                        <div class="d-flex justify-content-between align-items-center">
                                            <span class="badge bg-danger text-white rounded-1 fw-bold" style="font-size: 9px; padding: 3px 5px;">HỘI VIÊN</span>
                                            <span class="fw-bold text-danger fs-5"><fmt:formatNumber value="${p.price * 0.8}" pattern="#,###"/> ₫</span>
                                        </div>
                                        <div class="text-danger mt-1 fw-semibold text-center" style="font-size: 11px;">
                                            Giảm Sốc 20%
                                        </div>
                                    </div>
                                </div>
                                <button type="button" class="btn btn-warning fw-bold text-dark w-100 mt-3 rounded-pill" onclick="window.ajaxAddToCart(${p.id}, 1, this)"><i class="fas fa-cart-plus me-1"></i> Mua Ngay</button>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- 2. FLASH SALE: DUY NHẤT HÔM NAY (CHỈ SẢN PHẨM GIẢM GIÁ THẬT SỰ + ĐỒNG HỒ ĐẾM NGƯỢC) -->
                <div class="flash-sale-section mb-5">
                    <div class="flash-sale-header d-flex justify-content-between align-items-center rounded-top-3" style="background: linear-gradient(90deg, #ff4d4f 0%, #d32029 100%); padding: 14px 20px;">
                        <h5 class="m-0 fw-bold text-white text-uppercase d-flex align-items-center" style="font-size: 16px;">
                            <i class="fas fa-bolt text-warning me-2"></i> DUY NHẤT HÔM NAY - FLASH SALE GIÁ SỐC
                        </h5>
                        <div class="d-flex align-items-center gap-2">
                            <span class="text-white small fw-medium"><i class="far fa-clock me-1"></i> Kết thúc trong:</span>
                            <div class="d-flex gap-1 align-items-center">
                                <span class="badge bg-white text-danger px-2 py-1 fs-6 shadow-sm fw-bold countdown-box" id="cd-hours">05</span>
                                <span class="text-white fw-bold">:</span>
                                <span class="badge bg-white text-danger px-2 py-1 fs-6 shadow-sm fw-bold countdown-box" id="cd-minutes">11</span>
                                <span class="text-white fw-bold">:</span>
                                <span class="badge bg-white text-danger px-2 py-1 fs-6 shadow-sm fw-bold countdown-box" id="cd-seconds">46</span>
                            </div>
                        </div>
                    </div>

                    <div class="product-grid-container mt-0 rounded-bottom-3 shadow-sm" style="border: 1px solid #ff4d4f; border-top: none;">
                        <div class="row row-cols-1 row-cols-sm-2 row-cols-md-4 row-cols-lg-5 g-3">
                            <c:forEach var="p" items="${flashSaleProducts}">
                                <div class="col">
                                    <div class="product-card position-relative">
                                        <!-- Nút Yêu thích (Wishlist) -->
                                        <button type="button" class="btn btn-sm position-absolute top-0 end-0 m-2 rounded-circle p-1 wm-wishlist-toggle-btn border-0 shadow-sm" style="background: rgba(255,255,255,0.85); width: 30px; height: 30px; z-index: 5;" data-product-id="${p.id}" onclick="window.toggleWishlist(${p.id}, '${p.name}', ${p.price}, '${p.imageUrl}', '<fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫', this)">
                                            <i class="far fa-heart"></i>
                                        </button>

                                        <c:if test="${p.discountBadge > 0}">
                                            <div class="discount-badge">-${p.discountBadge}%</div>
                                        </c:if>
                                        
                                        <a href="product?id=${p.id}" class="text-decoration-none">
                                            <div class="product-img-wrapper">
                                                <img src="${p.imageUrl}" class="product-img" alt="${p.name}" loading="lazy" onerror="this.src='https://images.unsplash.com/photo-1542838132-92c53300491e?w=500&h=500&fit=crop'">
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
                    </div>
                </div>

                <!-- 3. CHIA THEO CÁC DANH MỤC TRÊN TRANG CHỦ -->
                <c:forEach var="cat" items="${categorySections}">
                    <div class="category-block mb-5">
                        <!-- Category Title Bar -->
                        <div class="category-section-header d-flex align-items-center justify-content-between">
                            <h4 class="fw-bold m-0 d-flex align-items-center text-dark">
                                <i class="${cat.icon} text-danger me-2"></i> ${cat.name}
                            </h4>
                            <a href="home?catId=${cat.id}" class="btn btn-outline-danger btn-sm rounded-pill px-3 fw-semibold btn-view-all-cat shadow-sm">
                                Xem tất cả (${cat.totalProducts}) <i class="fas fa-arrow-right ms-1"></i>
                            </a>
                        </div>

                        <!-- Top 5 Products per Category -->
                        <div class="row row-cols-1 row-cols-sm-2 row-cols-md-4 row-cols-lg-5 g-3">
                            <c:forEach var="p" items="${cat.products}">
                                <div class="col">
                                    <div class="product-card position-relative">
                                        <!-- Nút Yêu thích (Wishlist) -->
                                        <button type="button" class="btn btn-sm position-absolute top-0 end-0 m-2 rounded-circle p-1 wm-wishlist-toggle-btn border-0 shadow-sm" style="background: rgba(255,255,255,0.85); width: 30px; height: 30px; z-index: 5;" data-product-id="${p.id}" onclick="window.toggleWishlist(${p.id}, '${p.name}', ${p.price}, '${p.imageUrl}', '<fmt:formatNumber value="${p.price}" pattern="#,###"/> ₫', this)">
                                            <i class="far fa-heart"></i>
                                        </button>

                                        <c:if test="${p.discountBadge > 0}">
                                            <div class="discount-badge">-${p.discountBadge}%</div>
                                        </c:if>
                                        
                                        <a href="product?id=${p.id}" class="text-decoration-none">
                                            <div class="product-img-wrapper">
                                                <img src="${p.imageUrl}" class="product-img" alt="${p.name}" loading="lazy" onerror="this.src='https://images.unsplash.com/photo-1542838132-92c53300491e?w=500&h=500&fit=crop'">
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

                        <!-- Bottom "Xem thêm" Button -->
                        <div class="text-center mt-3">
                            <a href="home?catId=${cat.id}" class="btn btn-light border text-danger fw-bold px-4 py-2 rounded-pill shadow-sm" style="font-size: 14px; transition: all 0.2s;">
                                Xem thêm ${cat.totalProducts} sản phẩm ${cat.name} <i class="fas fa-chevron-right ms-1"></i>
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- SCRIPT ĐẾM NGƯỢC THỜI GIAN THẬT & SEARCH PLACEHOLDER -->
    <script>
        // Đồng hồ đếm ngược tự động chạy từng giây
        function startCountdown() {
            function updateTimer() {
                const now = new Date();
                // Đếm ngược đến hết ngày hôm nay (23:59:59)
                const endOfDay = new Date(now);
                endOfDay.setHours(23, 59, 59, 999);
                
                let diff = endOfDay.getTime() - now.getTime();
                if (diff <= 0) {
                    diff = 24 * 60 * 60 * 1000;
                }
                
                const hours = Math.floor(diff / (1000 * 60 * 60));
                const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
                const seconds = Math.floor((diff % (1000 * 60)) / 1000);
                
                const elHours = document.getElementById('cd-hours');
                const elMinutes = document.getElementById('cd-minutes');
                const elSeconds = document.getElementById('cd-seconds');
                
                if (elHours) elHours.textContent = String(hours).padStart(2, '0');
                if (elMinutes) elMinutes.textContent = String(minutes).padStart(2, '0');
                if (elSeconds) elSeconds.textContent = String(seconds).padStart(2, '0');
            }
            
            updateTimer();
            setInterval(updateTimer, 1000);
        }
        
        // Chạy đồng hồ khi trang load xong
        document.addEventListener('DOMContentLoaded', startCountdown);

        // Đổi placeholder ô tìm kiếm
        const placeholders = [
            "Giảm thêm 20% Rau WinEco & Thịt MeatDeli",
            "Mua 1 tặng 1 hàng tiêu dùng thiết yếu",
            "Sữa tươi các loại - Giá sốc độc quyền hôm nay",
            "Gạo ngon thượng hạng - Tích điểm hội viên ngay"
        ];
        let currentIndex = 0;
        const searchInput = document.getElementById('searchInput');
        if (searchInput) {
            setInterval(() => {
                searchInput.style.opacity = 0;
                setTimeout(() => {
                    currentIndex = (currentIndex + 1) % placeholders.length;
                    searchInput.placeholder = placeholders[currentIndex];
                    searchInput.style.opacity = 1;
                }, 300);
            }, 5000);
        }
        
        // Toggle mega menu danh mục
        const toggle = document.getElementById('categoryToggle');
        const menu = document.getElementById('categoryMenu');
        if (toggle && menu) {
            toggle.addEventListener('click', function(e) {
                e.stopPropagation();
                menu.classList.toggle('show');
            });
            document.addEventListener('click', function(e) {
                if (!menu.contains(e.target) && !toggle.contains(e.target)) {
                    menu.classList.remove('show');
                }
            });
        }
    </script>
    <style>
        #searchInput { transition: opacity 0.3s ease; }
    </style>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>