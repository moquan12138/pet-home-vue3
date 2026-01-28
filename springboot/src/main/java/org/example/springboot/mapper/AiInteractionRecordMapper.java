package org.example.springboot.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.example.springboot.entity.AiInteractionRecord;

/**
 * AI交流记录数据访问层
 */
@Mapper
public interface AiInteractionRecordMapper extends BaseMapper<AiInteractionRecord> {
}