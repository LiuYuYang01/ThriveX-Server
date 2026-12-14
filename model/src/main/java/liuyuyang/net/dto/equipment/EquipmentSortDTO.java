package liuyuyang.net.dto.equipment;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import java.util.List;

@Data
public class EquipmentSortDTO {
    @Schema(description = "所属分组 ID", example = "1", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "分组 ID 不能为空")
    private Integer cateId;

    @Schema(description = "分组内设备 ID 列表（按展示顺序）", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "设备ID列表不能为空")
    private List<Integer> ids;
}
