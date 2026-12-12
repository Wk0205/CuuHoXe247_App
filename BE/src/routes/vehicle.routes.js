import { Router } from 'express';
import appConfig from '../config/app.config.js';
import * as vehicleController from '../controllers/vehicle.controller.js';
import { authenticate, authorize } from '../middlewares/auth.middleware.js';
import validate from '../middlewares/validate.middleware.js';
import {
  createVehicleSchema,
  updateVehicleSchema,
} from '../validations/vehicle.validation.js';

const router = Router();

router.use(authenticate, authorize(appConfig.roles.CUSTOMER, appConfig.roles.ADMIN));

router.get('/', vehicleController.getMyVehicles);
router.post('/', validate(createVehicleSchema), vehicleController.createVehicle);
router.put('/:id', validate(updateVehicleSchema), vehicleController.updateVehicle);
router.delete('/:id', vehicleController.deleteVehicle);

export default router;
