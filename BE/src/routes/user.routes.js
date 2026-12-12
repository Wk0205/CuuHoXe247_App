import { Router } from 'express';
import appConfig from '../config/app.config.js';
import * as userController from '../controllers/user.controller.js';
import { authenticate, authorize } from '../middlewares/auth.middleware.js';
import validate from '../middlewares/validate.middleware.js';
import {
  updateProfileSchema,
  updateUserStatusSchema,
} from '../validations/user.validation.js';

const router = Router();

router.patch(
  '/me',
  authenticate,
  validate(updateProfileSchema),
  userController.updateProfile
);

// Admin routes
router.get('/', authenticate, authorize(appConfig.roles.ADMIN), userController.listUsers);
router.get('/:id', authenticate, authorize(appConfig.roles.ADMIN), userController.getUserById);
router.patch(
  '/:id/status',
  authenticate,
  authorize(appConfig.roles.ADMIN),
  validate(updateUserStatusSchema),
  userController.toggleUserStatus
);

export default router;
