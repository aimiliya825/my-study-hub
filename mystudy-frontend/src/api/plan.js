import request from '../utils/request'

export const pagePlansApi = (params) => request.get('/plans', { params })
export const listAllPlansApi = () => request.get('/plans/list')
export const getPlanApi = (id) => request.get(`/plans/${id}`)
export const addPlanApi = (data) => request.post('/plans', data)
export const updatePlanApi = (data) => request.put('/plans', data)
export const deletePlanApi = (id) => request.delete(`/plans/${id}`)
