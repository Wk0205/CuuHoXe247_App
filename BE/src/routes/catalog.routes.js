import { Router } from 'express';
import appConfig from '../config/app.config.js';
import * as catalogController from '../controllers/catalog.controller.js';
import { authenticate, authorize } from '../middlewares/auth.middleware.js';
import validate from '../middlewares/validate.middleware.js';
import {
  vehicleTypeSchema,
  incidentCategorySchema,
  servicePricingSchema,
  estimatePriceQuerySchema,
} from '../validations/catalog.validation.js';

const router = Router();

// === Vehicle Types ===
router.get('/vehicle-types', catalogController.listVehicleTypes);
router.post(
  '/vehicle-types',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  validate(vehicleTypeSchema),
  catalogController.createVehicleType
);
router.put(
  '/vehicle-types/:id',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  validate(vehicleTypeSchema),
  catalogController.updateVehicleType
);
router.delete(
  '/vehicle-types/:id',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  catalogController.deleteVehicleType
);

// === Incident Categories ===
router.get('/incident-categories', catalogController.listIncidentCategories);
router.post(
  '/incident-categories',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  validate(incidentCategorySchema),
  catalogController.createIncidentCategory
);
router.put(
  '/incident-categories/:id',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  validate(incidentCategorySchema),
  catalogController.updateIncidentCategory
);
router.delete(
  '/incident-categories/:id',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  catalogController.deleteIncidentCategory
);

// === Service Pricings & Estimation ===
router.get('/pricings', catalogController.listServicePricings);
router.post(
  '/pricings',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  validate(servicePricingSchema),
  catalogController.upsertServicePricing
);
router.get(
  '/estimate-price',
  validate(estimatePriceQuerySchema, 'query'),
  catalogController.estimatePrice
);

export default router;
