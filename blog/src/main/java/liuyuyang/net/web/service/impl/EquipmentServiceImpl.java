package liuyuyang.net.web.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import liuyuyang.net.core.execption.CustomException;
import liuyuyang.net.dto.equipment.EquipmentFilterDTO;
import liuyuyang.net.dto.equipment.EquipmentFormDTO;
import liuyuyang.net.dto.equipment.EquipmentSortDTO;
import liuyuyang.net.model.Equipment;
import liuyuyang.net.model.EquipmentCate;
import liuyuyang.net.vo.equipment.EquipmentGroupVO;
import liuyuyang.net.vo.equipment.EquipmentVO;
import liuyuyang.net.web.mapper.EquipmentCateMapper;
import liuyuyang.net.web.mapper.EquipmentMapper;
import liuyuyang.net.web.service.EquipmentService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import jakarta.annotation.Resource;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
@Transactional
public class EquipmentServiceImpl extends ServiceImpl<EquipmentMapper, Equipment> implements EquipmentService {
    @Resource
    private EquipmentMapper equipmentMapper;
    @Resource
    private EquipmentCateMapper equipmentCateMapper;

    @Override
    public void addEquipmentData(EquipmentFormDTO equipmentFormDTO) {
        Equipment equipment = new Equipment();
        BeanUtils.copyProperties(equipmentFormDTO, equipment);
        equipment.setId(null);
        requireCate(equipment.getCateId());

        if (!StringUtils.hasText(equipment.getColor())) {
            equipment.setColor("#f4f4f5");
        }
        if (equipment.getOrder() == null || equipment.getOrder() <= 0) {
            equipment.setOrder(nextOrder(equipment.getCateId()));
        }
        this.save(equipment);
    }

    @Override
    public void editEquipmentData(EquipmentFormDTO equipmentFormDTO) {
        Equipment old = equipmentMapper.selectById(equipmentFormDTO.getId());
        if (old == null) {
            throw new CustomException("该设备不存在");
        }

        Equipment equipment = new Equipment();
        BeanUtils.copyProperties(equipmentFormDTO, equipment);

        // 移动到其它分组时，排到新分组末尾
        if (equipment.getCateId() != null && !Objects.equals(equipment.getCateId(), old.getCateId())) {
            requireCate(equipment.getCateId());
            if (equipment.getOrder() == null) {
                equipment.setOrder(nextOrder(equipment.getCateId()));
            }
        }
        if (!StringUtils.hasText(equipment.getColor())) {
            equipment.setColor("#f4f4f5");
        }

        this.updateById(equipment);
    }

    @Override
    public void delEquipmentData(Integer id) {
        int affected = equipmentMapper.deleteById(id);
        if (affected == 0) {
            throw new CustomException("该设备不存在");
        }
    }

    @Override
    public void batchDelEquipmentData(List<Integer> ids) {
        if (ids == null || ids.isEmpty()) {
            throw new CustomException("请提供要删除的设备 ID");
        }
        long existCount = count(new LambdaQueryWrapper<Equipment>().in(Equipment::getId, ids));
        if (existCount != ids.size()) {
            throw new CustomException("有 " + (ids.size() - (int) existCount) + " 台设备不存在");
        }
        removeByIds(ids);
    }

    @Override
    public EquipmentVO getEquipmentData(Integer id) {
        Equipment data = equipmentMapper.selectById(id);
        if (data == null) {
            throw new CustomException("该设备不存在");
        }
        EquipmentVO vo = new EquipmentVO();
        BeanUtils.copyProperties(data, vo);
        return vo;
    }

