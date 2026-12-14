package liuyuyang.net.web.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import liuyuyang.net.core.annotation.NoTokenRequired;
import liuyuyang.net.core.annotation.RateLimit;
import liuyuyang.net.core.utils.Paging;
import liuyuyang.net.core.utils.Result;
import liuyuyang.net.dto.equipment.EquipmentFilterDTO;
import liuyuyang.net.dto.equipment.EquipmentFormDTO;
import liuyuyang.net.dto.equipment.EquipmentSortDTO;
import liuyuyang.net.validation.ValidationGroups;
import liuyuyang.net.vo.equipment.EquipmentGroupVO;
import liuyuyang.net.vo.equipment.EquipmentVO;
import liuyuyang.net.web.service.EquipmentService;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.annotation.Resource;
import jakarta.validation.constraints.NotEmpty;
import java.util.List;
import java.util.Map;

@Tag(name = "我的设备管理")
@RestController
@RequestMapping("/equipment")
@Validated
public class EquipmentController {
    @Resource
    private EquipmentService equipmentService;

    @PostMapping
    @Operation(summary = "新增设备")
    public Result<String> addEquipmentData(@RequestBody @Validated(ValidationGroups.Create.class) EquipmentFormDTO equipmentFormDTO) {
        equipmentFormDTO.setId(null);
        equipmentService.addEquipmentData(equipmentFormDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "删除设备")
    public Result<String> delEquipmentData(@PathVariable Integer id) {
        equipmentService.delEquipmentData(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @Operation(summary = "批量删除设备")
    public Result<String> batchDelEquipmentData(@RequestBody @NotEmpty(message = "ID列表不能为空") List<Integer> ids) {
        equipmentService.batchDelEquipmentData(ids);
        return Result.success();
    }

    @PatchMapping
    @Operation(summary = "编辑设备")
    public Result<String> editEquipmentData(@RequestBody @Validated(ValidationGroups.Update.class) EquipmentFormDTO equipmentFormDTO) {
        equipmentService.editEquipmentData(equipmentFormDTO);
        return Result.success();
    }

    @PatchMapping("/sort")
    @Operation(summary = "分组内设备拖拽排序")
    public Result<String> sortEquipmentData(@RequestBody @Validated EquipmentSortDTO equipmentSortDTO) {
        equipmentService.sortEquipmentData(equipmentSortDTO);
        return Result.success();
    }

    @NoTokenRequired
    @RateLimit
    @GetMapping
    @Operation(summary = "获取设备列表", description = "不传 pageNum/pageSize 返回全部，传则分页")
    public Result<Map<String, Object>> getEquipmentList(EquipmentFilterDTO equipmentFilterDTO) {
        Page<EquipmentVO> data = equipmentService.getEquipmentList(equipmentFilterDTO);
        Map<String, Object> result = Paging.filter(data);
        return Result.success(result);
    }

    @NoTokenRequired
    @RateLimit
    @GetMapping("/grouped")
    @Operation(summary = "获取按分组聚合的设备列表（前台设备页）")
    public Result<List<EquipmentGroupVO>> getGroupedEquipmentList() {
        List<EquipmentGroupVO> data = equipmentService.getGroupedEquipmentList();
        return Result.success(data);
    }

    @NoTokenRequired
    @RateLimit
    @GetMapping("/{id}")
    @Operation(summary = "获取设备详情")
    public Result<EquipmentVO> getEquipmentData(@PathVariable Integer id) {
        EquipmentVO data = equipmentService.getEquipmentData(id);
        return Result.success(data);
    }
}
