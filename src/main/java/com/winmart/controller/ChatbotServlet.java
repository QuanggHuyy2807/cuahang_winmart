package com.winmart.controller;

import com.winmart.dao.OrderDAO;
import com.winmart.dao.ProductDAO;
import com.winmart.dao.VoucherDAO;
import com.winmart.model.Order;
import com.winmart.model.Product;
import com.winmart.model.User;
import com.winmart.model.Voucher;
import com.winmart.util.AIExplanationEngine;
import com.winmart.util.AIExplanationEngine.AIExplanationResult;
import com.winmart.util.GeminiAIService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@WebServlet(urlPatterns = {"/api/chatbot"})
public class ChatbotServlet extends HttpServlet {

    private ProductDAO productDAO = new ProductDAO();
    private OrderDAO orderDAO = new OrderDAO();
    private VoucherDAO voucherDAO = new VoucherDAO();
    private DecimalFormat currencyFormatter = new DecimalFormat("#,###");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(true);
        String action = request.getParameter("action");
        String apiKeyParam = request.getParameter("apiKey");

        // 0. XỬ LÝ QUẢN LÝ GOOGLE GEMINI API KEY QUA AJAX HOẶC COMMANDS
        if ("setKey".equalsIgnoreCase(action) && apiKeyParam != null) {
            String cleanKey = apiKeyParam.trim();
            session.setAttribute("gemini_api_key", cleanKey);
            writeJsonResponse(response, "🎉 **Đã lưu và kích hoạt Google Gemini AI thành công!**\nTừ bây giờ, mọi từ khóa hoặc câu hỏi của bạn sẽ được Gemini AI giải thích trực tiếp theo thời gian thực.", new ArrayList<>(), List.of("✨ Giải thích VietGAP", "✨ Lycopene là gì?", "🔥 Khuyến mãi hôm nay"), true);
            return;
        }

        if ("clearKey".equalsIgnoreCase(action)) {
            session.removeAttribute("gemini_api_key");
            writeJsonResponse(response, "🔄 Đã xóa API Key. Trợ lý đã chuyển về **WinMart Embedded AI Engine** tích hợp sẵn (100% miễn phí & không cần key).", new ArrayList<>(), List.of("✨ Giải thích VietGAP", "✨ Thịt mát MeatDeli"), false);
            return;
        }

        if ("getKeyStatus".equalsIgnoreCase(action)) {
            String activeKey = getActiveApiKey(request, session);
            boolean hasKey = activeKey != null && !activeKey.isEmpty();
            PrintWriter out = response.getWriter();
            out.print("{\"hasKey\":" + hasKey + ",\"maskedKey\":\"" + (hasKey ? maskKey(activeKey) : "") + "\"}");
            out.flush();
            return;
        }

        String rawMsg = request.getParameter("message");
        if (rawMsg == null || rawMsg.trim().isEmpty()) {
            rawMsg = "xin chào";
        }
        String msg = rawMsg.trim().toLowerCase();

        User currentUser = (User) session.getAttribute("currentUser");

        String replyText = "";
        List<Product> matchedProducts = new ArrayList<>();
        List<String> quickReplies = new ArrayList<>();
        boolean isAiExplained = false;

