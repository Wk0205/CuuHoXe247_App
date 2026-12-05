import AppError from '../utils/appError.js';

/**
 * Middleware validate dữ liệu đầu vào (body, query, params) bằng Joi schema
 * @param {object} schema - Joi schema object
 * @param {'body'|'query'|'params'} property - Nguồn dữ liệu cần validate
 */
const validate = (schema, property = 'body') => (req, res, next) => {
  const { error, value } = schema.validate(req[property], {
    abortEarly: false,
    stripUnknown: true,
    convert: true,
  });

  if (error) {
    const details = error.details.map((detail) => ({
      field: detail.path.join('.'),
      message: detail.message.replace(/"/g, ''),
    }));

    return next(
      new AppError(
        details[0]?.message || 'Dữ liệu đầu vào không hợp lệ.',
        400,
        'VALIDATION_ERROR',
        details
      )
    );
  }

  req[property] = value;
  return next();
};

export default validate;
