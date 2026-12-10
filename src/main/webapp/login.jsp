<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng nhập - WinMart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <div class="auth-page-wrapper">
        <div class="auth-container">
            <!-- Header -->
            <div class="header-auth">
                <a href="home" class="text-secondary"><i class="fas fa-arrow-left"></i></a>
                <div class="logo">WinMart</div>
                <a href="home" class="text-secondary"><i class="fas fa-home"></i></a>
            </div>

            <div class="auth-title">Chào mừng trở lại!</div>
            <div class="auth-subtitle">Vui lòng đăng nhập để tiếp tục mua sắm</div>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger p-2 text-center border-0 rounded-3 small fw-semibold mb-4 shadow-sm" style="background: #ffe5e5; color: #d00;">
                    <i class="fas fa-exclamation-circle me-1"></i> ${error}
                </div>
            </c:if>

            <form action="login" method="post">
                <div class="form-floating-custom">
                    <input type="text" name="phone" placeholder="Số điện thoại *" required>
                </div>
                
                <div class="form-floating-custom">
                    <input type="password" name="password" id="pwd" placeholder="Mật khẩu *" required>
                    <i class="fas fa-eye eye-icon" onclick="togglePwd()"></i>
                </div>
                
                <div class="d-flex justify-content-end mb-4">
                    <a href="#" class="text-decoration-none fw-semibold" style="color: var(--wm-primary); font-size: 14px;">Quên mật khẩu?</a>
                </div>

                <button type="submit" class="btn-red-solid">Đăng Nhập</button>
                
                <div class="auth-divider">Hoặc tham gia cùng chúng tôi</div>
                
                <a href="register" class="btn-red-outline">Đăng Ký Hội Viên Mới</a>
            </form>
        </div>
    </div>

    <script>
        function togglePwd() {
            var pwd = document.getElementById("pwd");
            var icon = document.querySelector(".eye-icon");
            if (pwd.type === "password") {
                pwd.type = "text";
                icon.classList.remove("fa-eye");
                icon.classList.add("fa-eye-slash");
            } else {
                pwd.type = "password";
                icon.classList.remove("fa-eye-slash");
                icon.classList.add("fa-eye");
            }
        }
    </script>
</body>
</html>