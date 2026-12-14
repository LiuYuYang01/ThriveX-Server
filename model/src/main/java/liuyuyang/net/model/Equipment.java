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
@TableName("equipment")
public class Equipment {
    @TableId(type = IdType.AUTO)
    @Schema(description = "设备ID")
    @NotNull(message = "ID不能为空", groups = ValidationGroups.Update.class)
    private Integer id;

    @Schema(description = "所属分组ID", example = "1", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "所属分组不能为空", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private Integer cateId;

    @Schema(description = "设备名称", example = "MacBook Air M4", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotBlank(message = "设备名称不能为空", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    @Size(max = 100, message = "设备名称不能超过100个字符", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private String name;

    @Schema(description = "设备描述", example = "我的主力生产力工具")
    @Size(max = 500, message = "设备描述不能超过500个字符", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private String description;

    @Schema(description = "设备图片", example = "https://example.com/equipment.png")
    @Size(max = 500, message = "设备图片地址不能超过500个字符", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private String image;

    @Schema(description = "价格（纯文本，可写 8999、待定 等）", example = "8999")
    @Size(max = 50, message = "价格不能超过50个字符", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private String price;

    @Schema(description = "卡片背景色", example = "#f4f4f5")
    @Size(max = 32, message = "背景色不能超过32个字符", groups = {ValidationGroups.Create.class, ValidationGroups.Update.class})
    private String color;

    @TableField("`order`")
    @Schema(description = "排序，越小越靠前", example = "1")
    private Integer order;
}
