package liuyuyang.net.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.v3.oas.annotations.media.Schema;
import liuyuyang.net.validation.ValidationGroups;
import lombok.Data;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

@Data
@TableName("equipment_cate")
public class EquipmentCate {
    @TableId(type = IdType.AUTO)
    @Schema(description = "分组ID")
    @NotNull(message = "ID不能为空", groups = ValidationGroups.Update.class)
    private Integer id;

    @Schema(description = "分组名称", example = "正在使用的装备", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotBlank(message = "分组名称不能为空", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    @Size(max = 100, message = "分组名称不能超过100个字符", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private String name;

    @Schema(description = "分组描述", example = "这些是我的核心生产力设备")
    @Size(max = 500, message = "分组描述不能超过500个字符", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private String description;

    @TableField("`order`")
    @Schema(description = "排序，越小越靠前", example = "1")
    private Integer order;
}
