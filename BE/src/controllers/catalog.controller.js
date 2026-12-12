import asyncHandler from '../utils/asyncHandler.js';
import { sendSuccess } from '../utils/apiResponse.js';
import * as catalogService from '../services/catalog.service.js';

// === Vehicle Types ===
export const listVehicleTypes = asyncHandler(async (req, res) => {
  const items = await catalogService.listVehicleTypes(req.query.only_active === 'true');
  return sendSuccess(res, {
    message: 'Lấy danh sách loại phương tiện thành công.',
    data: items,
  });
});

export const createVehicleType = asyncHandler(async (req, res) => {
  const item = await catalogService.createVehicleType(req.body);
  return sendSuccess(res, {
    statusCode: 201,
    message: 'Tạo loại phương tiện mới thành công.',
    data: item,
  });
});

export const updateVehicleType = asyncHandler(async (req, res) => {
  const item = await catalogService.updateVehicleType(req.params.id, req.body);
  return sendSuccess(res, {
    message: 'Cập nhật loại phương tiện thành công.',
    data: item,
  });
});

export const deleteVehicleType = asyncHandler(async (req, res) => {
  await catalogService.deleteVehicleType(req.params.id);
  return sendSuccess(res, {
    message: 'Xóa loại phương tiện thành công.',
  });
});

// === Incident Categories ===
export const listIncidentCategories = asyncHandler(async (req, res) => {
  const items = await catalogService.listIncidentCategories(req.query.only_active === 'true');
  return sendSuccess(res, {
    message: 'Lấy danh mục sự cố thành công.',
    data: items,
  });
});

export const createIncidentCategory = asyncHandler(async (req, res) => {
  const item = await catalogService.createIncidentCategory(req.body);
  return sendSuccess(res, {
    statusCode: 201,
    message: 'Tạo danh mục sự cố mới thành công.',
    data: item,
  });
});

export const updateIncidentCategory = asyncHandler(async (req, res) => {
  const item = await catalogService.updateIncidentCategory(req.params.id, req.body);
  return sendSuccess(res, {
    message: 'Cập nhật danh mục sự cố thành công.',
    data: item,
  });
});

export const deleteIncidentCategory = asyncHandler(async (req, res) => {
  await catalogService.deleteIncidentCategory(req.params.id);
  return sendSuccess(res, {
    message: 'Xóa danh mục sự cố thành công.',
  });
});

// === Service Pricings ===
export const listServicePricings = asyncHandler(async (req, res) => {
  const items = await catalogService.listServicePricings(req.query);
  return sendSuccess(res, {
    message: 'Lấy bảng giá dịch vụ thành công.',
    data: items,
  });
});

export const upsertServicePricing = asyncHandler(async (req, res) => {
  const item = await catalogService.upsertServicePricing(req.body);
  return sendSuccess(res, {
    message: 'Lưu cấu hình bảng giá dịch vụ thành công.',
    data: item,
  });
});

export const estimatePrice = asyncHandler(async (req, res) => {
  const estimate = await catalogService.estimatePrice(req.query);
  return sendSuccess(res, {
    message: 'Ước tính chi phí cứu hộ thành công.',
    data: estimate,
  });
});
