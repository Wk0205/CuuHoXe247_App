import Joi from 'joi';

export const vehicleTypeSchema = Joi.object({
  code: Joi.string().trim().uppercase().min(2).max(50).required(),
  name: Joi.string().trim().min(2).max(100).required(),
  description: Joi.string().trim().max(255).allow('', null),
  icon_url: Joi.string().max(500).allow('', null),
  is_active: Joi.boolean().default(true),
});

export const incidentCategorySchema = Joi.object({
  code: Joi.string().trim().uppercase().min(2).max(50).required(),
  name: Joi.string().trim().min(2).max(120).required(),
  description: Joi.string().trim().max(255).allow('', null),
  icon_url: Joi.string().max(500).allow('', null),
  is_active: Joi.boolean().default(true),
});

export const servicePricingSchema = Joi.object({
  vehicle_type_id: Joi.number().integer().positive().required(),
  incident_category_id: Joi.number().integer().positive().required(),
  base_price: Joi.number().min(0).required(),
  price_per_km: Joi.number().min(0).required(),
  night_surcharge: Joi.number().min(0).default(0),
  estimated_duration_min: Joi.number().integer().min(5).max(300).default(30),
  is_active: Joi.boolean().default(true),
});

export const estimatePriceQuerySchema = Joi.object({
  vehicle_type_id: Joi.number().integer().positive().required(),
  incident_category_id: Joi.number().integer().positive().required(),
  distance_km: Joi.number().min(0).max(200).default(3),
  is_night: Joi.boolean().default(false),
});
