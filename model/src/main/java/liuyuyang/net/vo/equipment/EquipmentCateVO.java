package liuyuyang.net.vo.equipment;

import io.swagger.v3.oas.annotations.media.Schema;
import liuyuyang.net.model.EquipmentCate;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
public class EquipmentCateVO extends EquipmentCate {
    @Schema(description = "该分组下的设备数量", example = "8")
    private Long count;
}
