package com.mystudy.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.mystudy.mapper.NoteCheckpointMapper;
import com.mystudy.mapper.StudyNoteMapper;
import com.mystudy.pojo.NoteCheckpoint;
import com.mystudy.pojo.NoteQueryParam;
import com.mystudy.pojo.PageResult;
import com.mystudy.pojo.StudyNote;
import com.mystudy.service.StudyNoteService;
import com.mystudy.service.StudyTxnLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.time.LocalDateTime;
import java.util.Collections;
import java.util.List;

@Service
public class StudyNoteServiceImpl implements StudyNoteService {

    @Autowired
    private StudyNoteMapper studyNoteMapper;

    @Autowired
    private NoteCheckpointMapper noteCheckpointMapper;

    @Autowired
    private StudyTxnLogService studyTxnLogService;

    @Override
    public PageResult<StudyNote> page(NoteQueryParam param) {
        PageHelper.startPage(param.getPage(), param.getPageSize());
        List<StudyNote> list = studyNoteMapper.list(param);
        Page<StudyNote> p = (Page<StudyNote>) list;
        return new PageResult<>(p.getTotal(), p.getResult());
    }

    @Override
    public StudyNote getById(Integer id) {
        StudyNote note = studyNoteMapper.getByIdWithCheckpoints(id);
        if (note != null && note.getCheckpoints() == null) {
            note.setCheckpoints(Collections.emptyList());
        }
        return note;
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void save(StudyNote note) {
        try {
            LocalDateTime now = LocalDateTime.now();
            note.setCreateTime(now);
            note.setUpdateTime(now);
            if (note.getDifficulty() == null) note.setDifficulty(1);
            if (note.getStatus() == null) note.setStatus(1);
            if (note.getStudyMinutes() == null) note.setStudyMinutes(0);

            // 1. 插入笔记主表，借助 @Options(useGeneratedKeys=true) 自动回填 note.id
            studyNoteMapper.insert(note);

            // 2. 批量插入一对多知识要点子表
            List<NoteCheckpoint> checkpoints = note.getCheckpoints();
            if (!CollectionUtils.isEmpty(checkpoints)) {
                checkpoints.forEach(cp -> cp.setNoteId(note.getId()));
                noteCheckpointMapper.insertBatch(checkpoints);
            }
        } finally {
            // 3. REQUIRES_NEW 独立事务记录追踪日志（主事务回滚也不丢）
            studyTxnLogService.record("尝试新增学习笔记：" + note.getNoteCode() + " - " + note.getTitle());
        }
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void update(StudyNote note) {
        note.setUpdateTime(LocalDateTime.now());
        // 1. 更新笔记主表
        studyNoteMapper.updateById(note);

        // 2. 一对多子表“先删后增”标准更新策略
        noteCheckpointMapper.deleteByNoteIds(Collections.singletonList(note.getId()));
        List<NoteCheckpoint> checkpoints = note.getCheckpoints();
        if (!CollectionUtils.isEmpty(checkpoints)) {
            checkpoints.forEach(cp -> cp.setNoteId(note.getId()));
            noteCheckpointMapper.insertBatch(checkpoints);
        }
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public void deleteByIds(List<Integer> ids) {
        if (CollectionUtils.isEmpty(ids)) {
            return;
        }
        studyNoteMapper.deleteByIds(ids);
        noteCheckpointMapper.deleteByNoteIds(ids);
    }
}
