package liuyuyang.net.web.service;

import com.baomidou.mybatisplus.spring.service.IService;
import liuyuyang.net.dto.equipment.EquipmentCateFormDTO;
import liuyuyang.net.dto.equipment.EquipmentCateSortDTO;
import liuyuyang.net.model.EquipmentCate;
import liuyuyang.net.vo.equipment.EquipmentCateVO;

import java.util.List;

public interface EquipmentCateService extends IService<EquipmentCate> {
    void addEquipmentCateData(EquipmentCateFormDTO equipmentCateFormDTO);

    void editEquipmentCateData(EquipmentCateFormDTO equipmentCateFormDTO);

    void delEquipmentCateData(Integer id);

    EquipmentCateVO getEquipmentCateData(Integer id);

    /**
     * 分组列表（含每个分组的设备数量）
     */
    List<EquipmentCateVO> getEquipmentCateList();

    void sortEquipmentCateData(EquipmentCateSortDTO equipmentCateSortDTO);
}
