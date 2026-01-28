package org.example.springboot.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import org.example.springboot.DTO.AiInteractionDTO;
import org.example.springboot.common.Result;
import org.example.springboot.entity.AiInteractionRecord;
import org.example.springboot.service.AiInteractionRecordService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;

/**
 * AI交互控制器
 */
@Tag(name = "AI交互接口")
@RestController
@RequestMapping("/ai-interaction")
public class AiInteractionController {
    private static final Logger LOGGER = LoggerFactory.getLogger(AiInteractionController.class);

    @Resource
    private AiInteractionRecordService aiInteractionRecordService;

    @Operation(summary = "开始AI交流")
    @PostMapping("/chat")
    public Result<?> chat(@RequestBody AiInteractionDTO aiInteractionDTO) {
        LOGGER.info("AI交流请求: userId={}, message={}, petId={}", 
                aiInteractionDTO.getUserId(), aiInteractionDTO.getMessage(), aiInteractionDTO.getPetId());
        
        try {
            if (aiInteractionDTO.getUserId() == null) {
                return Result.error("用户ID不能为空");
            }
            if (aiInteractionDTO.getMessage() == null || aiInteractionDTO.getMessage().trim().isEmpty()) {
                return Result.error("消息内容不能为空");
            }
            
            // 生成AI响应
            AiInteractionDTO response = aiInteractionRecordService.generateAiResponse(aiInteractionDTO);
            
            // 创建交互记录
            aiInteractionRecordService.createInteraction(response);
            
            LOGGER.info("AI交流响应成功: {}", response);
            return Result.success(response);
        } catch (Exception e) {
            LOGGER.error("AI交流处理失败", e);
            return Result.error("AI交流处理失败: " + e.getMessage());
        }
    }

    @Operation(summary = "获取AI交流记录")
    @GetMapping("/records/{userId}")
    public Result<?> getRecords(@PathVariable Long userId, 
                               @RequestParam(defaultValue = "1") Integer currentPage,
                               @RequestParam(defaultValue = "10") Integer size) {
        LOGGER.info("获取AI交流记录: userId={}, currentPage={}, size={}", userId, currentPage, size);
        
        try {
            var page = aiInteractionRecordService.getInteractionsByUserId(userId, currentPage, size);
            return Result.success(page);
        } catch (Exception e) {
            LOGGER.error("获取AI交流记录失败", e);
            return Result.error("获取AI交流记录失败: " + e.getMessage());
        }
    }
    
    @Operation(summary = "获取所有AI交流记录（管理端）")
    @GetMapping("/records/admin")
    public Result<?> getAllRecords(
            @RequestParam(defaultValue = "1") Integer currentPage,
            @RequestParam(defaultValue = "10") Integer size) {
        LOGGER.info("获取所有AI交流记录: currentPage={}, size={}", currentPage, size);
        
        try {
            Page<AiInteractionRecord> page = new Page<>(currentPage, size);
            var records = aiInteractionRecordService.page(page);
            return Result.success(records);
        } catch (Exception e) {
            LOGGER.error("获取所有AI交流记录失败", e);
            return Result.error("获取所有AI交流记录失败: " + e.getMessage());
        }
    }
}