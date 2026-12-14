package liuyuyang.net.web.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import liuyuyang.net.core.annotation.NoTokenRequired;
import liuyuyang.net.core.annotation.RateLimit;
import liuyuyang.net.core.utils.Result;
import liuyuyang.net.dto.equipment.EquipmentCateFormDTO;
import liuyuyang.net.dto.equipment.EquipmentCateSortDTO;
import liuyuyang.net.validation.ValidationGroups;
import liuyuyang.net.vo.equipment.EquipmentCateVO;
import liuyuyang.net.web.service.EquipmentCateService;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import jakarta.annotation.Resource;
import java.util.List;

@Tag(name = "我的设备分组管理")
@RestController
@RequestMapping("/equipment_cate")
@Validated
public class EquipmentCateController {
    @Resource
    private EquipmentCateService equipmentCateService;

    @PostMapping
    @Operation(summary = "新增设备分组")
    public Result<String> addEquipmentCateData(@RequestBody @Validated(ValidationGroups.Create.class) EquipmentCateFormDTO equipmentCateFormDTO) {
        equipmentCateFormDTO.setId(null);
        equipmentCateService.addEquipmentCateData(equipmentCateFormDTO);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "删除设备分组")
    public Result<String> delEquipmentCateData(@PathVariable Integer id) {
        equipmentCateService.delEquipmentCateData(id);
        return Result.success();
    }

    @PatchMapping
    @Operation(summary = "编辑设备分组")
    public Result<String> editEquipmentCateData(@RequestBody @Validated(ValidationGroups.Update.class) EquipmentCateFormDTO equipmentCateFormDTO) {
        equipmentCateService.editEquipmentCateData(equipmentCateFormDTO);
        return Result.success();
    }

    @PatchMapping("/sort")
    @Operation(summary = "设备分组拖拽排序")
    public Result<String> sortEquipmentCateData(@RequestBody @Validated EquipmentCateSortDTO equipmentCateSortDTO) {
        equipmentCateService.sortEquipmentCateData(equipmentCateSortDTO);
        return Result.success();
    }

    @NoTokenRequired
    @RateLimit
    @GetMapping
    @Operation(summary = "获取设备分组列表（含设备数量）")
    public Result<List<EquipmentCateVO>> getEquipmentCateList() {
        List<EquipmentCateVO> data = equipmentCateService.getEquipmentCateList();
        return Result.success(data);
    }

    @NoTokenRequired
    @RateLimit
    @GetMapping("/{id}")
    @Operation(summary = "获取设备分组详情")
    public Result<EquipmentCateVO> getEquipmentCateData(@PathVariable Integer id) {
        EquipmentCateVO data = equipmentCateService.getEquipmentCateData(id);
        return Result.success(data);
    }
}
