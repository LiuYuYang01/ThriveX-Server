package liuyuyang.net.web.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.spring.service.impl.ServiceImpl;
import liuyuyang.net.core.execption.CustomException;
import liuyuyang.net.dto.equipment.EquipmentCateFormDTO;
import liuyuyang.net.dto.equipment.EquipmentCateSortDTO;
import liuyuyang.net.model.Equipment;
import liuyuyang.net.model.EquipmentCate;
import liuyuyang.net.vo.equipment.EquipmentCateVO;
import liuyuyang.net.web.mapper.EquipmentCateMapper;
import liuyuyang.net.web.mapper.EquipmentMapper;
import liuyuyang.net.web.service.EquipmentCateService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import jakarta.annotation.Resource;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@Transactional
public class EquipmentCateServiceImpl extends ServiceImpl<EquipmentCateMapper, EquipmentCate> implements EquipmentCateService {
    @Resource
    private EquipmentCateMapper equipmentCateMapper;
    @Resource
    private EquipmentMapper equipmentMapper;

    @Override
    public void addEquipmentCateData(EquipmentCateFormDTO equipmentCateFormDTO) {
        EquipmentCate cate = new EquipmentCate();
        BeanUtils.copyProperties(equipmentCateFormDTO, cate);
        cate.setId(null);
        if (cate.getOrder() == null || cate.getOrder() <= 0) {
            cate.setOrder(nextOrder());
        }
        this.save(cate);
    }

    @Override
    public void editEquipmentCateData(EquipmentCateFormDTO equipmentCateFormDTO) {
        EquipmentCate old = equipmentCateMapper.selectById(equipmentCateFormDTO.getId());
        if (old == null) {
            throw new CustomException("该分组不存在");
        }
        EquipmentCate cate = new EquipmentCate();
        BeanUtils.copyProperties(equipmentCateFormDTO, cate);
        this.updateById(cate);
    }

    @Override
    public void delEquipmentCateData(Integer id) {
        EquipmentCate cate = equipmentCateMapper.selectById(id);
        if (cate == null) {
            throw new CustomException("该分组不存在");
        }

        long deviceCount = equipmentMapper.selectCount(
                new LambdaQueryWrapper<Equipment>().eq(Equipment::getCateId, id));
        if (deviceCount > 0) {
            throw new CustomException("该分组下还有 " + deviceCount + " 台设备，请先移动或删除后再试");
        }

        equipmentCateMapper.deleteById(id);
    }

    @Override
    public EquipmentCateVO getEquipmentCateData(Integer id) {
        EquipmentCate cate = equipmentCateMapper.selectById(id);
        if (cate == null) {
            throw new CustomException("该分组不存在");
        }
        EquipmentCateVO vo = new EquipmentCateVO();
        BeanUtils.copyProperties(cate, vo);
        vo.setCount(equipmentMapper.selectCount(
                new LambdaQueryWrapper<Equipment>().eq(Equipment::getCateId, id)));
        return vo;
    }

    @Override
    public List<EquipmentCateVO> getEquipmentCateList() {
        List<EquipmentCate> cates = list(new LambdaQueryWrapper<EquipmentCate>()
                .orderByAsc(EquipmentCate::getOrder)
                .orderByAsc(EquipmentCate::getId));

        Map<Integer, Long> countByCate = equipmentMapper.selectList(null).stream()
                .collect(Collectors.groupingBy(Equipment::getCateId, Collectors.counting()));

        return cates.stream().map(cate -> {
            EquipmentCateVO vo = new EquipmentCateVO();
            BeanUtils.copyProperties(cate, vo);
            vo.setCount(countByCate.getOrDefault(cate.getId(), 0L));
            return vo;
        }).collect(Collectors.toCollection(ArrayList::new));
    }

    @Override
    public void sortEquipmentCateData(EquipmentCateSortDTO equipmentCateSortDTO) {
        List<Integer> ids = equipmentCateSortDTO.getIds();
        if (ids.size() != new HashSet<>(ids).size()) {
            throw new CustomException("分组 ID 不能重复");
        }

        long existCount = count(new LambdaQueryWrapper<EquipmentCate>().in(EquipmentCate::getId, ids));
        if (existCount != ids.size()) {
            throw new CustomException("有 " + (ids.size() - (int) existCount) + " 个分组不存在");
        }

        for (int i = 0; i < ids.size(); i++) {
            EquipmentCate cate = new EquipmentCate();
            cate.setId(ids.get(i));
            cate.setOrder(i + 1);
            this.updateById(cate);
        }
    }

    private int nextOrder() {
        EquipmentCate last = getOne(new LambdaQueryWrapper<EquipmentCate>()
                .select(EquipmentCate::getOrder)
                .orderByDesc(EquipmentCate::getOrder)
                .last("LIMIT 1"), false);
        return last == null || last.getOrder() == null ? 1 : last.getOrder() + 1;
    }
}
