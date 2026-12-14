package liuyuyang.net.vo.equipment;

import io.swagger.v3.oas.annotations.media.Schema;
import liuyuyang.net.model.Equipment;
import liuyuyang.net.model.EquipmentCate;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.List;

/**
 * 前台「我的设备」页使用的分组结构：分组信息 + 组内设备
 */
@Data
@EqualsAndHashCode(callSuper = true)
public class EquipmentGroupVO extends EquipmentCate {
    @Schema(description = "该分组下的设备列表")
    private List<Equipment> items;
}
