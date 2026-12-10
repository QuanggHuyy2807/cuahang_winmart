package com.winmart.util;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;

public class GeminiAIService {

    private static final HttpClient client = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(10))
            .build();

    /**
     * Gọi Google Gemini AI API để giải thích từ khóa hoặc trả lời câu hỏi của khách hàng
     */
    public static String askGemini(String userQuery, String apiKey) {
        if (apiKey == null || apiKey.trim().isEmpty()) {
            return null;
        }

        try {
            String systemInstruction = "Bạn là WinMart AI Shopping & Culinary Assistant - Trợ lý siêu thị và chuyên gia ẩm thực, dinh dưỡng của WinMart Việt Nam. "
                    + "Khi người dùng hỏi giải thích về một từ khóa, thuật ngữ hoặc món ăn: "
                    + "1. Giải thích cặn kẽ, chính xác và khoa học (định nghĩa, nguồn gốc, công dụng/ý nghĩa). "
                    + "2. Phân tích lợi ích cho sức khỏe hoặc đời sống gia đình. "
                    + "3. Hướng dẫn cách chọn mua, bảo quản hoặc sử dụng trong nấu ăn hằng ngày. "
                    + "Định dạng câu trả lời bằng Markdown đẹp mắt với các gạch đầu dòng và emoji sinh động, độ dài vừa phải (khoảng 150-250 từ).";

            String combinedPrompt = systemInstruction + "\n\nTừ khóa / Câu hỏi của người dùng: " + userQuery;
            String escapedPrompt = escapeJson(combinedPrompt);
            String jsonPayload = "{\"contents\":[{\"parts\":[{\"text\":\"" + escapedPrompt + "\"}]}]}";

            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=" + apiKey.trim()))
                    .header("Content-Type", "application/json")
                    .timeout(Duration.ofSeconds(15))
                    .POST(HttpRequest.BodyPublishers.ofString(jsonPayload))
                    .build();

            HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());

            if (response.statusCode() == 200) {
                String aiText = extractTextFromGeminiResponse(response.body());
                if (aiText != null && !aiText.trim().isEmpty()) {
                    return aiText.trim();
                }
            } else {
                System.err.println("Gemini API returned status: " + response.statusCode() + " body: " + response.body());
            }
        } catch (Exception e) {
            System.err.println("Lỗi khi kết nối tới Gemini AI API: " + e.getMessage());
        }

        return null;
    }

    private static String extractTextFromGeminiResponse(String body) {
        int textIdx = body.indexOf("\"text\": \"");
        if (textIdx == -1) {
            textIdx = body.indexOf("\"text\":\"");
            if (textIdx != -1) textIdx += 8;
        } else {
            textIdx += 9;
        }

        if (textIdx != -1 && textIdx < body.length()) {
            StringBuilder sb = new StringBuilder();
            boolean escaped = false;
            for (int i = textIdx; i < body.length(); i++) {
                char c = body.charAt(i);
                if (escaped) {
                    if (c == 'n') sb.append('\n');
                    else if (c == 'r') sb.append('\r');
                    else if (c == 't') sb.append('\t');
                    else if (c == '"') sb.append('"');
                    else if (c == '\\') sb.append('\\');
                    else if (c == 'u' && i + 4 < body.length()) {
                        String hex = body.substring(i + 1, i + 5);
                        try {
                            int codePoint = Integer.parseInt(hex, 16);
                            sb.append((char) codePoint);
                            i += 4;
                        } catch (NumberFormatException e) {
                            sb.append("\\u");
                        }
                    } else {
                        sb.append(c);
                    }
                    escaped = false;
                } else if (c == '\\') {
                    escaped = true;
                } else if (c == '"') {
                    break;
                } else {
                    sb.append(c);
                }
            }
            return sb.toString();
        }
        return null;
    }

    private static String escapeJson(String str) {
        if (str == null) return "";
        return str.replace("\\", "\\\\")
                  .replace("\"", "\\\"")
                  .replace("\b", "\\b")
                  .replace("\f", "\\f")
                  .replace("\n", "\\n")
                  .replace("\r", "\\r")
                  .replace("\t", "\\t");
    }
}
