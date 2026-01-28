package org.example.springboot.DTO;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.List;

/**
 * AI交互数据传输对象
 */
@Data
@Schema(description = "AI交互数据传输对象")
public class AiInteractionDTO {

    @Schema(description = "用户输入")
    private String message;

    @Schema(description = "用户ID")
    private Long userId;

    @Schema(description = "宠物ID")
    private Long petId;

    @Schema(description = "AI响应")
    private String aiResponse;

    @Schema(description = "情绪分析结果")
    private List<EmotionItem> emotions;

    @Schema(description = "健康建议")
    private List<String> healthTips;

    @Schema(description = "行为分析")
    private List<String> behaviorAnalysis;

    /**
     * 情绪项目
     */
    @Data
    @Schema(description = "情绪项目")
    public static class EmotionItem {
        @Schema(description = "情绪类型")
        private String type;

        @Schema(description = "情绪标签")
        private String label;

        @Schema(description = "百分比")
        private Integer percentage;

        @Schema(description = "颜色")
        private String color;
    }
}