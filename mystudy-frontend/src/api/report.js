import request from '../utils/request'

export const getOverviewApi = () => request.get('/report/overview')
export const getNoteStatusDataApi = () => request.get('/report/noteStatusData')
export const getNoteSubjectDataApi = () => request.get('/report/noteSubjectData')
export const getNoteDifficultyDataApi = () => request.get('/report/noteDifficultyData')
export const getErrorCategoryDataApi = () => request.get('/report/errorCategoryData')
export const pageLogsApi = (params) => request.get('/logs/page', { params })
