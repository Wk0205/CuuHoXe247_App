import Joi from 'joi';

export const updateProfileSchema = Joi.object({
  full_name: Joi.string().trim().min(2).max(120),
  email: Joi.string().trim().email().allow('', null),
  avatar_url: Joi.string().uri().max(500).allow('', null),
  fcm_token: Joi.string().max(500).allow('', null),
});

export const updateUserStatusSchema = Joi.object({
  is_active: Joi.boolean().required(),
});
