package com.mystudy.service;

import com.mystudy.pojo.NoteQueryParam;
import com.mystudy.pojo.PageResult;
import com.mystudy.pojo.StudyNote;
import java.util.List;

public interface StudyNoteService {
    PageResult<StudyNote> page(NoteQueryParam param);
    StudyNote getById(Integer id);
    void save(StudyNote note);
    void update(StudyNote note);
    void deleteByIds(List<Integer> ids);
}
