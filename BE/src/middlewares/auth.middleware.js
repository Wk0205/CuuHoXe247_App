import jwt from 'jsonwebtoken';
import appConfig from '../config/app.config.js';
import AppError from '../utils/appError.js';
import asyncHandler from '../utils/asyncHandler.js';
import { User } from '../models/index.js';

/**
 * Xác thực JWT Token và gán thông tin user vào req.user
 */
export const authenticate = asyncHandler(async (req, res, next) => {
  const authHeader = req.headers.authorization;
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    throw new AppError('Vui lòng đăng nhập để tiếp tục.', 401, 'UNAUTHORIZED');
  }

  const token = authHeader.split(' ')[1];
  let decoded;
  try {
    decoded = jwt.verify(token, appConfig.jwt.secret);
  } catch (error) {
    if (error.name === 'TokenExpiredError') {
      throw new AppError('Phiên đăng nhập đã hết hạn, vui lòng đăng nhập lại.', 401, 'TOKEN_EXPIRED');
    }
    throw new AppError('Token xác thực không hợp lệ.', 401, 'INVALID_TOKEN');
  }

  const user = await User.findByPk(decoded.id, {
    attributes: { exclude: ['password_hash'] },
  });

  if (!user) {
    throw new AppError('Tài khoản không tồn tại.', 401, 'USER_NOT_FOUND');
  }

  if (!user.is_active) {
    throw new AppError('Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên.', 403, 'ACCOUNT_LOCKED');
  }

  req.user = user;
  next();
});

/**
 * Kiểm tra phân quyền theo vai trò (RBAC)
 * @param  {...string} allowedRoles - Danh sách role được phép (CUSTOMER, RESCUER, ADMIN)
 */
export const authorize = (...allowedRoles) => (req, res, next) => {
  if (!req.user) {
    return next(new AppError('Chưa xác thực người dùng.', 401, 'UNAUTHORIZED'));
  }

  if (!allowedRoles.includes(req.user.role)) {
    return next(
      new AppError('Bạn không có quyền thực hiện chức năng này.', 403, 'FORBIDDEN')
    );
  }

  return next();
};
