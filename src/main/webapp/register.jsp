<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng ký hội viên - WinMart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <div class="auth-page-wrapper">
        <div class="auth-container">
            <!-- Header -->
            <div class="header-auth">
                <a href="login" class="text-secondary"><i class="fas fa-arrow-left"></i></a>
                <div class="logo">WinMart</div>
                <a href="home" class="text-secondary"><i class="fas fa-home"></i></a>
            </div>

            <div class="auth-title">Đăng ký hội viên WIN</div>
            <div class="auth-subtitle">Nhận ngay ưu đãi 20% cho thành viên mới</div>
            
            <c:if test="${not empty error}">
                <div class="alert alert-danger p-2 text-center border-0 rounded-3 small fw-semibold mb-4 shadow-sm" style="background: #ffe5e5; color: #d00;">
                    <i class="fas fa-exclamation-circle me-1"></i> ${error}
                </div>
            </c:if>

            <form action="register" method="post">
                <div class="form-floating-custom">
                    <input type="text" name="phone" placeholder="Số điện thoại *" required>
                </div>
                
                <div class="form-floating-custom">
                    <input type="password" name="password" id="pwd" placeholder="Mật khẩu *" required>
                    <i class="fas fa-eye eye-icon" onclick="togglePwd()"></i>
                </div>
                
                <div class="form-floating-custom">
                    <input type="text" name="fullName" placeholder="Họ và tên *" required>
                </div>
                
                <div class="form-floating-custom">
                    <input type="text" name="dob" placeholder="Ngày sinh *" onfocus="(this.type='date')" onblur="(this.type='text')" required>
                </div>
                
                <div class="radio-group-modern">
                    <label class="radio-card">
                        <input type="radio" name="gender" value="Nam" checked>
                        <div class="radio-label"><i class="fas fa-male"></i> Nam</div>
                    </label>
                    <label class="radio-card">
                        <input type="radio" name="gender" value="Nữ">
                        <div class="radio-label"><i class="fas fa-female"></i> Nữ</div>
                    </label>
                </div>
                
                <div class="form-floating-custom mb-3">
                    <input type="text" name="referralCode" placeholder="Mã giới thiệu (không bắt buộc)">
                </div>

                <div class="text-center mb-4" style="font-size: 13px; color: #666; line-height: 1.6;">
                    Bằng việc nhấn "Đăng Ký", bạn đồng ý với <br>
                    <a href="#" class="text-decoration-none fw-bold" style="color: var(--wm-primary);">Điều khoản & Chính sách</a> của hệ thống WinMart
                </div>

                <button type="submit" class="btn-red-solid">Hoàn Tất Đăng Ký</button>
                
                <div class="auth-divider">Đã có tài khoản?</div>
                
                <a href="login" class="btn-red-outline">Đăng Nhập Ngay</a>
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