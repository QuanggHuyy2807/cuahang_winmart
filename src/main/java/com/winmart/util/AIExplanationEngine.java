package com.winmart.util;

import com.winmart.dao.ProductDAO;
import com.winmart.model.Product;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AIExplanationEngine {

    public static class AIExplanationResult {
        public String title;
        public String explanation;
        public String keywordToSearch;

        public AIExplanationResult(String title, String explanation, String keywordToSearch) {
            this.title = title;
            this.explanation = explanation;
            this.keywordToSearch = keywordToSearch;
        }
    }

    private static final Map<String, AIExplanationResult> KNOWLEDGE_BASE = new HashMap<>();

    static {
        // 1. CÁC TIÊU CHUẨN NÔNG NGHIỆP & CHẤT LƯỢNG
        KNOWLEDGE_BASE.put("vietgap", new AIExplanationResult(
                "Tiêu chuẩn VietGAP (Vietnamese Good Agricultural Practices)",
                "🌱 **Định nghĩa**: VietGAP là quy chuẩn Thực hành sản xuất nông nghiệp tốt tại Việt Nam, bao gồm các nguyên tắc nghiêm ngặt từ khâu chọn đất, nguồn nước, hạt giống, chăm sóc đến thu hoạch.\n\n"
                + "🛡️ **4 Tiêu chí cốt lõi**:\n"
                + "• An toàn vệ sinh thực phẩm (không tồn dư thuốc BVTV, kim loại nặng).\n"
                + "• Bảo vệ sức khỏe người sản xuất và người tiêu dùng.\n"
                + "• Bảo vệ môi trường sinh thái đất và nguồn nước.\n"
                + "• Truy xuất nguồn gốc xuất xứ rõ ràng 100% bằng mã QR.\n\n"
                + "🛒 **Tại WinMart**: Toàn bộ rau củ quả mang thương hiệu **WinEco** đều được canh tác theo chuẩn VietGAP khắt khe nhất!",
                "rau"
        ));

        KNOWLEDGE_BASE.put("globalgap", new AIExplanationResult(
                "Tiêu chuẩn GlobalGAP (Global Good Agricultural Practice)",
                "🌍 **Định nghĩa**: GlobalGAP là tiêu chuẩn thực hành nông nghiệp tốt được công nhận trên toàn cầu, áp dụng cho hơn 135 quốc gia.\n\n"
                + "⭐ **Điểm vượt trội**:\n"
                + "• Giám sát quy trình từ trang trại đến bàn ăn khắt khe hơn VietGAP.\n"
                + "• Đảm bảo phúc lợi động vật và quyền lợi người lao động.\n"
                + "• Sản phẩm đạt GlobalGAP đủ tiêu chuẩn xuất khẩu sang các thị trường khó tính như Mỹ, EU, Nhật Bản.",
                "trái cây"
        ));

        KNOWLEDGE_BASE.put("organic", new AIExplanationResult(
                "Thực phẩm Hữu cơ (Organic Food)",
                "🌿 **Định nghĩa**: Thực phẩm hữu cơ là thực phẩm được nuôi trồng bằng phương pháp hoàn toàn tự nhiên, không có sự can thiệp của hóa chất độc hại.\n\n"
                + "✨ **Đặc điểm nổi bật**:\n"
                + "• Không thuốc trừ sâu hóa học, không phân bón tổng hợp.\n"
                + "• Không chất biến đổi gen (Non-GMO).\n"
                + "• Không chất kích thích sinh trưởng hoặc kháng sinh trong chăn nuôi.\n"
                + "• Hương vị đậm đà tự nhiên, hàm lượng chất chống oxy hóa cao hơn thực phẩm thông thường.",
                "rau"
        ));

        KNOWLEDGE_BASE.put("huu co", KNOWLEDGE_BASE.get("organic"));

        // 2. THƯƠNG HIỆU & CÔNG NGHỆ ĐỘC QUYỀN TẠI WINMART
        KNOWLEDGE_BASE.put("meatdeli", new AIExplanationResult(
                "Thịt mát MEATDeli - Tiêu chuẩn Châu Âu",
                "🥩 **Định nghĩa**: MEATDeli là thương hiệu thịt mát sạch tiên phong tại Việt Nam, áp dụng công nghệ bảo quản thịt mát chuẩn châu Âu hiện đại nhất hiện nay.\n\n"
                + "❄️ **Công nghệ Oxy-Fresh 9 đỉnh cao**:\n"
                + "• Sau khi pha lóc, thịt được làm lạnh sâu tức thì ở dải nhiệt độ vàng **0°C – 4°C**.\n"
                + "• Đóng gói kín với công nghệ Oxy-Fresh giúp ức chế vi khuẩn xâm nhập mà không cần đóng băng cứng ngắc.\n"
                + "• Giữ nguyên độ ẩm, mọng nước, thớ thịt mềm ngọt tự nhiên trong suốt 9 ngày.\n\n"
                + "💡 **Lợi ích**: Khi nấu, thịt không bị ra nước hôi bọt, giữ trọn 100% dinh dưỡng protein và khoáng chất!",
                "thịt"
        ));

        KNOWLEDGE_BASE.put("thit mat", KNOWLEDGE_BASE.get("meatdeli"));

        KNOWLEDGE_BASE.put("wineco", new AIExplanationResult(
                "Nông sản sạch công nghệ cao WinEco",
                "🥗 **Định nghĩa**: WinEco là thương hiệu nông sản sạch của tập đoàn Masan/WinCommerce, sở hữu 14 nông trường trải dài khắp Việt Nam.\n\n"
                + "🚜 **Công nghệ vượt bậc**:\n"
                + "• Áp dụng công nghệ nhà kính tự động hóa kiểm soát vi khí hậu từ Nhật Bản và Israel.\n"
                + "• Hệ thống tưới nhỏ giọt dẫn dinh dưỡng tự động tới từng gốc cây.\n"
                + "• Quy trình kiểm soát 3 tầng kiểm dịch, đạt chuẩn VietGAP & GlobalGAP.\n"
                + "• Thu hoạch và vận chuyển bằng xe lạnh đến WinMart chỉ trong vài giờ để giữ trọn độ tươi giòn!",
                "rau"
        ));

        KNOWLEDGE_BASE.put("st25", new AIExplanationResult(
                "Gạo ST25 - Gạo Ngon Nhất Thế Giới",
                "🌾 **Nguồn gốc & Ý nghĩa**: Gạo ST25 (Sóc Trăng 25) được lai tạo bởi nhóm nghiên cứu đứng đầu là Kỹ sư Hồ Quang Cua. ST25 đã xuất sắc đạt danh hiệu **\"Gạo ngon nhất thế giới\"** (World's Best Rice) tại Philippines năm 2019.\n\n"
                + "🍚 **Đặc tính thượng hạng**:\n"
                + "• Hạt gạo thon dài, màu trắng trong, không bạc bụng.\n"
                + "• Khi chín, cơm mềm dẻo, thơm ngào ngạt mùi lá dứa và cốm non tự nhiên.\n"
                + "• Cơm để nguội qua đêm vẫn giữ nguyên độ dẻo mềm, không hề bị khô cứng.\n"
                + "• Chỉ số đường huyết (GI) thấp hơn gạo thường, giàu vitamin nhóm B và chất xơ, an toàn cho người cần kiểm soát đường huyết.",
                "gạo"
        ));

        KNOWLEDGE_BASE.put("gao st25", KNOWLEDGE_BASE.get("st25"));

        KNOWLEDGE_BASE.put("uht", new AIExplanationResult(
                "Công nghệ Tiệt trùng UHT (Ultra High Temperature)",
                "🥛 **Định nghĩa**: UHT là viết tắt của Ultra High Temperature — công nghệ tiệt trùng ở nhiệt độ cực cao (từ 135°C đến 140°C) trong thời gian cực ngắn (chỉ 2 - 5 giây), sau đó làm nguội đột ngột.\n\n"
                + "✨ **Ưu điểm vượt trội**:\n"
                + "• Tiêu diệt toàn bộ vi khuẩn và bào tử gây hại mà không làm mất đi các vi chất dinh dưỡng thiết yếu (Canxi, Vitamin D).\n"
                + "• Đóng gói trong bao bì tiệt trùng 6 lớp chuyên dụng.\n"
                + "• Giúp sữa bảo quản được từ 6 tháng đến 1 năm ở nhiệt độ phòng mà **hoàn toàn không cần dùng chất bảo quản**!\n\n"
                + "🛒 **Sản phẩm tại WinMart**: Sữa tươi tiệt trùng Vinamilk, sữa hạt TH True Milk...",
                "sữa"
        ));

        KNOWLEDGE_BASE.put("tiet trung", KNOWLEDGE_BASE.get("uht"));

        KNOWLEDGE_BASE.put("thanh trung", new AIExplanationResult(
                "Sữa Thanh trùng (Pasteurization)",
                "🍶 **Định nghĩa**: Sữa thanh trùng được làm từ 100% sữa bò tươi nguyên chất, xử lý nhiệt ở mức 72°C - 90°C trong 15 - 30 giây rồi làm lạnh đột ngột xuống 4°C.\n\n"
                + "🥛 **So sánh với Tiệt trùng UHT**:\n"
                + "• Giữ được hương vị thơm béo nguyên bản nhất và men vi sinh tự nhiên.\n"
                + "• Thời hạn sử dụng ngắn (khoảng 7 - 10 ngày) và **bắt buộc phải bảo quản lạnh liên tục** ở 2°C - 6°C.",
                "sữa"
        ));

        // 3. DINH DƯỠNG & SỨC KHỎE
        KNOWLEDGE_BASE.put("lycopene", new AIExplanationResult(
                "Hợp chất Lycopene trong Cà chua & Rau củ đỏ",
                "🍅 **Định nghĩa**: Lycopene là sắc tố tự nhiên thuộc nhóm Carotenoid, tạo nên màu đỏ rực rỡ đặc trưng cho cà chua, dưa hấu, ổi hồng và bưởi đỏ.\n\n"
                + "💖 **Công dụng vàng cho sức khỏe**:\n"
                + "• **Chống oxy hóa cực mạnh**: Gấp 100 lần Vitamin E trong việc trung hòa gốc tự do.\n"
                + "• **Bảo vệ tim mạch**: Giúp giảm cholesterol xấu (LDL), ngăn ngừa xơ vữa động mạch.\n"
                + "• **Bảo vệ làn da**: Chống lại tác hại của tia cực tím (UV), làm chậm quá trình lão hóa da.\n"
                + "• **Ngừa ung thư**: Giúp giảm thiểu đáng kể nguy cơ ung thư tuyến tiền liệt và dạ dày.\n\n"
                + "💡 **Mẹo ẩm thực**: Lycopene hấp thụ tốt nhất khi nấu chín cà chua cùng một chút dầu ăn (chất béo hòa tan)!",
                "cà chua"
        ));

        KNOWLEDGE_BASE.put("omega 3", new AIExplanationResult(
                "Axit béo Omega-3 (DHA & EPA)",
                "🐟 **Định nghĩa**: Omega-3 là nhóm axit béo không bão hòa đa thiết yếu mà cơ thể người không thể tự tổng hợp được, phải bổ sung từ thực phẩm hằng ngày.\n\n"
                + "🧠 **Lợi ích tuyệt vời**:\n"
                + "• **Phát triển trí não & thị lực**: DHA là thành phần cấu tạo chính của màng tế bào não và võng mạc mắt.\n"
                + "• **Bảo vệ hệ tim mạch**: Giảm nồng độ triglyceride trong máu, ổn định huyết áp.\n"
                + "• **Kháng viêm**: Giảm đau nhức xương khớp và tăng cường hệ miễn dịch.\n\n"
                + "🛒 **Nguồn thực phẩm dồi dào tại WinMart**: Cá hồi Na Uy fillet, cá thu, dầu hạt cải, trứng gà ta giàu Omega-3.",
                "cá hồi"
        ));

        KNOWLEDGE_BASE.put("omega-3", KNOWLEDGE_BASE.get("omega 3"));

        KNOWLEDGE_BASE.put("protein", new AIExplanationResult(
                "Chất đạm (Protein) - Nền tảng xây dựng cơ thể",
                "💪 **Định nghĩa**: Protein là đại phân tử sinh học cấu tạo từ các axit amin, là khối xây dựng cơ bản của cơ bắp, da, tóc, móng và các enzym chuyển hóa.\n\n"
                + "🍖 **Vai trò**:\n"
                + "• Phục hồi và phát triển mô cơ, giúp vóc dáng săn chắc.\n"
                + "• Tạo kháng thể giúp hệ miễn dịch chống lại bệnh tật.\n"
                + "• Tạo cảm giác no lâu, hỗ trợ duy trì cân nặng lý tưởng.\n\n"
                + "🛒 **Thực phẩm giàu Protein tại WinMart**: Thịt heo MeatDeli, trứng gà ta, ức gà, cá hồi, sữa tươi, phô mai.",
                "thịt"
        ));

        KNOWLEDGE_BASE.put("dam", KNOWLEDGE_BASE.get("protein"));

        KNOWLEDGE_BASE.put("canxi", new AIExplanationResult(
                "Khoáng chất Canxi (Calcium)",
                "🦴 **Định nghĩa**: Canxi là khoáng chất chiếm tỷ trọng lớn nhất trong cơ thể, với 99% nằm ở xương và răng.\n\n"
                + "🥛 **Tác dụng**:\n"
                + "• Giúp xương khớp chắc khỏe, chống còi xương ở trẻ em và loãng xương ở người lớn tuổi.\n"
                + "• Tham gia điều hòa co bóp cơ tim và dẫn truyền xung thần kinh.\n\n"
                + "🛒 **Nguồn bổ sung tốt nhất**: Sữa tươi Vinamilk, sữa chua, phô mai Belcube, tôm sú nguyên vỏ...",
                "sữa"
        ));

        KNOWLEDGE_BASE.put("calo", new AIExplanationResult(
                "Calo (Calorie) - Năng lượng cho sự sống",
                "🔥 **Định nghĩa**: Calo (viết tắt là kcal) là đơn vị đo năng lượng mà cơ thể hấp thu từ thức ăn và tiêu hao qua các hoạt động sống.\n\n"
                + "⚖️ **Nguyên tắc quản lý Calo**:\n"
                + "• **Tăng cân**: Calo nạp vào > Calo tiêu hao.\n"
                + "• **Giảm cân**: Calo nạp vào < Calo tiêu hao (thâm hụt calo).\n"
                + "• Nhu cầu trung bình người trưởng thành: 1.800 – 2.200 kcal/ngày.\n"
                + "• Các loại rau củ WinEco và trái cây tươi là thực phẩm 'ít calo, giàu dinh dưỡng' lý tưởng cho sức khỏe!",
                "rau"
        ));

        KNOWLEDGE_BASE.put("calorie", KNOWLEDGE_BASE.get("calo"));

        KNOWLEDGE_BASE.put("chat xo", new AIExplanationResult(
                "Chất xơ (Dietary Fiber)",
                "🥗 **Định nghĩa**: Chất xơ là phần carbohydrate có trong thực vật mà enzym tiêu hóa của người không thể phân hủy hoàn toàn.\n\n"
                + "🌿 **Lợi ích sức khỏe**:\n"
                + "• Nuôi dưỡng lợi khuẩn đường ruột, chống táo bón hiệu quả.\n"
                + "• Làm chậm hấp thu đường, ổn định đường huyết sau bữa ăn.\n"
                + "• Giúp đào thải cholesterol dư thừa ra khỏi cơ thể.",
                "rau"
        ));

        KNOWLEDGE_BASE.put("collagen", new AIExplanationResult(
                "Collagen - Bí quyết tươi trẻ cho làn da",
                "✨ **Định nghĩa**: Collagen là loại protein chiếm khoảng 70% cấu trúc của lớp hạ bì da và 30% tổng lượng protein của cơ thể.\n\n"
                + "🌸 **Công dụng**:\n"
                + "• Duy trì độ đàn hồi, căng mịn cho da, ngăn ngừa nếp nhăn và chảy xệ.\n"
                + "• Tăng cường dịch bôi trơn ổ khớp, giúp xương khớp vận động trơn tru.",
                "thịt"
        ));

        // 4. MỘT SỐ NGUYÊN LIỆU & SẢN PHẨM PHỔ BIẾN
        KNOWLEDGE_BASE.put("ca chua beef", new AIExplanationResult(
                "Cà chua Beef WinEco - Giống cà chua cao cấp",
                "🍅 **Đặc điểm**: Cà chua Beef (cà chua thịt) là giống cà chua có nguồn gốc từ Hà Lan, được gieo trồng trong nhà màng công nghệ cao WinEco.\n\n"
                + "⭐ **Điểm khác biệt so với cà chua thường**:\n"
                + "• Quả to gấp 2 - 3 lần (250g - 400g/quả), hình dáng múi tròn đều đẹp mắt.\n"
                + "• Thịt quả rất dày, đặc ruột, rất ít hạt và không bị chảy nước khi cắt lát.\n"
                + "• Vị ngọt thanh dịu, thơm mát, giàu vitamin C và Lycopene tự nhiên.\n"
                + "• Cực kỳ thích hợp làm salad, sandwich, burger hoặc sốt mì Ý!",
                "cà chua"
        ));

        KNOWLEDGE_BASE.put("ca hoi", new AIExplanationResult(
                "Cá hồi Na Uy (Norwegian Salmon)",
                "🐟 **Nguồn gốc & Chất lượng**: Cá hồi Na Uy được nuôi trong vùng biển Bắc Băng Dương lạnh giá, nước biển sạch tinh khiết.\n\n"
                + "✨ **Giá trị dinh dưỡng**:\n"
                + "• Thịt cá có màu cam đỏ tự nhiên, xen kẽ các vân mỡ trắng mảnh mai thơm ngậy.\n"
                + "• Giàu Omega-3, Astaxanthin, Vitamin D và Protein dễ tiêu hóa.\n"
                + "• Thích hợp chế biến: Sashimi, áp chảo sốt bơ chanh, nấu canh chua, nướng giấy bạc...",
                "cá hồi"
        ));

        KNOWLEDGE_BASE.put("nuoc mam", new AIExplanationResult(
                "Nước mắm truyền thống & Nước mắm Nam Ngư",
                "🐟 **Định nghĩa**: Nước mắm là gia vị quốc hồn quốc túy của ẩm thực Việt, hình thành từ quá trình lên men tự nhiên giữa cá cơm tươi và muối hạt tinh khiết.\n\n"
                + "🍲 **Công dụng**:\n"
                + "• Cung cấp hơn 17 loại axit amin thiết yếu cho cơ thể.\n"
                + "• Tạo nên vị Umami (vị ngọt thịt tự nhiên) và hương thơm đặc trưng cho các món kho, canh, xào và nước chấm.",
                "nước mắm"
        ));

        KNOWLEDGE_BASE.put("date", new AIExplanationResult(
                "Hạn sử dụng (Expiry Date) của thực phẩm",
                "📅 **Định nghĩa**: Hạn sử dụng là khoảng thời gian nhà sản xuất cam kết sản phẩm giữ trọn vẹn chất lượng dinh dưỡng và an toàn vệ sinh thực phẩm khi được bảo quản đúng cách.\n\n"
                + "🛡️ **Cam kết WinMart**:\n"
                + "• Hệ thống kiểm soát Date thông minh hàng ngày, tuyệt đối không bán hàng cận date hoặc quá hạn.\n"
                + "• Rau củ WinEco và thịt tươi MeatDeli được nhập mới mỗi sáng sớm!",
                "sản phẩm"
        ));

        KNOWLEDGE_BASE.put("han su dung", KNOWLEDGE_BASE.get("date"));
        KNOWLEDGE_BASE.put("hsd", KNOWLEDGE_BASE.get("date"));

        // 5. MỞ RỘNG: SỨC KHỎE & THỰC PHẨM ĐỜI SỐNG
        KNOWLEDGE_BASE.put("non gmo", new AIExplanationResult(
                "Nông sản Non-GMO (Không biến đổi gen)",
                "🌱 **Định nghĩa**: Non-GMO là sản phẩm từ giống cây trồng hoặc vật nuôi thuần tự nhiên, không qua công nghệ chỉnh sửa hay cấy ghép gen nhân tạo.\n\n"
                + "✨ **Ưu điểm**:\n"
                + "• An toàn cho sức khỏe lâu dài, bảo tồn đa dạng sinh học tự nhiên.\n"
                + "• Giữ nguyên hương vị truyền thống và độ lành tính cao nhất.",
                "đậu nành"
        ));
        KNOWLEDGE_BASE.put("gmo", KNOWLEDGE_BASE.get("non gmo"));

        KNOWLEDGE_BASE.put("keto", new AIExplanationResult(
                "Chế độ ăn Ketogenic (Keto Diet)",
                "🥑 **Định nghĩa**: Keto là chế độ ăn giảm tối đa carbohydrate (tinh bột, đường) và tăng lượng chất béo tốt (healthy fats) cùng lượng protein vừa phải.\n\n"
                + "🔥 **Cơ chế**:\n"
                + "• Khi thiếu carb, cơ thể chuyển sang trạng thái Ketosis — đốt cháy mỡ thừa tự thân để tạo năng lượng.\n"
                + "• Giúp giảm cân nhanh và kiểm soát mức insulin ổn định.\n\n"
                + "🛒 **Thực phẩm Keto tại WinMart**: Ức gà, thịt heo MeatDeli, cá hồi Nauy, bơ tươi, trứng gà ta, dầu ô liu.",
                "thịt"
        ));

        KNOWLEDGE_BASE.put("eat clean", new AIExplanationResult(
                "Chế độ Ăn sạch Eat Clean",
                "🥗 **Định nghĩa**: Eat Clean là phong cách ăn uống ưu tiên thực phẩm nguyên bản, tươi sống, hạn chế tối đa thực phẩm chế biến sẵn, dầu mỡ và chất bảo quản.\n\n"
                + "✨ **Nguyên tắc vàng**:\n"
                + "• Ăn nhiều rau xanh WinEco, ngũ cốc nguyên hạt (gạo lứt, yến mạch).\n"
                + "• Bổ sung đạm nạc từ ức gà, cá hồi, trứng gà.\n"
                + "• Uống đủ nước, nấu thanh đạm giữ trọn hương vị tự nhiên.",
                "rau"
        ));

        KNOWLEDGE_BASE.put("yen mach", new AIExplanationResult(
                "Yến mạch nguyên cám (Oats)",
                "🌾 **Đặc tính**: Yến mạch là 'nữ hoàng ngũ cốc' dồi dào chất xơ hòa tan Beta-Glucan, protein thực vật và vitamin nhóm B.\n\n"
                + "💖 **Lợi ích**:\n"
                + "• Giúp giảm cholesterol xấu trong máu và ổn định đường huyết.\n"
                + "• No lâu, hỗ trợ ăn kiêng giảm cân cực kỳ hiệu quả.\n"
                + "• Thích hợp làm cháo yến mạch, yến mạch ngâm qua đêm (Overnight oats) cùng sữa chua WinMart.",
                "sữa"
        ));

        KNOWLEDGE_BASE.put("probiotic", new AIExplanationResult(
                "Lợi khuẩn Probiotics & Sữa chua men sống",
                "🥛 **Định nghĩa**: Probiotics là những vi khuẩn có lợi cho hệ tiêu hóa, giúp cân bằng hệ vi sinh đường ruột và tăng cường hệ miễn dịch.\n\n"
                + "✨ **Tác dụng vượt trội**:\n"
                + "• Cải thiện tình trạng khó tiêu, đầy hơi và tăng khả năng hấp thu dinh dưỡng.\n"
                + "• Hơn 70% tế bào miễn dịch nằm ở đường ruột, bổ sung Probiotics mỗi ngày giúp cơ thể khỏe mạnh từ bên trong.\n\n"
                + "🛒 **Sản phẩm tại WinMart**: Sữa chua ăn Vinamilk, sữa chua uống men sống Probi, Yakult.",
                "sữa chua"
        ));

        KNOWLEDGE_BASE.put("sua chua", KNOWLEDGE_BASE.get("probiotic"));

        // 6. THỰC PHẨM & NGUYÊN LIỆU MUA SẮM PHỔ BIẾN TẠI WINMART
        KNOWLEDGE_BASE.put("khoai tay", new AIExplanationResult(
                "Khoai tây Đà Lạt tươi sạch & Giá trị dinh dưỡng",
                "🥔 **Giới thiệu & Nguồn gốc**: Khoai tây Đà Lạt tại WinMart được thu hoạch từ vùng đất cao nguyên trù phú, củ vỏ vàng nhạt mỏng, ruột dẻo bở, vị ngọt bùi tự nhiên không chát.\n\n"
                + "💖 **Lợi ích sức khỏe**:\n"
                + "• Giàu tinh bột kháng (Resistant starch) và chất xơ, hỗ trợ hệ tiêu hóa khỏe mạnh.\n"
                + "• Hàm lượng Kali và Vitamin C dồi dào, giúp ổn định huyết áp và tăng cường sức đề kháng.\n\n"
                + "🍲 **Gợi ý món ngon chế biến**:\n"
                + "• **Canh sườn khoai tây cà rốt**: Nước canh thanh ngọt tự nhiên, khoai bở mềm tan.\n"
                + "• **Khoai tây xào thịt bò MeatDeli**: Thơm ngậy, đậm đà bữa cơm gia đình.\n"
                + "• **Khoai tây nghiền bơ sữa / đút lò phô mai**: Món ăn khoái khẩu đầy đủ năng lượng cho các bé.\n\n"
                + "🛒 **WinMart gợi ý mua hàng**: Siêu thị có sẵn **Khoai tây Đà Lạt tươi 1kg**, rau củ hầm canh và sườn heo MeatDeli tươi ngon để bạn đặt mua ngay hôm nay!",
                "khoai tây"
        ));
        KNOWLEDGE_BASE.put("khoai tây", KNOWLEDGE_BASE.get("khoai tay"));

        KNOWLEDGE_BASE.put("ca rot", new AIExplanationResult(
                "Cà rốt tươi sạch WinEco chuẩn VietGAP",
                "🥕 **Giới thiệu & Lợi ích**: Cà rốt WinEco củ thon đều, vỏ cam bóng bẩy, vị ngọt giòn thanh mát. Cực kỳ dồi dào Beta-Caroten (tiền chất Vitamin A) giúp sáng mắt, chống oxy hóa và làm đẹp da.\n\n"
                + "🍲 **Món ngon gợi ý**: Nấu canh sườn khoai tây cà rốt, xào thịt bò, làm salad hoặc nước ép bổ dưỡng.\n\n"
                + "🛒 **Gợi ý mua hàng**: Cà rốt tươi sạch đạt chuẩn VietGAP hiện có sẵn trên quầy kệ siêu thị WinMart!",
                "cà rốt"
        ));
        KNOWLEDGE_BASE.put("cà rốt", KNOWLEDGE_BASE.get("ca rot"));

        KNOWLEDGE_BASE.put("thit bo", new AIExplanationResult(
                "Thịt bò tươi ngon giàu Protein & Sắt",
                "🥩 **Giới thiệu & Dinh dưỡng**: Thịt bò là nguồn cung cấp đạm (Protein) sinh học thượng hạng, sắt Hemoglobin ngừa thiếu máu và khoáng chất kẽm tăng sức đề kháng.\n\n"
                + "🍲 **Gợi ý món ngon**: Bò xào khoai tây cần tỏi, bò sốt vang hầm khoai tây cà rốt, bít tết bơ tỏi.\n\n"
                + "🛒 **Gợi ý mua hàng**: Thịt bò tươi sạch tại WinMart được pha lóc đạt chuẩn an toàn vệ sinh thực phẩm!",
                "thịt bò"
        ));
        KNOWLEDGE_BASE.put("thịt bò", KNOWLEDGE_BASE.get("thit bo"));
        KNOWLEDGE_BASE.put("bò", KNOWLEDGE_BASE.get("thit bo"));

        KNOWLEDGE_BASE.put("thit heo", KNOWLEDGE_BASE.get("meatdeli"));
        KNOWLEDGE_BASE.put("thịt heo", KNOWLEDGE_BASE.get("meatdeli"));
        KNOWLEDGE_BASE.put("thịt lợn", KNOWLEDGE_BASE.get("meatdeli"));
        KNOWLEDGE_BASE.put("ba chỉ", KNOWLEDGE_BASE.get("meatdeli"));

        KNOWLEDGE_BASE.put("trung ga", new AIExplanationResult(
                "Trứng gà tươi sạch giàu Choline & Protein",
                "🥚 **Giới thiệu & Lợi ích**: Trứng gà là 'siêu thực phẩm' chứa protein hoàn chỉnh, Choline nuôi dưỡng tế bào não và Lutein bảo vệ thị lực.\n\n"
                + "🍲 **Món ngon gợi ý**: Trứng chiên hành, trứng kho thịt, trứng luộc dầm nước mắm ăn kèm cơm nóng.\n\n"
                + "🛒 **Gợi ý mua hàng**: Trứng gà ta tươi sạch tại WinMart được kiểm dịch nghiêm ngặt mỗi ngày!",
                "trứng gà"
        ));
        KNOWLEDGE_BASE.put("trứng gà", KNOWLEDGE_BASE.get("trung ga"));
        KNOWLEDGE_BASE.put("trứng", KNOWLEDGE_BASE.get("trung ga"));
    }

    /**
     * Nhận diện xem tin nhắn của người dùng có phải là ý định hỏi giải thích từ khóa hay không
     */
    public static boolean isExplanationIntent(String msg) {
        if (msg == null) return false;
        String m = msg.toLowerCase().trim();
        if (m.startsWith("/explain") || m.startsWith("/ai") || m.startsWith("giải thích")
                || m.contains("là gì") || m.contains("nghĩa là") || m.contains("tác dụng")
                || m.contains("công dụng") || m.contains("tìm hiểu") || m.contains("khái niệm")
                || m.contains("định nghĩa") || m.contains("thế nào là") || m.contains("tại sao")) {
            return true;
        }

        String cleaned = cleanQuery(m);
        for (String k : KNOWLEDGE_BASE.keySet()) {
            if (cleaned.equals(k) || cleaned.contains(k) || k.contains(cleaned)) {
                return true;
            }
        }
        return false;
    }

    /**
     * Tìm kiếm và giải thích từ khóa từ Knowledge Base hoặc sinh giải thích thông minh từ cơ sở dữ liệu
     */
    public static AIExplanationResult explainKeyword(String query, ProductDAO productDAO) {
        if (query == null || query.trim().isEmpty()) {
            return null;
        }

        String cleaned = cleanQuery(query);

        // 1. Tìm chính xác hoặc chứa trong Knowledge Base
        for (Map.Entry<String, AIExplanationResult> entry : KNOWLEDGE_BASE.entrySet()) {
            if (cleaned.equals(entry.getKey()) || cleaned.contains(entry.getKey()) || entry.getKey().contains(cleaned)) {
                return entry.getValue();
            }
        }

        // 2. Nếu không khớp từ điển tĩnh, tìm kiếm trong kho sản phẩm WinMart để sinh giải thích thông minh
        if (productDAO != null && !cleaned.isEmpty()) {
            List<Product> matched = productDAO.searchProducts(cleaned);
            if (!matched.isEmpty()) {
                Product p = matched.get(0);
                String desc = (p.getDescription() != null && !p.getDescription().isEmpty())
                        ? p.getDescription()
                        : "Sản phẩm chính hãng chất lượng cao được tuyển chọn nghiêm ngặt tại WinMart, đảm bảo an toàn vệ sinh thực phẩm.";

                String dynamicText = "✨ **WinMart AI giới thiệu & tư vấn '" + capitalize(cleaned) + "'**:\n\n"
                        + "📦 **Thông tin & Nguồn gốc**: **" + p.getName() + "** thuộc nhóm hàng **" + (p.getCategoryName() != null ? p.getCategoryName() : "tiêu dùng thiết yếu") + "** tại WinMart.\n\n"
                        + "💡 **Đặc điểm & Lợi ích**: " + desc + "\n\n"
                        + "🍲 **Gợi ý sử dụng**: Món ăn rất thích hợp cho bữa cơm gia đình hằng ngày, giàu dinh dưỡng và chế biến nhanh gọn.\n\n"
                        + "🛒 **Gợi ý mua hàng**: Sản phẩm hiện đang có sẵn trên quầy kệ với giá ưu đãi và tích điểm hội viên WIN hấp dẫn!";

                return new AIExplanationResult("Tìm hiểu & Mua sắm: " + p.getName(), dynamicText, cleaned);
            }
        }

        return null;
    }

    /**
     * Tạo bài giới thiệu & giải thích mua hàng chuyên sâu cho từ khóa bất kỳ
     */
    public static String generateShoppingIntro(String keyword, List<Product> matchedProducts) {
        String capitalized = capitalize(keyword);
        if (matchedProducts != null && !matchedProducts.isEmpty()) {
            Product p = matchedProducts.get(0);
            String cat = p.getCategoryName() != null ? p.getCategoryName() : "thực phẩm tươi sống";
            String desc = (p.getDescription() != null && !p.getDescription().isEmpty())
                    ? p.getDescription()
                    : "Sản phẩm tuyển chọn chất lượng cao, tươi ngon chuẩn an toàn vệ sinh thực phẩm tại WinMart.";

            return "✨ **GIỚI THIỆU & TƯ VẤN MUA HÀNG BỞI WINMART AI** ✨\n\n"
                    + "### Giới thiệu về " + capitalized + " tươi sạch tại WinMart\n\n"
                    + "📦 **Đặc tính sản phẩm**: **" + p.getName() + "** thuộc nhóm **" + cat + "**, luôn được nhập mới và bảo quản theo tiêu chuẩn nghiêm ngặt.\n\n"
                    + "💖 **Lợi ích dinh dưỡng**: " + desc + " Cung cấp nguồn năng lượng lành mạnh và vi chất thiết yếu cho cả gia đình.\n\n"
                    + "🍲 **Gợi ý món ngon**: Bạn có thể chế biến các món xào, canh thanh mát, hầm dinh dưỡng hoặc kết hợp cùng các loại thịt tươi, rau củ sạch WinEco.\n\n"
                    + "🛒 **WinMart xin gợi ý các sản phẩm phù hợp bên dưới để bạn chọn mua ngay:**";
        } else {
            return "✨ **GIỚI THIỆU & TƯ VẤN MUA HÀNG BỞI WINMART AI** ✨\n\n"
                    + "### Tư vấn mua sắm: " + capitalized + "\n\n"
                    + "💡 **Về " + capitalized + "**: Đây là nguyên liệu dinh dưỡng rất được ưa chuộng trong bữa cơm gia đình. Khi chọn mua, bạn nên ưu tiên thực phẩm có nguồn gốc xuất xứ rõ ràng, bao bì bảo quản đạt chuẩn.\n\n"
                    + "🛒 **Gợi ý mua sắm**: Dưới đây là các sản phẩm tương tự và thực phẩm tươi sạch gợi ý tại WinMart để bạn tham khảo mua sắm ngay:";
        }
    }

    public static String cleanQuery(String query) {
        if (query == null) return "";
        return query.toLowerCase()
                .replaceAll("(?i)^(tôi muốn mua|tôi muốn tìm|tôi muốn|mình muốn mua|mình muốn|em muốn mua|em muốn|cho tôi mua|cho mình mua|tìm giúp tôi|tìm giúp mình|tìm mua|tìm kiếm|tìm|cần mua|muốn mua|có bán|bán|cho tôi xem|cho mình xem|cho xem|xem|giới thiệu cho tôi|giới thiệu|tư vấn cho tôi|tư vấn|gợi ý cho tôi|gợi ý|mua)\\s*", "")
                .replaceAll("(?i)(/explain|/ai|giải thích từ|giải thích cho tôi|giải thích|là gì thế|là gì vậy|là gì hả|là gì|nghĩa là gì|nghĩa là|có tác dụng gì|tác dụng của|tác dụng|công dụng của|công dụng|tìm hiểu về|tìm hiểu|thế nào là|khái niệm về|khái niệm|định nghĩa về|định nghĩa|cho tôi biết về|hãy nói về)\\s*", "")
                .replaceAll("(?i)\\s+(không ạ|không vậy|không|nhé bạn|nhé|nha|với ạ|với|ạ|ơi|hả|nào|đi|được không)$", "")
                .replaceAll("[?.,!~]", "")
                .trim();
    }

    private static String capitalize(String str) {
        if (str == null || str.isEmpty()) return str;
        return Character.toUpperCase(str.charAt(0)) + str.substring(1);
    }
}
