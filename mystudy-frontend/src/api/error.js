import request from '../utils/request'

export const pageErrorsApi = (params) => request.get('/errors', { params })
export const getErrorApi = (id) => request.get(`/errors/${id}`)
export const addErrorApi = (data) => request.post('/errors', data)
export const updateErrorApi = (data) => request.put('/errors', data)
export const deleteErrorsApi = (ids) => request.delete(`/errors?ids=${ids}`)
export const reviewErrorApi = (id, score = 10) => request.put(`/errors/review/${id}/${score}`)