    @Override
    public Page<EquipmentVO> getEquipmentList(EquipmentFilterDTO equipmentFilterDTO) {
        LambdaQueryWrapper<Equipment> wrapper = new LambdaQueryWrapper<Equipment>()
                .orderByAsc(Equipment::getCateId)
                .orderByAsc(Equipment::getOrder)
                .orderByAsc(Equipment::getId);

        if (equipmentFilterDTO != null) {
            if (equipmentFilterDTO.getCateId() != null) {
                wrapper.eq(Equipment::getCateId, equipmentFilterDTO.getCateId());
            }
            if (StringUtils.hasText(equipmentFilterDTO.getName())) {
                wrapper.like(Equipment::getName, equipmentFilterDTO.getName());
            }
        }

        if (equipmentFilterDTO == null
                || equipmentFilterDTO.getPageNum() == null
                || equipmentFilterDTO.getPageSize() == null) {
            List<Equipment> data = list(wrapper);
            Page<EquipmentVO> result = new Page<>(1, data.size());
            result.setRecords(data.stream().map(this::toVO).collect(Collectors.toCollection(ArrayList::new)));
            result.setTotal(data.size());
            return result;
        }

        if (equipmentFilterDTO.getPageNum() <= 0 || equipmentFilterDTO.getPageSize() <= 0) {
            throw new CustomException("分页参数 pageNum/pageSize 必须大于0");
        }

        Page<Equipment> page = new Page<>(equipmentFilterDTO.getPageNum(), equipmentFilterDTO.getPageSize());
        equipmentMapper.selectPage(page, wrapper);
        Page<EquipmentVO> voPage = new Page<>(page.getCurrent(), page.getSize(), page.getTotal());
        voPage.setRecords(page.getRecords().stream().map(this::toVO).collect(Collectors.toCollection(ArrayList::new)));
        return voPage;
    }

    @Override
    public List<EquipmentGroupVO> getGroupedEquipmentList() {
        List<EquipmentCate> cates = equipmentCateMapper.selectList(
                new LambdaQueryWrapper<EquipmentCate>()
                        .orderByAsc(EquipmentCate::getOrder)
                        .orderByAsc(EquipmentCate::getId)
        );
        if (cates.isEmpty()) {
            return new ArrayList<>();
        }

        Map<Integer, List<Equipment>> itemsByCate = list(
                new LambdaQueryWrapper<Equipment>()
                        .orderByAsc(Equipment::getOrder)
                        .orderByAsc(Equipment::getId)
        ).stream().collect(Collectors.groupingBy(Equipment::getCateId));

        return cates.stream().map(cate -> {
            EquipmentGroupVO vo = new EquipmentGroupVO();
            BeanUtils.copyProperties(cate, vo);
            vo.setItems(itemsByCate.getOrDefault(cate.getId(), new ArrayList<>()));
            return vo;
        }).collect(Collectors.toList());
    }

    @Override
    public void sortEquipmentData(EquipmentSortDTO equipmentSortDTO) {
        List<Integer> ids = equipmentSortDTO.getIds();
        if (ids.size() != new HashSet<>(ids).size()) {
            throw new CustomException("设备 ID 不能重复");
        }

        long existCount = count(new LambdaQueryWrapper<Equipment>()
                .eq(Equipment::getCateId, equipmentSortDTO.getCateId())
                .in(Equipment::getId, ids));
        if (existCount != ids.size()) {
            throw new CustomException("有 " + (ids.size() - (int) existCount) + " 台设备不存在或不属于该分组");
        }

        for (int i = 0; i < ids.size(); i++) {
            Equipment equipment = new Equipment();
            equipment.setId(ids.get(i));
            equipment.setOrder(i + 1);
            this.updateById(equipment);
        }
    }

    private EquipmentVO toVO(Equipment equipment) {
        EquipmentVO vo = new EquipmentVO();
        BeanUtils.copyProperties(equipment, vo);
        return vo;
    }

    private void requireCate(Integer cateId) {
        if (cateId == null || equipmentCateMapper.selectById(cateId) == null) {
            throw new CustomException("所属分组不存在，请先创建分组");
        }
    }

    private int nextOrder(Integer cateId) {
        Equipment last = getOne(new LambdaQueryWrapper<Equipment>()
                .select(Equipment::getOrder)
                .eq(Equipment::getCateId, cateId)
                .orderByDesc(Equipment::getOrder)
                .last("LIMIT 1"), false);
        return last == null || last.getOrder() == null ? 1 : last.getOrder() + 1;
    }
}
