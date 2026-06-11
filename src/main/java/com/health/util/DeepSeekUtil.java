package com.health.util;

import com.alibaba.fastjson2.JSONObject;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.logging.Logger;
import java.util.logging.Level;

public class DeepSeekUtil {
    private static final Logger LOGGER = Logger.getLogger(DeepSeekUtil.class.getName());
    private static final String API_KEY = "sk-452c758b3d0d4bb580e4018111379806";
    private static final String API_URL = "https://api.deepseek.com/v1/chat/completions";
    private static final int TIMEOUT_SECONDS = 120;

    public static JSONObject generatePlan(String userInfo, String weightTrend) {
        return generatePlan(userInfo, weightTrend, 0.0, "");
    }

    public static JSONObject generatePlan(String userInfo, String weightTrend, double bmi, String healthRisk) {
        HttpClient client = HttpClient.newHttpClient();

        String prompt = String.format(
            "\u4f5c\u4e3a\u4e13\u4e1a\u7684\u5065\u5eb7\u7ba1\u7406\u5e08\uff0c\u8bf7\u6839\u636e\u4ee5\u4e0b\u7528\u6237\u4fe1\u606f\u751f\u6210\u4e2a\u6027\u5316\u7684\u4e00\u5468\u996e\u98df\u548c\u8fd0\u52a8\u8ba1\u5212\u3002\n" +
            "\u8bf7\u4e25\u683c\u6309\u7167JSON\u683c\u5f0f\u8f93\u51fa\uff0c\u4e0d\u8981\u5305\u542b\u4ee3\u7801\u5757\u6807\u8bb0\uff0c\u76f4\u63a5\u8fd4\u56de\u7eafJSON\u5b57\u7b26\u4e32\u3002\n" +
            "\u7528\u6237\u4fe1\u606f\uff1a%s\n" +
            "\u4f53\u91cd\u8d8b\u52bf\uff1a%s\n" +
            "BMI\u6307\u6570\uff1a%.1f\n" +
            "\u5065\u5eb7\u98ce\u9669\uff1a%s\n" +
            "\u8981\u6c42\uff1a\n" +
            "1. \u8f93\u51fa\u683c\u5f0f\u5fc5\u987b\u662fJSON\uff0c\u5305\u542bdietPlan\u548cexercisePlan\u4e24\u4e2a\u5bf9\u8c61\n" +
            "2. dietPlan\u5305\u542b\u5468\u4e00\u5230\u5468\u65e5\uff0c\u6bcf\u5929\u5305\u542bbreakfast\u3001lunch\u3001dinner\u3001snack\n" +
            "3. exercisePlan\u5305\u542b\u5468\u4e00\u5230\u5468\u65e5\uff0c\u6bcf\u5929\u5305\u542bitems\u3001duration\u3001intensity\n" +
            "4. tips\u6570\u7ec4\uff0c\u5305\u542b3-5\u6761\u5065\u5eb7\u5c0f\u8d34\u58eb\n" +
            "5. \u8bed\u8a00\u5fc5\u987b\u662f\u4e2d\u6587\uff0c\u5185\u5bb9\u4e13\u4e1a\u4e14\u5b9e\u7528",
            userInfo, weightTrend, bmi, healthRisk);

        com.alibaba.fastjson2.JSONObject requestBody = new com.alibaba.fastjson2.JSONObject();
        requestBody.put("model", "deepseek-chat");
        requestBody.put("temperature", 0.8);
        requestBody.put("max_tokens", 4096);
        com.alibaba.fastjson2.JSONObject message = new com.alibaba.fastjson2.JSONObject();
        message.put("role", "user");
        message.put("content", prompt);
        requestBody.put("messages", new com.alibaba.fastjson2.JSONObject[] { message });
        String jsonBody = requestBody.toJSONString();

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(API_URL))
                .header("Content-Type", "application/json")
                .header("Authorization", "Bearer " + API_KEY)
                .timeout(Duration.ofSeconds(TIMEOUT_SECONDS))
                .POST(HttpRequest.BodyPublishers.ofString(jsonBody))
                .build();

        try {
            HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());
            int statusCode = response.statusCode();
            String responseBody = response.body();

            if (statusCode != 200) {
                LOGGER.severe("DeepSeek API\u8fd4\u56de\u9519\u8bef\u72b6\u6001\u7801: " + statusCode + ", \u54cd\u5e94: " + responseBody);
                return null;
            }

            JSONObject result = JSONObject.parseObject(responseBody);
            String content = result.getJSONArray("choices").getJSONObject(0).getJSONObject("message").getString("content");
            content = content.trim();
            if (content.startsWith("```")) {
                int start = content.indexOf("\n");
                if (start != -1) {
                    content = content.substring(start + 1);
                }
                if (content.endsWith("```")) {
                    content = content.substring(0, content.length() - 3);
                }
            }
            return JSONObject.parseObject(content.trim());
        } catch (java.net.http.HttpTimeoutException e) {
            LOGGER.log(Level.SEVERE, "DeepSeek API\u8bf7\u6c42\u8d85\u65f6\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u8fde\u63a5\u6216\u589e\u52a0\u8d85\u65f6\u65f6\u95f4", e);
        } catch (java.net.ConnectException e) {
            LOGGER.log(Level.SEVERE, "\u65e0\u6cd5\u8fde\u63a5\u5230DeepSeek API\u670d\u52a1\u5668\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u8fde\u63a5\u548cAPI\u5730\u5740", e);
        } catch (java.io.IOException e) {
            LOGGER.log(Level.SEVERE, "DeepSeek API\u7f51\u7edc\u9519\u8bef: " + e.getMessage(), e);
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "DeepSeek API\u8c03\u7528\u5931\u8d25: " + e.getMessage(), e);
        }
        return null;
    }
}