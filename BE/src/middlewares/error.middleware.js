import appConfig from '../config/app.config.js';
import { sendError } from '../utils/apiResponse.js';

/**
 * Middleware xử lý route không tồn tại (404)
 */
export const notFoundHandler = (req, res) => {
  return sendError(res, {
    statusCode: 404,
    message: `Không tìm thấy đường dẫn ${req.method} ${req.originalUrl}`,
    errorCode: 'ROUTE_NOT_FOUND',
  });
};

/**
 * Global Error Handler gom toàn bộ lỗi (AppError, Sequelize, JWT, Multer...)
 */
// eslint-disable-next-line no-unused-vars
export const errorHandler = (err, req, res, next) => {
  let statusCode = err.statusCode || 500;
  let message = err.message || 'Đã xảy ra lỗi hệ thống, vui lòng thử lại sau.';
  let errorCode = err.errorCode || 'INTERNAL_SERVER_ERROR';
  let errors = err.errors || null;

  // Lỗi Sequelize Validation
  if (err.name === 'SequelizeValidationError') {
    statusCode = 400;
    errorCode = 'VALIDATION_ERROR';
    message = 'Dữ liệu đầu vào không hợp lệ.';
    errors = err.errors.map((e) => ({ field: e.path, message: e.message }));
  }

  // Lỗi Sequelize Unique Constraint
  if (err.name === 'SequelizeUniqueConstraintError') {
    statusCode = 409;
    errorCode = 'DUPLICATE_ENTRY';
    const field = err.errors?.[0]?.path || 'dữ liệu';
    message = `Giá trị của trường ${field} đã tồn tại trong hệ thống.`;
  }

  // Lỗi Sequelize Foreign Key
  if (err.name === 'SequelizeForeignKeyConstraintError') {
    statusCode = 400;
    errorCode = 'FOREIGN_KEY_CONSTRAINT';
    message = 'Dữ liệu tham chiếu không hợp lệ hoặc đang được sử dụng.';
  }

  // Lỗi Multer Upload
  if (err.name === 'MulterError') {
    statusCode = 400;
    errorCode = 'FILE_UPLOAD_ERROR';
    message = err.code === 'LIMIT_FILE_SIZE'
      ? 'Kích thước tệp tin vượt quá giới hạn cho phép (tối đa 20MB).'
      : `Lỗi tải lên tệp tin: ${err.message}`;
  }

  // Lỗi JSON Syntax trong body
  if (err instanceof SyntaxError && err.status === 400 && 'body' in err) {
    statusCode = 400;
    errorCode = 'INVALID_JSON';
    message = 'Định dạng JSON gửi lên không hợp lệ.';
  }

  if (appConfig.env === 'development') {
    console.error('❌ [ERROR]:', err);
  }

  return sendError(res, {
    statusCode,
    message,
    errorCode,
    errors,
  });
};
