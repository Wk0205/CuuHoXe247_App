/**
 * Wrapper bọc các controller async để tự động chuyển lỗi về Global Error Handler
 */
const asyncHandler = (fn) => (req, res, next) => {
  Promise.resolve(fn(req, res, next)).catch(next);
};

export default asyncHandler;
