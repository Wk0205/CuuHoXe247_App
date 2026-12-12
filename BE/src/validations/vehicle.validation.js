import Joi from 'joi';

export const createVehicleSchema = Joi.object({
  vehicle_type_id: Joi.number().integer().positive().required(),
  license_plate: Joi.string().trim().min(4).max(30).required(),
  brand: Joi.string().trim().min(1).max(80).required(),
  model: Joi.string().trim().min(1).max(100).required(),
  color: Joi.string().trim().max(50).allow('', null),
  manufacture_year: Joi.number().integer().min(1980).max(2030).allow(null),
  is_default: Joi.boolean().default(false),
});

export const updateVehicleSchema = Joi.object({
  vehicle_type_id: Joi.number().integer().positive(),
  license_plate: Joi.string().trim().min(4).max(30),
  brand: Joi.string().trim().min(1).max(80),
  model: Joi.string().trim().min(1).max(100),
  color: Joi.string().trim().max(50).allow('', null),
  manufacture_year: Joi.number().integer().min(1980).max(2030).allow(null),
  is_default: Joi.boolean(),
});
