import request from '../utils/request'

export const pageNotesApi = (params) => request.get('/notes', { params })
export const getNoteApi = (id) => request.get(`/notes/${id}`)
export const addNoteApi = (data) => request.post('/notes', data)
export const updateNoteApi = (data) => request.put('/notes', data)
export const deleteNotesApi = (ids) => request.delete(`/notes?ids=${ids}`)
