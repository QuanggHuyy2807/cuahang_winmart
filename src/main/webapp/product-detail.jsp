<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>${product.name} - WinMart</title>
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
                    <input type="text" name="q" class="form-control search-bar" placeholder="Tìm kiếm sản phẩm...">
                </form>
            </div>
            <div class="d-flex align-items-center gap-2">
                <a href="cart" class="cart-btn"><i class="fas fa-shopping-cart"></i> Giỏ hàng (<c:out value="${sessionScope.cartCount != null ? sessionScope.cartCount : 0}"/>)</a>
            </div>
        </div>
    </header>

    <div class="container my-4">
        <!-- Breadcrumb -->
        <nav class="mb-3" style="font-size: 14px;">
            <a href="home" class="text-decoration-none text-danger">Trang chủ</a>
            <span class="text-muted mx-1">/</span>
            <span class="text-muted">${product.categoryName}</span>
            <span class="text-muted mx-1">/</span>
            <span class="text-dark fw-semibold">${product.name}</span>
        </nav>

        <div class="row g-4">
            <!-- Ảnh sản phẩm -->
            <div class="col-md-5">
                <div class="card border-0 shadow-sm rounded-4 p-4 text-center" style="background: #fafafa;">
                    <img src="${product.imageUrl}" class="img-fluid" style="max-height: 350px; object-fit: contain;" alt="${product.name}">
                    <c:if test="${product.discountBadge > 0}">
                        <div class="position-absolute top-0 start-0 m-3">
                            <span class="badge bg-danger fs-6 rounded-pill px-3 py-2 shadow">-${product.discountBadge}%</span>
                        </div>
                    </c:if>
                </div>
            </div>

            <!-- Thông tin sản phẩm -->
            <div class="col-md-7">
                <div class="card border-0 shadow-sm rounded-4 p-4">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <span class="badge bg-light text-dark border fw-normal px-2 py-1" style="font-size: 12px;">
                            ${product.categoryName}
                        </span>
                        <!-- Rating Stars Header -->
                        <a href="#reviews" class="text-decoration-none d-flex align-items-center gap-1 small">
                            <span class="text-warning"><i class="fas fa-star"></i> <fmt:formatNumber value="${avgRating != null ? avgRating : 5.0}" pattern="0.0"/></span>
                            <span class="text-muted">(${reviewCount != null ? reviewCount : 0} đánh giá)</span>
                        </a>
                    </div>
                    
                    <h3 class="fw-bold mb-3">${product.name}</h3>
                    
                    <div class="d-flex align-items-center gap-3 mb-2">
                        <span class="text-danger fw-bold" style="font-size: 28px;"><fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫</span>
                        <c:if test="${product.oldPrice > product.price}">
                            <span class="text-muted text-decoration-line-through" style="font-size: 18px;"><fmt:formatNumber value="${product.oldPrice}" pattern="#,###"/> ₫</span>
                            <span class="badge bg-danger rounded-pill">-${product.discountBadge}%</span>
                        </c:if>
                    </div>

                    <!-- Member Price & Points Main Detail -->
                    <div class="member-price-box bg-light border border-danger border-opacity-25 rounded-3 p-3 mb-3 d-inline-block shadow-sm">
                        <div class="d-flex align-items-center gap-3">
                            <span class="badge bg-danger text-white rounded-2 fw-bold px-2 py-1 fs-6">HỘI VIÊN WIN</span>
                            <span class="fw-bold text-danger fs-5"><fmt:formatNumber value="${product.price * 0.95}" pattern="#,###"/> ₫</span>
                        </div>
                        <div class="text-success mt-2 fw-semibold fs-6">
                            <i class="fas fa-coins me-1 text-warning"></i> Bạn sẽ được tích <span class="fw-bold"><fmt:formatNumber value="${product.price * 0.05}" pattern="#,###"/> điểm</span> khi mua sản phẩm này
                        </div>
                    </div>

                    <div class="mb-3">
                        <c:choose>
                            <c:when test="${product.stockQuantity > 10}">
                                <span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-3 py-2">
                                    <i class="fas fa-check-circle me-1"></i> Còn hàng (${product.stockQuantity})
                                </span>
                            </c:when>
                            <c:when test="${product.stockQuantity > 0}">
                                <span class="badge bg-warning bg-opacity-10 text-warning-emphasis border border-warning border-opacity-25 px-3 py-2">
                                    <i class="fas fa-exclamation-triangle me-1"></i> Sắp hết hàng (${product.stockQuantity})
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25 px-3 py-2">
                                    <i class="fas fa-times-circle me-1"></i> Hết hàng
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <c:if test="${not empty product.description}">
                        <div class="mb-3">
                            <h6 class="fw-bold mb-2">Mô tả sản phẩm</h6>
                            <p class="text-muted" style="line-height: 1.8;">${product.description}</p>
                        </div>
                    </c:if>

                    <!-- Chọn số lượng & Nút hành động -->
                    <div class="d-flex align-items-center gap-3 mb-4">
                        <span class="fw-semibold small text-muted">Số lượng:</span>
                        <div class="input-group" style="width: 130px;">
                            <button class="btn btn-outline-secondary btn-sm" type="button" onclick="adjustDetailQty(-1)"><i class="fas fa-minus"></i></button>
                            <input type="number" id="detailQtyInput" class="form-control form-control-sm text-center fw-bold" value="1" min="1" max="${product.stockQuantity > 0 ? product.stockQuantity : 1}">
                            <button class="btn btn-outline-secondary btn-sm" type="button" onclick="adjustDetailQty(1)"><i class="fas fa-plus"></i></button>
                        </div>
                    </div>

                    <!-- Hàng nút Mua sắm & Yêu thích -->
                    <div class="d-flex gap-2 flex-wrap">
                        <button type="button" class="btn btn-danger fw-semibold px-4 py-2 rounded-3 shadow-sm flex-grow-1" style="background: linear-gradient(135deg, #ff474a, #e11b1e); border: none;" onclick="handleAddToCartClick(this)">
                            <i class="fas fa-cart-plus me-2"></i> Thêm vào giỏ hàng
                        </button>
                        <button type="button" class="btn btn-warning text-dark fw-bold px-4 py-2 rounded-3 shadow-sm flex-grow-1" onclick="handleBuyNowClick()">
                            <i class="fas fa-bolt text-danger me-1"></i> Mua ngay
                        </button>
                        <button type="button" class="btn btn-outline-danger px-3 py-2 rounded-3 wm-wishlist-toggle-btn" data-product-id="${product.id}" title="Lưu vào danh sách yêu thích" onclick="window.toggleWishlist(${product.id}, '${product.name}', ${product.price}, '${product.imageUrl}', '<fmt:formatNumber value="${product.price}" pattern="#,###"/> ₫', this)">
                            <i class="far fa-heart fs-5"></i>
                        </button>
                    </div>

                    <div class="mt-4 p-3 rounded-3 border" style="background: #f8f9fa;">
                        <div class="row g-2 text-center">
                            <div class="col-4">
                                <i class="fas fa-truck text-danger mb-1"></i>
                                <div class="small fw-semibold">Giao hàng nhanh 2h</div>
                            </div>
                            <div class="col-4">
                                <i class="fas fa-shield-alt text-danger mb-1"></i>
                                <div class="small fw-semibold">Hàng 100% tươi sạch</div>
                            </div>
                            <div class="col-4">
                                <i class="fas fa-undo text-danger mb-1"></i>
                                <div class="small fw-semibold">Đổi trả 7 ngày</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ========================================================== -->
        <!-- KHỐI ĐÁNH GIÁ & BÌNH LUẬN SẢN PHẨM (REVIEWS)              -->
        <!-- ========================================================== -->
        <div class="mt-5" id="reviews">
            <div class="card border-0 shadow-sm rounded-4 p-4">
                <div class="d-flex justify-content-between align-items-center border-bottom pb-3 mb-4 flex-wrap gap-2">
                    <h5 class="fw-bold m-0 d-flex align-items-center gap-2">
                        <i class="fas fa-comments text-danger"></i> Đánh Giá Từ Khách Hàng
                        <span class="badge bg-danger rounded-pill px-3 py-1 fs-6">${reviewCount}</span>
                    </h5>
                    <button class="btn btn-outline-danger btn-sm rounded-pill px-3" data-bs-toggle="collapse" data-bs-target="#writeReviewCollapse">
                        <i class="fas fa-pen me-1"></i> Viết đánh giá của bạn
                    </button>
                </div>

                <!-- Điểm đánh giá trung bình -->
                <div class="row g-4 align-items-center mb-4 bg-light p-3 rounded-4">
                    <div class="col-md-4 text-center border-end">
                        <div class="display-4 fw-bold text-danger"><fmt:formatNumber value="${avgRating != null ? avgRating : 5.0}" pattern="0.0"/></div>
                        <div class="text-warning mb-1 fs-5">
                            <c:forEach begin="1" end="5" var="i">
                                <i class="fas fa-star ${i <= avgRating ? 'text-warning' : 'text-secondary opacity-25'}"></i>
                            </c:forEach>
                        </div>
                        <div class="text-muted small">Dựa trên ${reviewCount} đánh giá thực tế</div>
                    </div>
                    <div class="col-md-8">
                        <div class="d-flex align-items-center gap-3 mb-1">
                            <span class="small fw-semibold" style="width: 50px;">5 sao</span>
                            <div class="progress flex-grow-1" style="height: 8px;">
                                <div class="progress-bar bg-warning" style="width: 85%;"></div>
                            </div>
                            <span class="small text-muted">85%</span>
                        </div>
                        <div class="d-flex align-items-center gap-3 mb-1">
                            <span class="small fw-semibold" style="width: 50px;">4 sao</span>
                            <div class="progress flex-grow-1" style="height: 8px;">
                                <div class="progress-bar bg-warning" style="width: 15%;"></div>
                            </div>
                            <span class="small text-muted">15%</span>
                        </div>
                        <div class="d-flex align-items-center gap-3">
                            <span class="small fw-semibold" style="width: 50px;">3 sao</span>
                            <div class="progress flex-grow-1" style="height: 8px;">
                                <div class="progress-bar bg-warning" style="width: 0%;"></div>
                            </div>
                            <span class="small text-muted">0%</span>
                        </div>
                    </div>
                </div>

                <!-- Form gửi đánh giá (Collapse) -->
                <div class="collapse mb-4" id="writeReviewCollapse">
                    <div class="card card-body border border-danger border-opacity-25 rounded-4 bg-white p-4">
                        <h6 class="fw-bold mb-3 text-danger"><i class="fas fa-star me-1"></i> Chia sẻ cảm nhận của bạn về sản phẩm</h6>
                        <form action="add-review" method="post">
                            <input type="hidden" name="productId" value="${product.id}">
                            
                            <c:if test="${empty sessionScope.currentUser}">
                                <div class="mb-3">
                                    <label class="form-label small fw-semibold">Họ và tên của bạn:</label>
                                    <input type="text" name="userName" class="form-control rounded-3" placeholder="Ví dụ: Nguyễn Văn A" required>
                                </div>
                            </c:if>

                            <div class="mb-3">
                                <label class="form-label small fw-semibold">Đánh giá số sao:</label>
                                <div class="d-flex gap-2 fs-4 text-warning" id="starRatingPicker">
                                    <i class="fas fa-star rating-star" data-rating="1" style="cursor: pointer;"></i>
                                    <i class="fas fa-star rating-star" data-rating="2" style="cursor: pointer;"></i>
                                    <i class="fas fa-star rating-star" data-rating="3" style="cursor: pointer;"></i>
                                    <i class="fas fa-star rating-star" data-rating="4" style="cursor: pointer;"></i>
                                    <i class="fas fa-star rating-star" data-rating="5" style="cursor: pointer;"></i>
                                </div>
                                <input type="hidden" name="rating" id="selectedRatingInput" value="5">
                            </div>

                            <div class="mb-3">
                                <label class="form-label small fw-semibold">Nhận xét chi tiết:</label>
                                <textarea name="comment" class="form-control rounded-3" rows="3" placeholder="Chia sẻ chất lượng sản phẩm, độ tươi ngon, đóng gói và thời gian giao hàng..." required></textarea>
                            </div>

                            <button type="submit" class="btn btn-danger rounded-pill px-4 fw-semibold shadow-sm">
                                <i class="fas fa-paper-plane me-1"></i> Gửi đánh giá ngay
                            </button>
                        </form>
                    </div>
                </div>

                <c:if test="${not empty sessionScope.reviewSuccess}">
                    <div class="alert alert-success alert-dismissible fade show rounded-3" role="alert">
                        <i class="fas fa-check-circle me-1"></i> ${sessionScope.reviewSuccess}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                    <c:remove var="reviewSuccess" scope="session" />
                </c:if>

                <!-- Danh sách bình luận -->
                <div class="reviews-list">
                    <c:choose>
                        <c:when test="${empty reviews}">
                            <div class="text-center py-4 text-muted">
                                <i class="far fa-comment-dots fa-3x mb-2 opacity-50"></i>
                                <p class="mb-0 fw-semibold">Chưa có đánh giá nào cho sản phẩm này.</p>
                                <small>Hãy là người đầu tiên trải nghiệm và để lại đánh giá nhé!</small>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="rev" items="${reviews}">
                                <div class="py-3 border-bottom">
                                    <div class="d-flex justify-content-between align-items-center mb-1">
                                        <div class="d-flex align-items-center gap-2">
                                            <div class="rounded-circle bg-danger bg-opacity-10 text-danger fw-bold d-flex align-items-center justify-content-center" style="width: 36px; height: 36px; font-size: 14px;">
                                                ${rev.userName.substring(0, 1).toUpperCase()}
                                            </div>
                                            <div>
                                                <span class="fw-bold small text-dark">${rev.userName}</span>
                                                <span class="badge bg-success bg-opacity-10 text-success ms-2" style="font-size: 10px;">
                                                    <i class="fas fa-check-circle"></i> Đã mua tại WinMart
                                                </span>
                                            </div>
                                        </div>
                                        <small class="text-muted" style="font-size: 11px;">${rev.createdAt}</small>
                                    </div>
                                    <div class="text-warning mb-2" style="font-size: 12px;">
                                        <c:forEach begin="1" end="5" var="s">
                                            <i class="fas fa-star ${s <= rev.rating ? 'text-warning' : 'text-secondary opacity-25'}"></i>
                                        </c:forEach>
                                    </div>
                                    <p class="mb-0 text-secondary" style="font-size: 13.5px; line-height: 1.6;">${rev.comment}</p>
                                </div>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <!-- Sản phẩm cùng danh mục -->
        <c:if test="${not empty relatedProducts}">
            <div class="mt-5">
                <h5 class="fw-bold mb-3"><i class="fas fa-th-large text-danger me-2"></i> Sản phẩm cùng danh mục</h5>
                <div class="row row-cols-1 row-cols-sm-2 row-cols-md-4 row-cols-lg-5 g-4">
                    <c:forEach var="p" items="${relatedProducts}">
                        <c:if test="${p.id != product.id}">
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
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </c:if>
    </div>

    <!-- Script điều khiển Số lượng, Mua ngay, Chọn sao đánh giá -->
    <script>
        function adjustDetailQty(delta) {
            const input = document.getElementById('detailQtyInput');
            if (!input) return;
            let val = parseInt(input.value) || 1;
            val = Math.max(1, val + delta);
            const max = parseInt(input.getAttribute('max')) || 999;
            if (val > max) val = max;
            input.value = val;
        }

        function handleAddToCartClick(btn) {
            const qty = parseInt(document.getElementById('detailQtyInput')?.value) || 1;
            window.ajaxAddToCart(${product.id}, qty, btn);
        }

        function handleBuyNowClick() {
            const qty = parseInt(document.getElementById('detailQtyInput')?.value) || 1;
            window.location.href = '${pageContext.request.contextPath}/add-to-cart?id=${product.id}&quantity=' + qty + '&buyNow=true';
        }

        // Chọn sao đánh giá
        document.addEventListener('DOMContentLoaded', function() {
            const starPicker = document.getElementById('starRatingPicker');
            const ratingInput = document.getElementById('selectedRatingInput');
            if (starPicker && ratingInput) {
                const stars = starPicker.querySelectorAll('.rating-star');
                stars.forEach(star => {
                    star.addEventListener('click', function() {
                        const r = parseInt(this.getAttribute('data-rating'));
                        ratingInput.value = r;
                        stars.forEach((s, idx) => {
                            if (idx < r) {
                                s.classList.remove('opacity-25', 'text-secondary');
                                s.classList.add('text-warning');
                            } else {
                                s.classList.remove('text-warning');
                                s.classList.add('opacity-25', 'text-secondary');
                            }
                        });
                    });
                });
            }
        });
    </script>

    <jsp:include page="footer.jsp" />

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
