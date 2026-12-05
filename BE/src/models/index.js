import sequelize from '../config/database.js';
import User from './user.model.js';
import RescuerProfile from './rescuerProfile.model.js';

User.hasOne(RescuerProfile, { foreignKey: 'user_id', as: 'rescuerProfile' });
RescuerProfile.belongsTo(User, { foreignKey: 'user_id', as: 'user' });

User.hasMany(RescuerProfile, { foreignKey: 'approved_by', as: 'approvedRescuers' });
RescuerProfile.belongsTo(User, { foreignKey: 'approved_by', as: 'approver' });

export {
  sequelize,
  User,
  RescuerProfile,
};
