import Joi from 'joi';
import appConfig from '../config/app.config.js';

export const registerSchema = Joi.object({
  full_name: Joi.string().trim().min(2).max(120).required().messages({
    'string.empty': 'Họ và tên không được để trống',
    'any.required': 'Vui lòng nhập họ và tên',
  }),
  phone: Joi.string()
    .trim()
    .pattern(/^(0|\+84)[0-9]{9,10}$/)
    .required()
    .messages({
      'string.pattern.base': 'Số điện thoại không đúng định dạng Việt Nam',
      'any.required': 'Vui lòng nhập số điện thoại',
    }),
  email: Joi.string().trim().email().allow('', null),
  password: Joi.string().min(6).max(64).required().messages({
    'string.min': 'Mật khẩu phải có ít nhất 6 ký tự',
    'any.required': 'Vui lòng nhập mật khẩu',
  }),
  role: Joi.string()
    .valid(appConfig.roles.CUSTOMER, appConfig.roles.RESCUER)
    .default(appConfig.roles.CUSTOMER),
  // Thông tin bổ sung nếu đăng ký làm Thợ cứu hộ / Gara
  garage_name: Joi.when('role', {
    is: appConfig.roles.RESCUER,
    then: Joi.string().trim().min(2).max(150).required(),
    otherwise: Joi.string().allow('', null),
  }),
  address: Joi.when('role', {
    is: appConfig.roles.RESCUER,
    then: Joi.string().trim().min(5).max(255).required(),
    otherwise: Joi.string().allow('', null),
  }),
  identity_card_number: Joi.when('role', {
    is: appConfig.roles.RESCUER,
    then: Joi.string().trim().min(9).max(30).required(),
    otherwise: Joi.string().allow('', null),
  }),
  business_license_number: Joi.string().trim().max(50).allow('', null),
  driver_license_number: Joi.string().trim().max(50).allow('', null),
  supported_vehicle_types: Joi.string().trim().max(255).default('MOTORCYCLE,CAR'),
  current_lat: Joi.number().min(-90).max(90).allow(null),
  current_lng: Joi.number().min(-180).max(180).allow(null),
});

export const loginSchema = Joi.object({
  identifier: Joi.string().trim().required().messages({
    'any.required': 'Vui lòng nhập số điện thoại hoặc email',
  }),
  password: Joi.string().required().messages({
    'any.required': 'Vui lòng nhập mật khẩu',
  }),
  fcm_token: Joi.string().max(500).allow('', null),
});

export const changePasswordSchema = Joi.object({
  current_password: Joi.string().required(),
  new_password: Joi.string().min(6).max(64).required(),
});
