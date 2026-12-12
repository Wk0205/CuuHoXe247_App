import asyncHandler from '../utils/asyncHandler.js';
import { sendSuccess } from '../utils/apiResponse.js';
import * as vehicleService from '../services/vehicle.service.js';

export const getMyVehicles = asyncHandler(async (req, res) => {
  const vehicles = await vehicleService.getMyVehicles(req.user.id);
  return sendSuccess(res, {
    message: 'Lấy danh sách phương tiện thành công.',
    data: vehicles,
  });
});

export const createVehicle = asyncHandler(async (req, res) => {
  const vehicle = await vehicleService.createVehicle(req.user.id, req.body);
  return sendSuccess(res, {
    statusCode: 201,
    message: 'Thêm phương tiện mới thành công.',
    data: vehicle,
  });
});

export const updateVehicle = asyncHandler(async (req, res) => {
  const vehicle = await vehicleService.updateVehicle(req.user.id, req.params.id, req.body);
  return sendSuccess(res, {
    message: 'Cập nhật thông tin phương tiện thành công.',
    data: vehicle,
  });
});

export const deleteVehicle = asyncHandler(async (req, res) => {
  await vehicleService.deleteVehicle(req.user.id, req.params.id);
  return sendSuccess(res, {
    message: 'Xóa phương tiện thành công.',
  });
});
