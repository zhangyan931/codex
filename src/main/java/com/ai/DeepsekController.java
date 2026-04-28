package com.ai;

import com.annotation.IgnoreAuth;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;

@RestController
@RequestMapping("/deepseek")
public class DeepsekController {

    @Resource
    private IDeepSeekService deepSeekService;

    @IgnoreAuth
    @PostMapping("/send")
    public R send(@RequestBody ChatRequestVo chatRequest) {
        String query = chatRequest.getQuery();
        query = "你是一个专业的智能电商助手，你的任务是回答用户的电商类 问题。用户的问题是：" + query;
        chatRequest.setQuery(query);
        String s = deepSeekService.generateResponse(query);

        ChatResponseVo chatResponseVo = new ChatResponseVo();
        chatResponseVo.setQuestion(chatRequest.getQuery());
        chatResponseVo.setAnswer(s);
        return R.ok().put("data", chatResponseVo);
    }
}
