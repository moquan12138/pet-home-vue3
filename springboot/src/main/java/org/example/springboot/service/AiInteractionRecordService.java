package org.example.springboot.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.IService;
import org.example.springboot.DTO.AiInteractionDTO;
import org.example.springboot.entity.AiInteractionRecord;

/**
 * AI交互记录服务接口
 */
public interface AiInteractionRecordService extends IService<AiInteractionRecord> {

    /**
     * 创建AI交互记录
     *
     * @param aiInteractionDTO AI交互数据
     * @return 记录ID
     */
    Long createInteraction(AiInteractionDTO aiInteractionDTO);

    /**
     * 分页查询AI交互记录
     *
     * @param userId 用户ID
     * @param currentPage 页码
     * @param size 页大小
     * @return 分页结果
     */
    Page<AiInteractionRecord> getInteractionsByUserId(Long userId, Integer currentPage, Integer size);

    /**
     * 生成AI响应
     *
     * @param aiInteractionDTO AI交互数据
     * @return AI响应数据
     */
    AiInteractionDTO generateAiResponse(AiInteractionDTO aiInteractionDTO);
}