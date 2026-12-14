package liuyuyang.net.web.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.spring.service.IService;
import liuyuyang.net.dto.equipment.EquipmentFilterDTO;
import liuyuyang.net.dto.equipment.EquipmentFormDTO;
import liuyuyang.net.dto.equipment.EquipmentSortDTO;
import liuyuyang.net.model.Equipment;
import liuyuyang.net.vo.equipment.EquipmentGroupVO;
import liuyuyang.net.vo.equipment.EquipmentVO;

import java.util.List;

public interface EquipmentService extends IService<Equipment> {
    void addEquipmentData(EquipmentFormDTO equipmentFormDTO);

    void editEquipmentData(EquipmentFormDTO equipmentFormDTO);

    void delEquipmentData(Integer id);

    void batchDelEquipmentData(List<Integer> ids);

    EquipmentVO getEquipmentData(Integer id);

    Page<EquipmentVO> getEquipmentList(EquipmentFilterDTO equipmentFilterDTO);

    /**
     * 前台「我的设备」页专用：按分组聚合返回全部数据
     */
    List<EquipmentGroupVO> getGroupedEquipmentList();

    void sortEquipmentData(EquipmentSortDTO equipmentSortDTO);
}
