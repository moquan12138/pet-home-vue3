package org.example.springboot.service.impl;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.example.springboot.DTO.AiInteractionDTO;
import org.example.springboot.entity.AiInteractionRecord;
import org.example.springboot.mapper.AiInteractionRecordMapper;
import org.example.springboot.service.AiInteractionRecordService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import jakarta.annotation.Resource;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Random;

/**
 * AI交互记录服务实现
 */
@Service
public class AiInteractionRecordServiceImpl extends ServiceImpl<AiInteractionRecordMapper, AiInteractionRecord> 
    implements AiInteractionRecordService {

    private static final Logger LOGGER = LoggerFactory.getLogger(AiInteractionRecordServiceImpl.class);
    
    @Resource
    private AiInteractionRecordMapper aiInteractionRecordMapper;

    @Override
    public Long createInteraction(AiInteractionDTO aiInteractionDTO) {
        try {
            AiInteractionRecord record = new AiInteractionRecord();
            record.setUserId(aiInteractionDTO.getUserId());
            record.setPetId(aiInteractionDTO.getPetId());
            record.setUserInput(aiInteractionDTO.getMessage());
            record.setAiResponse(aiInteractionDTO.getAiResponse());
            record.setInteractionTime(LocalDateTime.now());
            record.setCreateTime(LocalDateTime.now());
            record.setUpdateTime(LocalDateTime.now());
            
            save(record);
            LOGGER.info("AI交互记录创建成功，ID: {}", record.getId());
            return record.getId();
        } catch (Exception e) {
            LOGGER.error("创建AI交互记录失败", e);
            throw e;
        }
    }

    @Override
    public Page<AiInteractionRecord> getInteractionsByUserId(Long userId, Integer currentPage, Integer size) {
        try {
            LOGGER.info("查询用户 {} 的AI交互记录，页码: {}, 大小: {}", userId, currentPage, size);
            return page(new Page<>(currentPage, size), 
                new com.baomidou.mybatisplus.core.conditions.query.QueryWrapper<AiInteractionRecord>()
                    .eq("user_id", userId)
                    .orderByDesc("create_time"));
        } catch (Exception e) {
            LOGGER.error("查询用户 {} 的AI交互记录失败", userId, e);
            throw e;
        }
    }

    @Override
    public AiInteractionDTO generateAiResponse(AiInteractionDTO aiInteractionDTO) {
        try {
            String userInput = aiInteractionDTO.getMessage() != null ? aiInteractionDTO.getMessage().toLowerCase() : "";
            LOGGER.info("生成AI响应，用户输入: {}", userInput);
            
            Random random = new Random();
            
            // 生成AI响应
            String aiResponse = generateResponse(userInput);
            
            // 生成情绪分析
            List<AiInteractionDTO.EmotionItem> emotions = generateEmotions(userInput, random);
            
            // 生成健康建议
            List<String> healthTips = generateHealthTips(userInput);
            
            // 生成行为分析
            List<String> behaviorAnalysis = generateBehaviorAnalysis(userInput);
            
            // 设置响应数据
            aiInteractionDTO.setAiResponse(aiResponse);
            aiInteractionDTO.setEmotions(emotions);
            aiInteractionDTO.setHealthTips(healthTips);
            aiInteractionDTO.setBehaviorAnalysis(behaviorAnalysis);
            
            LOGGER.info("AI响应生成完成: {}", aiResponse);
            return aiInteractionDTO;
        } catch (Exception e) {
            LOGGER.error("生成AI响应失败", e);
            throw e;
        }
    }
    
    private String generateResponse(String userInput) {
        if (userInput == null || userInput.trim().isEmpty()) {
            return "您好！我是宠物AI助手，可以帮您分析宠物的情绪和需求。请告诉我您想了解什么？";
        }
        
        if (userInput.contains("开心") || userInput.contains("高兴") || userInput.contains("快乐")) {
            return "根据您的描述，您的宠物似乎情绪很好！开心的宠物通常表现为活跃、尾巴摇摆、眼神明亮。建议您继续保持这种积极的互动方式，比如多陪伴玩耍或给予适当的奖励。";
        } else if (userInput.contains("难过") || userInput.contains("伤心") || userInput.contains("沮丧")) {
            return "如果您的宠物看起来有些低落，可能是因为环境变化、缺乏关注或身体不适。建议您多陪伴它，提供安静舒适的空间，观察是否有其他异常症状。如有必要，请咨询兽医。";
        } else if (userInput.contains("焦虑") || userInput.contains("紧张") || userInput.contains("害怕")) {
            return "宠物感到焦虑时，可能需要更多的安全感。您可以尝试为其提供安全的藏身处、保持环境安静、使用安抚玩具，或者通过渐进式的适应训练来缓解它的紧张情绪。";
        } else if (userInput.contains("兴奋") || userInput.contains("激动")) {
            return "适度的兴奋是健康的体现，但如果过于激动可能需要适当调节。建议您通过规律的运动、游戏或训练来帮助宠物消耗多余精力，同时建立稳定的作息时间。";
        } else if (userInput.contains("健康") || userInput.contains("身体") || userInput.contains("生病")) {
            return "宠物的健康状况需要综合观察。正常情况下，健康的宠物应该食欲正常、精神饱满、眼睛明亮、毛发光泽。如果您发现异常症状，建议及时咨询兽医进行专业检查。";
        } else {
            return "感谢您分享关于宠物的信息！根据您的描述，我认为您可以多关注宠物的日常行为习惯。定期观察宠物的饮食、睡眠、活动情况，并与其保持良好的互动，这对宠物的身心健康都很重要。";
        }
    }
    
    private List<AiInteractionDTO.EmotionItem> generateEmotions(String userInput, Random random) {
        List<AiInteractionDTO.EmotionItem> emotions = new ArrayList<>();
        
        if (userInput == null || userInput.trim().isEmpty()) {
            // 默认情绪分布
            emotions.add(createEmotionItem("happy", "开心", 50 + random.nextInt(30), "#67C23A"));
            emotions.add(createEmotionItem("calm", "平静", 60 + random.nextInt(25), "#409EFF"));
            emotions.add(createEmotionItem("anxious", "焦虑", 20 + random.nextInt(15), "#E6A23C"));
            emotions.add(createEmotionItem("excited", "兴奋", 30 + random.nextInt(20), "#409EFF"));
            return emotions;
        }
        
        // 根据输入调整情绪比例
        if (userInput.contains("开心") || userInput.contains("高兴") || userInput.contains("快乐")) {
            emotions.add(createEmotionItem("happy", "开心", 70 + random.nextInt(20), "#67C23A"));
            emotions.add(createEmotionItem("calm", "平静", 50 + random.nextInt(30), "#409EFF"));
        } else if (userInput.contains("难过") || userInput.contains("伤心")) {
            emotions.add(createEmotionItem("sad", "悲伤", 60 + random.nextInt(30), "#909399"));
            emotions.add(createEmotionItem("calm", "平静", 30 + random.nextInt(20), "#409EFF"));
        } else if (userInput.contains("焦虑") || userInput.contains("紧张")) {
            emotions.add(createEmotionItem("anxious", "焦虑", 65 + random.nextInt(25), "#E6A23C"));
            emotions.add(createEmotionItem("excited", "兴奋", 40 + random.nextInt(20), "#409EFF"));
        } else {
            // 默认情绪分布
            emotions.add(createEmotionItem("happy", "开心", 50 + random.nextInt(30), "#67C23A"));
            emotions.add(createEmotionItem("calm", "平静", 60 + random.nextInt(25), "#409EFF"));
            emotions.add(createEmotionItem("anxious", "焦虑", 20 + random.nextInt(15), "#E6A23C"));
            emotions.add(createEmotionItem("excited", "兴奋", 30 + random.nextInt(20), "#409EFF"));
        }
        
        return emotions;
    }
    
    private AiInteractionDTO.EmotionItem createEmotionItem(String type, String label, Integer percentage, String color) {
        AiInteractionDTO.EmotionItem emotion = new AiInteractionDTO.EmotionItem();
        emotion.setType(type);
        emotion.setLabel(label);
        emotion.setPercentage(percentage);
        emotion.setColor(color);
        return emotion;
    }
    
    private List<String> generateHealthTips(String userInput) {
        List<String> tips = new ArrayList<>();
        
        if (userInput == null || userInput.trim().isEmpty()) {
            tips.add("观察宠物的饮食和排泄情况，这是健康的重要指标");
            tips.add("保持宠物生活环境的清洁卫生");
            tips.add("按时接种疫苗和驱虫");
            return tips;
        }
        
        if (userInput.contains("健康") || userInput.contains("身体")) {
            tips.add("定期进行健康检查，每年至少一次全面体检");
            tips.add("保持均衡饮食，根据宠物年龄和体型选择合适食物");
            tips.add("适量运动有助于维持健康体重和心理状态");
        } else {
            tips.add("观察宠物的饮食和排泄情况，这是健康的重要指标");
            tips.add("保持宠物生活环境的清洁卫生");
            tips.add("按时接种疫苗和驱虫");
        }
        
        return tips;
    }
    
    private List<String> generateBehaviorAnalysis(String userInput) {
        List<String> analysis = new ArrayList<>();
        
        if (userInput == null || userInput.trim().isEmpty()) {
            analysis.add("宠物的情绪会直接影响其行为表现");
            analysis.add("建立稳定的日常例程有助于宠物的安全感");
            return analysis;
        }
        
        if (userInput.contains("行为") || userInput.contains("表现")) {
            analysis.add("宠物的行为反映了它的心理和生理状态");
            analysis.add("通过观察宠物的日常行为可以更好地理解它的需求");
        } else {
            analysis.add("宠物的情绪会直接影响其行为表现");
            analysis.add("建立稳定的日常例程有助于宠物的安全感");
        }
        
        return analysis;
    }
}