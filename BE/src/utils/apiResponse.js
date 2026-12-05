/**
 * Chuẩn hóa format JSON trả về cho toàn bộ RESTful API
 */
export const sendSuccess = (res, { statusCode = 200, message = 'Thành công', data = null, meta = null } = {}) => {
  const payload = {
    success: true,
    message,
    data,
  };

  if (meta) {
    payload.meta = meta;
  }

  return res.status(statusCode).json(payload);
};

export const sendError = (res, { statusCode = 500, message = 'Lỗi hệ thống', errorCode = 'INTERNAL_SERVER_ERROR', errors = null } = {}) => {
  const payload = {
    success: false,
    message,
    errorCode,
  };

  if (errors) {
    payload.errors = errors;
  }

  return res.status(statusCode).json(payload);
};
