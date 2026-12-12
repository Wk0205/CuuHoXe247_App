import asyncHandler from '../utils/asyncHandler.js';
import { sendSuccess } from '../utils/apiResponse.js';
import * as userService from '../services/user.service.js';

export const updateProfile = asyncHandler(async (req, res) => {
  const updated = await userService.updateProfile(req.user.id, req.body);
  return sendSuccess(res, {
    message: 'Cập nhật hồ sơ cá nhân thành công.',
    data: updated,
  });
});

export const listUsers = asyncHandler(async (req, res) => {
  const { items, meta } = await userService.listUsers(req.query);
  return sendSuccess(res, {
    message: 'Lấy danh sách người dùng thành công.',
    data: items,
    meta,
  });
});

export const getUserById = asyncHandler(async (req, res) => {
  const user = await userService.getUserById(req.params.id);
  return sendSuccess(res, {
    message: 'Lấy chi tiết người dùng thành công.',
    data: user,
  });
});

export const toggleUserStatus = asyncHandler(async (req, res) => {
  const user = await userService.toggleUserStatus(req.params.id, req.body.is_active, req.user.id);
  return sendSuccess(res, {
    message: req.body.is_active ? 'Đã mở khóa tài khoản thành công.' : 'Đã khóa tài khoản thành công.',
    data: user,
  });
});
