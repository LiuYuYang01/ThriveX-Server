package liuyuyang.net.dto.equipment;

import io.swagger.v3.oas.annotations.media.Schema;
import liuyuyang.net.dto.FilterDTO;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
public class EquipmentFilterDTO extends FilterDTO {
    @Schema(description = "根据分组 ID 筛选")
    private Integer cateId;

    @Schema(description = "根据设备名称模糊查询")
    private String name;
}