        // Xử lý lệnh cấu hình qua tin nhắn chat
        if (msg.startsWith("/setkey")) {
            String newKey = rawMsg.replaceFirst("(?i)/setkey", "").trim();
            if (!newKey.isEmpty()) {
                session.setAttribute("gemini_api_key", newKey);
                replyText = "🎉 **Đã kích hoạt Google Gemini AI thành công!**\nTừ bây giờ, mọi câu hỏi và từ khóa sẽ được AI giải thích chi tiết, thông minh theo thời gian thực.";
            } else {
                replyText = "⚠️ Cú pháp chưa đúng. Vui lòng gõ: `/setkey AIzaSy...` để lưu Google Gemini API Key!";
            }
            writeJsonResponse(response, replyText, matchedProducts, List.of("✨ Giải thích VietGAP", "✨ Lycopene là gì?"), true);
            return;
        }
        if (msg.startsWith("/clearkey")) {
            session.removeAttribute("gemini_api_key");
            replyText = "🔄 Đã xóa API Key. Trợ lý quay lại chế độ **WinMart Embedded AI Engine**!";
            writeJsonResponse(response, replyText, matchedProducts, List.of("✨ Giải thích VietGAP", "✨ MeatDeli là gì?"), false);
            return;
        }
        if (msg.equals("/key") || msg.equals("/status")) {
            String activeKey = getActiveApiKey(request, session);
            if (activeKey != null) {
                replyText = "⚡ **Trạng thái AI**: Đang sử dụng **Google Gemini AI Live** (Key: `" + maskKey(activeKey) + "`).";
            } else {
                replyText = "⚡ **Trạng thái AI**: Đang sử dụng **WinMart Embedded AI Engine** (Tích hợp sẵn trong hệ thống, không cần API Key).";
            }
            writeJsonResponse(response, replyText, matchedProducts, List.of("✨ Giải thích VietGAP", "✨ Gạo ST25"), true);
            return;
        }

