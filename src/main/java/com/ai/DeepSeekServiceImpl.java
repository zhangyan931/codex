package com.ai;


import cn.hutool.http.HttpResponse;
import cn.hutool.http.HttpUtil;
import cn.hutool.http.Method;
import cn.hutool.json.JSONUtil;


import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Collections;
import java.util.Optional;

@Service
@Slf4j
public class DeepSeekServiceImpl implements IDeepSeekService {

    @Resource
    private DeepSeekConfig deepSeekConfig;

    @Override
    public String generateResponse(String query) {
        try {
            // 构建 deepseek 请求对象
            ChatRequest request = buildRequest(query);

            System.out.println(JSONUtil.toJsonStr(request));

            // 执行 HTTP 请求
            HttpResponse execute = HttpUtil.createRequest(Method.POST, deepSeekConfig.getApiUrl())
                    .body(JSONUtil.toJsonStr(request))
                    .header("Content-Type", "application/json")
                    .header("Authorization", "Bearer " + deepSeekConfig.getApiKey())
                    .header("Accept", "application/json")
                    .execute();

            System.out.println(deepSeekConfig.getApiUrl());
            System.out.println(deepSeekConfig.getApiKey());

            // 获取并日志记录响应内容
            String resp = execute.body();

            // 解析响应并提取内容
            ChatResponse chatResponse = JSONUtil.toBean(resp, ChatResponse.class);
            return extractResponse(chatResponse);
        } catch (Exception e) {
            throw new RuntimeException("Failed to generate response", e);
        }
    }

    /**
     * 构建 deepseek 请求对象
     */
    private ChatRequest buildRequest(String query) {
        ChatRequest chatRequest = new ChatRequest();
        chatRequest.setModel(deepSeekConfig.getModel());
        chatRequest.setTemperature(deepSeekConfig.getTemperature());
        chatRequest.setMax_tokens(deepSeekConfig.getMaxTokens());
        chatRequest.setMessages(Collections.singletonList(new ChatRequest.Message("user", query)));


       return chatRequest;
    }

    /**
     * 提取回复内容
     */
    private String extractResponse(ChatResponse response) {
        return Optional.ofNullable(response)
                .map(ChatResponse::getChoices)
                .filter(choices -> !choices.isEmpty())
                .map(choices -> choices.get(0))
                .map(choice -> choice.getMessage().getContent())
                .orElseThrow(() -> new RuntimeException("Empty response"));
    }

}
