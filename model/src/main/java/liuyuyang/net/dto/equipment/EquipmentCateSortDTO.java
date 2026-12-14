package liuyuyang.net.dto.equipment;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import jakarta.validation.constraints.NotEmpty;
import java.util.List;

@Data
public class EquipmentCateSortDTO {
    @Schema(description = "分组 ID 列表（按展示顺序）", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "分组ID列表不能为空")
    private List<Integer> ids;
}