        // 1. CHÀO HỎI
        if (msg.contains("chào") || msg.contains("hello") || msg.contains("hi") || msg.equals("alo") || msg.contains("bắt đầu")) {
            String nameGreeting = (currentUser != null) ? " " + currentUser.getFullName() : "";
            replyText = "Xin chào" + nameGreeting + "! Tôi là Trợ lý Ảo WinMart AI 🛒.\nTôi có thể giúp bạn:\n• 🧠 **Giải thích mọi từ khóa & thuật ngữ thực phẩm** (VietGAP, UHT, Lycopene, ST25...)\n• 🔍 Tìm kiếm thực phẩm & hàng tiêu dùng tươi ngon\n• 🍲 Gợi ý món ngon & mua nguyên liệu nấu ăn\n• 📦 Tra cứu trạng thái đơn hàng nhanh chóng\n• 🎁 Tư vấn voucher giảm giá & quyền lợi hội viên WIN!";
            quickReplies.add("✨ Giải thích VietGAP");
            quickReplies.add("✨ MeatDeli là gì?");
            quickReplies.add("✨ Lycopene trong cà chua");
            quickReplies.add("🔥 Khuyến mãi hôm nay");
            quickReplies.add("🍲 Hôm nay ăn gì?");
            quickReplies.add("📦 Tra cứu đơn hàng");
        }
        // 2. TRA CỨU ĐƠN HÀNG
        else if (msg.contains("đơn hàng") || msg.contains("tra cứu") || msg.contains("kiểm tra đơn") || msg.contains("tình trạng đơn") || msg.matches(".*\\b(đơn|order|mã)\\s*#?\\d+.*")) {
            Pattern pattern = Pattern.compile("(?i)(?:đơn|order|mã|#)\\s*#?(\\d+)");
            Matcher matcher = pattern.matcher(rawMsg);

            if (matcher.find()) {
                try {
                    int orderId = Integer.parseInt(matcher.group(1));
                    Order order = orderDAO.getOrderById(orderId);
                    if (order != null) {
                        String stVN = getStatusVietnamese(order.getStatus());
                        replyText = "📦 **Thông tin đơn hàng #" + order.getId() + "**:\n"
                                + "• Trạng thái: **" + stVN + "**\n"
                                + "• Khách hàng: " + (order.getUserName() != null ? order.getUserName() : "Khách hàng") + "\n"
                                + "• Ngày đặt: " + order.getCreatedAt() + "\n"
                                + "• Tổng tiền: " + currencyFormatter.format(order.getTotalAmount()) + " ₫\n"
                                + "• Địa chỉ nhận: " + order.getShippingAddress();
                        quickReplies.add("Xem chi tiết đơn #" + order.getId());
                        quickReplies.add("Mua sắm tiếp");
                    } else {
                        replyText = "Rất tiếc, WinMart không tìm thấy đơn hàng mã #" + orderId + ". Bạn vui lòng kiểm tra lại mã số đơn nhé!";
                        quickReplies.add("Xem danh sách đơn của tôi");
                    }
                } catch (Exception e) {
                    replyText = "Mã đơn hàng không hợp lệ. Bạn vui lòng nhập theo mẫu: 'đơn 12' hoặc '#12' nhé!";
                }
            } else if (currentUser != null) {
                List<Order> myOrders = orderDAO.getOrdersByUserId(currentUser.getId());
                if (myOrders.isEmpty()) {
                    replyText = "Chào " + currentUser.getFullName() + ", bạn hiện chưa có đơn hàng nào trên WinMart. Hãy dạo quanh cửa hàng và chọn những món yêu thích nhé!";
                    quickReplies.add("🔥 Khuyến mãi hôm nay");
                    quickReplies.add("Rau củ WinEco");
                } else {
                    Order latest = myOrders.get(0);
                    String stVN = getStatusVietnamese(latest.getStatus());
                    replyText = "Chào " + currentUser.getFullName() + ", bạn hiện có tổng cộng " + myOrders.size() + " đơn hàng.\n"
                            + "📌 **Đơn hàng gần nhất là #" + latest.getId() + "**:\n"
                            + "• Trạng thái: **" + stVN + "**\n"
                            + "• Tổng tiền: " + currencyFormatter.format(latest.getTotalAmount()) + " ₫\n"
                            + "• Ngày đặt: " + latest.getCreatedAt() + "\n"
                            + "Bạn có thể vào mục [Lịch sử đơn hàng](my-orders) để theo dõi chi tiết.";
                    quickReplies.add("Xem chi tiết đơn #" + latest.getId());
                    quickReplies.add("Xem tất cả đơn hàng");
                }
            } else {
                replyText = "Để tra cứu đơn hàng, bạn có thể:\n1. Nhập mã đơn (Ví dụ: **đơn 1**, **#5**)\n2. Hoặc [Đăng nhập](login) để xem toàn bộ lịch sử đơn hàng của bạn!";
                quickReplies.add("Đăng nhập tài khoản");
                quickReplies.add("🔥 Khuyến mãi hôm nay");
            }
        }
        // 3. TƯ VẤN CÔNG THỨC MÓN ĂN & NGUYÊN LIỆU ĐI CHỢ
        else if (msg.contains("ăn gì") || msg.contains("món gì") || msg.contains("công thức") || msg.contains("nấu") || msg.contains("lẩu") || msg.contains("canh chua") || msg.contains("thịt kho") || msg.contains("salad")) {
            if (msg.contains("canh chua")) {
                replyText = "🍲 **Công thức Canh chua cá hồi thanh mát**:\n"
                        + "1. Phi thơm hành tỏi, xào nhẹ cà chua cho lên màu đẹp.\n"
                        + "2. Thêm nước sôi, cho cá hồi tươi cắt khúc vào nấu chín tới.\n"
                        + "3. Nêm nước mắm Nam Ngư, me chua, hạt nêm vừa vị.\n"
                        + "4. Cho thêm giá đỗ, thì là hoặc hành hoa rồi tắt bếp.\n"
                        + "👉 Dưới đây là các nguyên liệu tươi sạch bạn có thể mua ngay tại WinMart:";
                matchedProducts = getSpecificProducts("Cá hồi", "Cà chua", "Nước mắm", "Hạt nêm");
            } else if (msg.contains("thịt kho") || msg.contains("kho tàu")) {
                replyText = "🥩 **Công thức Thịt kho tàu truyền thống**:\n"
                        + "1. Thịt heo MeatDeli cắt miếng vuông, chần sơ nước sôi.\n"
                        + "2. Ướp thịt với nước mắm, hành tím băm, tiêu, chút đường.\n"
                        + "3. Thắng nước màu hoặc kho cùng nước dừa tươi ngập thịt.\n"
                        + "4. Cho trứng gà luộc bóc vỏ vào kho lửa nhỏ đến khi thịt mềm rục.\n"
                        + "👉 Nguyên liệu chuẩn vị có sẵn tại WinMart:";
                matchedProducts = getSpecificProducts("Thịt heo", "Trứng gà", "Nước mắm", "Hạt nêm");
            } else if (msg.contains("salad") || msg.contains("giảm cân") || msg.contains("healthy")) {
                replyText = "🥗 **Salad rau củ sốt mè rang tươi mát, giữ dáng**:\n"
                        + "1. Rau xà lách, cà chua beef rửa sạch, cắt khúc vừa ăn.\n"
                        + "2. Có thể thêm trứng gà luộc cắt lát hoặc cá hồi áp chảo.\n"
                        + "3. Trộn đều với sốt mè rang hoặc dầu giấm ăn kèm.\n"
                        + "👉 Rau củ sạch chuẩn VietGAP WinEco:";
                matchedProducts = getSpecificProducts("Rau", "Cà chua", "Trứng gà", "Dầu");
            } else {
                replyText = "👩‍🍳 **Gợi ý mâm cơm gia đình 3 món tối nay**:\n"
                        + "1. Món mặn: Thịt heo xào hoặc kho đậm vị\n"
                        + "2. Món canh: Canh rau cải xanh nấu thịt băm thanh ngọt\n"
                        + "3. Cơm trắng: Gạo ST25 dẻo thơm nức mũi\n"
                        + "👉 Các nguyên liệu tươi sạch hôm nay đang có giá ưu đãi:";
                matchedProducts = getSpecificProducts("Thịt heo", "Rau", "Gạo", "Dầu ăn");
            }
            quickReplies.add("🍲 Canh chua cá hồi");
            quickReplies.add("🥩 Thịt kho tàu");
            quickReplies.add("🥗 Món Salad Healthy");
            quickReplies.add("🛒 Xem giỏ hàng");
        }
        // 4. ƯU ĐÃI, KHUYẾN MÃI & FLASH SALE
        else if (msg.contains("khuyến mãi") || msg.contains("ưu đãi") || msg.contains("giảm giá") || msg.contains("flash sale") || msg.contains("sale") || msg.contains("voucher") || msg.contains("mã giảm")) {
            List<Voucher> vouchers = voucherDAO.getAllVouchers();
            StringBuilder vInfo = new StringBuilder();
            for (Voucher v : vouchers) {
                vInfo.append("• Mã **").append(v.getCode()).append("**: ").append(v.getDescription()).append(" (Đổi bằng ").append(v.getPointsRequired()).append(" điểm)\n");
            }
            replyText = "🔥 **Siêu ưu đãi hôm nay tại WinMart**:\n"
                    + "• Hàng loạt sản phẩm Flash Sale giảm sâu tới 25%\n"
                    + "• Mã giảm giá độc quyền dành cho thành viên:\n"
                    + vInfo.toString()
                    + "👉 Bạn có thể ghé mục [Ưu đãi hội viên](offers) để đổi điểm lấy mã ngay!";
            matchedProducts = productDAO.getFlashSaleProducts(4);
            quickReplies.add("🎁 Đổi voucher hội viên");
            quickReplies.add("Sữa tươi giảm giá");
            quickReplies.add("Thịt cá tươi sống");
        }
        // 5. HỘI VIÊN WIN & ĐIỂM TÍCH LŨY
        else if (msg.contains("hội viên") || msg.contains("tích điểm") || msg.contains("điểm") || msg.contains("tier") || msg.contains("hạng")) {
            if (currentUser != null) {
                replyText = "✨ **Tài khoản Hội viên WIN của bạn**:\n"
                        + "• Khách hàng: **" + currentUser.getFullName() + "**\n"
                        + "• Hạng thẻ: **" + currentUser.getMemberTier() + "**\n"
                        + "• Điểm tích lũy hiện có: **" + currentUser.getMemberPoints() + " điểm** 🪙\n"
                        + "💡 Bạn được tích 5% giá trị đơn hàng thực tế vào điểm thưởng và giảm 5% giá sản phẩm độc quyền!";
            } else {
                replyText = "✨ **Đặc quyền Hội viên WIN**:\n"
                        + "• Tích lũy ngay 5% giá trị mỗi đơn hàng hoàn thành\n"
                        + "• Giá độc quyền rẻ hơn 5-20% cho thành viên\n"
                        + "• Đổi điểm lấy các voucher giảm giá 20k, 50k, 100k\n"
                        + "👉 Hãy [Đăng nhập](login) hoặc [Đăng ký](register) để kích hoạt ngay!";
            }
            quickReplies.add("🎁 Xem voucher đổi điểm");
            quickReplies.add("🔥 Khuyến mãi hôm nay");
        }
        // 6. PHÍ GIAO HÀNG & CHÍNH SÁCH ĐỔI TRẢ
        else if (msg.contains("ship") || msg.contains("giao hàng") || msg.contains("phí") || msg.contains("vận chuyển") || msg.contains("bao lâu")) {
            replyText = "🚚 **Chính sách Giao hàng WinMart**:\n"
                    + "• Miễn phí 100% phí vận chuyển cho đơn hàng từ **300.000 ₫**.\n"
                    + "• Giao siêu tốc trong 2 giờ tại 62 tỉnh thành trên toàn quốc.\n"
                    + "• Đóng gói thùng lạnh chuyên dụng bảo đảm rau củ và thịt cá luôn tươi mới!";
            quickReplies.add("Mua sắm ngay");
            quickReplies.add("Hỏi chính sách đổi trả");
        }
        else if (msg.contains("đổi trả") || msg.contains("hoàn tiền") || msg.contains("bảo hành") || msg.contains("hỏng") || msg.contains("lỗi")) {
            replyText = "🛡️ **Chính sách Đổi trả WinMart**:\n"
                    + "• Đổi trả miễn phí trong vòng **7 ngày** nếu sản phẩm lỗi, dập nát hoặc không đúng cam kết.\n"
                    + "• Hoàn tiền hoặc đổi sản phẩm mới 100% cực kỳ nhanh chóng.\n"
                    + "• Hotline hỗ trợ 24/7: **0247 1066866**.";
            quickReplies.add("Liên hệ tổng đài");
            quickReplies.add("Tiếp tục mua hàng");
        }
        // 7. THÔNG TIN LIÊN HỆ & TỔNG ĐÀI
        else if (msg.contains("hotline") || msg.contains("tổng đài") || msg.contains("liên hệ") || msg.contains("mở cửa") || msg.contains("địa chỉ")) {
            replyText = "📞 **Thông tin liên hệ WinMart**:\n"
                    + "• Tổng đài đặt hàng & CSKH: **0247 1066866**\n"
                    + "• Email: cskh@winmart.masangroup.com\n"
                    + "• Thời gian phục vụ: 7:00 - 22:00 tất cả các ngày trong tuần\n"
                    + "• Hệ thống siêu thị phủ sóng trên toàn quốc!";
            quickReplies.add("🔥 Khuyến mãi hôm nay");
            quickReplies.add("Mua sắm ngay");
        }
        // 8. NHÚNG AI TƯ VẤN, GIẢI THÍCH & GIỚI THIỆU SẢN PHẨM ĐỂ MUA HÀNG
        else {
            String keyword = cleanSearchKeyword(msg);
            String activeKey = getActiveApiKey(request, session);

            // Tìm kiếm sản phẩm trong kho WinMart
            List<Product> searchResults = productDAO.searchProducts(keyword);
            if (searchResults.isEmpty()) {
                for (String known : new String[]{"khoai tây", "khoai lang", "thịt bò", "thịt heo", "thịt lợn", "cá hồi", "cà chua", "cà rốt", "sữa tươi", "sữa chua", "trứng gà", "gạo st25", "gạo", "nước mắm", "dầu ăn", "rau cải", "rau muống", "bánh quy", "mì omachi", "thịt", "cá", "rau", "sữa"}) {
                    if (keyword.contains(known) || msg.contains(known)) {
                        keyword = known;
                        searchResults = productDAO.searchProducts(known);
                        break;
                    }
                }
            }

            // Bước A: Thử gọi Google Gemini AI Live nếu có API Key
            if (activeKey != null && !activeKey.isEmpty()) {
                String geminiPrompt = "Khách hàng siêu thị WinMart gửi yêu cầu: \"" + rawMsg + "\" (Từ khóa chính: \"" + keyword + "\"). "
                        + "Bạn là Chuyên viên tư vấn bán hàng, ẩm thực & dinh dưỡng cao cấp của WinMart. "
                        + "Hãy thực hiện các nội dung sau: "
                        + "1. Giới thiệu nguồn gốc, đặc điểm tươi ngon và lợi ích sức khỏe/dinh dưỡng của '" + keyword + "'. "
                        + "2. Gợi ý 2-3 món ăn ngon hấp dẫn dễ nấu tại nhà và các nguyên liệu kết hợp nên mua cùng tại WinMart. "
                        + "3. Hướng dẫn mẹo chọn và bảo quản thực phẩm tươi ngon. "
                        + "4. Giới thiệu và mời khách hàng xem các sản phẩm phù hợp đang có sẵn bên dưới để đặt mua ngay. "
                        + "Định dạng câu trả lời bằng Markdown đẹp mắt, thân thiện, có emoji và gạch đầu dòng (khoảng 150-200 từ).";
                String geminiReply = GeminiAIService.askGemini(geminiPrompt, activeKey);
                if (geminiReply != null && !geminiReply.trim().isEmpty()) {
                    replyText = "✨ **GIỚI THIỆU & TƯ VẤN MUA HÀNG TỪ GOOGLE GEMINI AI** ✨\n\n" + geminiReply;
                    isAiExplained = true;
                }
            }

            // Bước B: Nếu không có API Key hoặc Gemini chưa phản hồi, dùng WinMart AI Engine (Tích hợp sẵn)
            if (!isAiExplained) {
                // 1. Kiểm tra từ điển tri thức chuyên sâu (Khoai tây, VietGAP, MeatDeli, ST25, Lycopene, v.v.)
                AIExplanationResult expResult = AIExplanationEngine.explainKeyword(keyword, null);
                if (expResult != null) {
                    replyText = "✨ **GIỚI THIỆU & TƯ VẤN MUA HÀNG BỞI WINMART AI** ✨\n\n"
                            + "### " + expResult.title + "\n\n"
                            + expResult.explanation + "\n\n"
                            + "🛒 **WinMart xin gợi ý các sản phẩm chất lượng đang có sẵn bên dưới để bạn chọn mua ngay:**";
                    isAiExplained = true;
                } else if (!searchResults.isEmpty()) {
                    // 2. Tự động sinh bài giới thiệu & giải thích dinh dưỡng mua sắm dựa trên sản phẩm trong kho
                    replyText = AIExplanationEngine.generateShoppingIntro(keyword, searchResults);
                    isAiExplained = true;
                } else {
                    // 3. Trường hợp từ khóa chưa có sản phẩm trực tiếp trong kho
                    replyText = "✨ **TƯ VẤN MUA SẮM BỞI WINMART AI** ✨\n\n"
                            + "### Tư vấn tìm kiếm: " + capitalize(keyword) + "\n\n"
                            + "💡 **Về " + capitalize(keyword) + "**: Đây là nguyên liệu dinh dưỡng rất được ưa chuộng. Hiện tại sản phẩm cụ thể này trên hệ thống WinMart đang tạm hết hoặc chuẩn bị nhập lô mới về quầy.\n\n"
                            + "👉 WinMart xin gợi ý bạn các sản phẩm tươi ngon đang có ưu đãi Flash Sale bên dưới để bạn tham khảo mua sắm ngay nhé!";
                    isAiExplained = true;
                }
            }

            // Gắn danh sách sản phẩm gợi ý
            if (!searchResults.isEmpty()) {
                matchedProducts = searchResults.size() > 6 ? searchResults.subList(0, 6) : searchResults;
                // Nếu chỉ có 1 sản phẩm, bổ sung thêm sản phẩm gợi ý nấu kèm
                if (matchedProducts.size() == 1) {
                    List<Product> combo = getComplementaryProducts(keyword);
                    for (Product cp : combo) {
                        if (matchedProducts.size() < 4 && cp.getId() != matchedProducts.get(0).getId()) {
                            matchedProducts.add(cp);
                        }
                    }
                }
            } else {
                matchedProducts = productDAO.getFlashSaleProducts(4);
            }

            // Gợi ý nhanh (Quick Replies) theo từ khóa
            quickReplies.add("🍲 Món ngon từ " + capitalize(keyword));
            quickReplies.add("🥦 Rau củ sạch WinEco");
            quickReplies.add("🥩 Thịt tươi MeatDeli");
            quickReplies.add("🛒 Xem giỏ hàng");
        }

