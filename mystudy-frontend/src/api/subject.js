import request from '../utils/request'

export const listSubjectsApi = () => request.get('/subjects')
export const getSubjectApi = (id) => request.get(`/subjects/${id}`)
export const addSubjectApi = (data) => request.post('/subjects', data)
export const updateSubjectApi = (data) => request.put('/subjects', data)
export const deleteSubjectApi = (id) => request.delete(`/subjects?id=${id}`)
