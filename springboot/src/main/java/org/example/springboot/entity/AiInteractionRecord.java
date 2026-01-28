package org.example.springboot.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * AI交流记录实体类
 */
@Data
@TableName("ai_interaction_record")
@Schema(description = "AI交流记录实体")
public class AiInteractionRecord {

    @TableId(type = IdType.AUTO)
    @Schema(description = "记录ID")
    private Long id;

    @Schema(description = "用户ID")
    private Long userId;

    @Schema(description = "宠物ID")
    private Long petId;

    @Schema(description = "用户输入")
    private String userInput;

    @Schema(description = "AI响应")
    private String aiResponse;

    @Schema(description = "交流时间")
    private LocalDateTime interactionTime;

    @Schema(description = "满意度评分")
    private Integer satisfaction;

    @Schema(description = "创建时间")
    private LocalDateTime createTime;

    @Schema(description = "更新时间")
    private LocalDateTime updateTime;
}