        // Tạo JSON response
        writeJsonResponse(response, replyText, matchedProducts, quickReplies, isAiExplained);
    }

    private List<Product> getComplementaryProducts(String keyword) {
        List<Product> list = new ArrayList<>();
        String kw = keyword.toLowerCase();
        if (kw.contains("khoai") || kw.contains("củ") || kw.contains("rau")) {
            list.addAll(productDAO.searchProducts("cà rốt"));
            list.addAll(productDAO.searchProducts("thịt heo"));
        } else if (kw.contains("thịt") || kw.contains("bò") || kw.contains("heo")) {
            list.addAll(productDAO.searchProducts("khoai tây"));
            list.addAll(productDAO.searchProducts("hạt nêm"));
        } else if (kw.contains("cá")) {
            list.addAll(productDAO.searchProducts("cà chua"));
            list.addAll(productDAO.searchProducts("nước mắm"));
        }
        return list;
    }

    private String getActiveApiKey(HttpServletRequest request, HttpSession session) {
        String keyParam = request.getParameter("apiKey");
        if (keyParam != null && !keyParam.trim().isEmpty()) {
            return keyParam.trim();
        }
        if (session != null) {
            String sessionKey = (String) session.getAttribute("gemini_api_key");
            if (sessionKey != null && !sessionKey.trim().isEmpty()) {
                return sessionKey.trim();
            }
        }
        String envKey = System.getenv("GEMINI_API_KEY");
        if (envKey != null && !envKey.trim().isEmpty()) {
            return envKey.trim();
        }
        String propKey = System.getProperty("gemini.api.key");
        if (propKey != null && !propKey.trim().isEmpty()) {
            return propKey.trim();
        }
        return null;
    }

    private String maskKey(String key) {
        if (key == null || key.length() < 8) return "********";
        return key.substring(0, 4) + "..." + key.substring(key.length() - 4);
    }

    private List<Product> getSpecificProducts(String... keywords) {
        List<Product> list = new ArrayList<>();
        for (String kw : keywords) {
            List<Product> res = productDAO.searchProducts(kw);
            if (!res.isEmpty()) {
                list.add(res.get(0));
            }
        }
        return list;
    }

    private String cleanSearchKeyword(String msg) {
        if (msg == null) return "";
        String s = msg.trim().toLowerCase();

        // 1. Bỏ từ xưng hô, chào hỏi
        s = s.replaceAll("^(xin chào|chào bot|chào siêu thị|chào winmart|bot ơi|winmart ơi|ad ơi|em ơi|chào bạn|alo)[, ]*", "");

        // 2. Bỏ các cụm từ ý định mua / tìm kiếm / giới thiệu / hỏi
        s = s.replaceAll("(?i)^(tôi muốn mua|tôi muốn tìm|tôi muốn xem|tôi muốn|mình muốn mua|mình muốn tìm|mình muốn xem|mình muốn|em muốn mua|em muốn tìm|em muốn|anh muốn mua|chị muốn mua|cho tôi mua|cho mình mua|cho em mua|tìm giúp tôi|tìm giúp mình|tìm giùm tôi|tìm giùm|tìm mua|tìm kiếm|tìm|cần mua|muốn mua|có bán|bán|ở đây có bán|ở siêu thị có|có|cho tôi xem|cho mình xem|cho xem|xem|giới thiệu cho tôi|giới thiệu|tư vấn cho tôi|tư vấn mua|tư vấn|gợi ý cho tôi|gợi ý mua|gợi ý|mua)\\s*", "");

        // 3. Bỏ các từ chỉ mục đích chế biến / ẩm thực
        s = s.replaceAll("(?i)\\s+(để nấu canh|để xào|để làm salad|để kho|để nấu|để ăn|để làm món|để hầm|về nấu canh|về nấu|về ăn|hôm nay)", "");

        // 4. Bỏ các từ ý định giải thích nếu có
        s = s.replaceAll("(?i)^(/explain|/ai|giải thích từ|giải thích cho tôi|giải thích|tìm hiểu về|tìm hiểu|cho tôi biết về|hãy nói về)\\s*", "");

        // 5. Bỏ các từ kết thúc câu hỏi / đệm cuối câu
        s = s.replaceAll("(?i)\\s+(là gì thế|là gì vậy|là gì hả|là gì|nghĩa là gì|nghĩa là|có tác dụng gì|tác dụng gì|không ạ|không vậy|không|nhé bạn|nhé bot|nhé|nha|với ạ|với|ạ|ơi|hả|nào|đi|được không|giùm mình|cho mình)$", "");

        // 5. Bỏ dấu câu
        s = s.replaceAll("[?.,!~]+", "").trim();

        return s.isEmpty() ? msg.trim() : s;
    }

    private String capitalize(String str) {
        if (str == null || str.isEmpty()) return str;
        return Character.toUpperCase(str.charAt(0)) + str.substring(1);
    }

    private String getStatusVietnamese(String st) {
        if ("pending".equalsIgnoreCase(st)) return "Chờ xử lý";
        if ("shipping".equalsIgnoreCase(st)) return "Đang giao hàng";
        if ("completed".equalsIgnoreCase(st)) return "Đã giao hàng";
        if ("cancelled".equalsIgnoreCase(st)) return "Đã hủy";
        return st;
    }

    private void writeJsonResponse(HttpServletResponse response, String replyText, List<Product> products, List<String> quickReplies, boolean isAiExplained) throws IOException {
        PrintWriter out = response.getWriter();
        StringBuilder json = new StringBuilder("{");

        // Reply text
        json.append("\"reply\":").append(escapeJson(replyText)).append(",");
        json.append("\"isAiExplained\":").append(isAiExplained).append(",");

        // Quick replies
        json.append("\"quickReplies\":[");
        for (int i = 0; i < quickReplies.size(); i++) {
            json.append(escapeJson(quickReplies.get(i)));
            if (i < quickReplies.size() - 1) json.append(",");
        }
        json.append("],");

        // Products
        json.append("\"products\":[");
        for (int i = 0; i < products.size(); i++) {
            Product p = products.get(i);
            json.append("{");
            json.append("\"id\":").append(p.getId()).append(",");
            json.append("\"name\":").append(escapeJson(p.getName())).append(",");
            json.append("\"price\":").append(p.getPrice()).append(",");
            json.append("\"formattedPrice\":").append(escapeJson(currencyFormatter.format(p.getPrice()) + " ₫")).append(",");
            json.append("\"oldPrice\":").append(p.getOldPrice()).append(",");
            json.append("\"formattedOldPrice\":").append(escapeJson(currencyFormatter.format(p.getOldPrice()) + " ₫")).append(",");
            json.append("\"discountBadge\":").append(p.getDiscountBadge()).append(",");
            json.append("\"imageUrl\":").append(escapeJson(p.getImageUrl() != null ? p.getImageUrl() : "")).append(",");
            json.append("\"categoryName\":").append(escapeJson(p.getCategoryName() != null ? p.getCategoryName() : ""));
            json.append("}");
            if (i < products.size() - 1) json.append(",");
        }
        json.append("]");

        json.append("}");
        out.print(json.toString());
        out.flush();
    }

    private String escapeJson(String s) {
        if (s == null) return "\"\"";
        StringBuilder sb = new StringBuilder("\"");
        for (char c : s.toCharArray()) {
            switch (c) {
                case '"': sb.append("\\\""); break;
                case '\\': sb.append("\\\\"); break;
                case '\b': sb.append("\\b"); break;
                case '\f': sb.append("\\f"); break;
                case '\n': sb.append("\\n"); break;
                case '\r': sb.append("\\r"); break;
                case '\t': sb.append("\\t"); break;
                default:
                    if (c < ' ') {
                        String t = "000" + Integer.toHexString(c);
                        sb.append("\\u").append(t.substring(t.length() - 4));
                    } else {
                        sb.append(c);
                    }
            }
        }
        sb.append("\"");
        return sb.toString();
    }
}
