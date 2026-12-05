/**
 * Tính khoảng cách theo công thức Haversine giữa 2 tọa độ GPS (đơn vị: km)
 */
export const calculateDistanceKm = (lat1, lng1, lat2, lng2) => {
  if (
    lat1 === null || lat1 === undefined ||
    lng1 === null || lng1 === undefined ||
    lat2 === null || lat2 === undefined ||
    lng2 === null || lng2 === undefined
  ) {
    return null;
  }

  const toRad = (deg) => (deg * Math.PI) / 180;
  const R = 6371; // Bán kính Trái Đất (km)

  const dLat = toRad(Number(lat2) - Number(lat1));
  const dLng = toRad(Number(lng2) - Number(lng1));

  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(toRad(Number(lat1))) *
      Math.cos(toRad(Number(lat2))) *
      Math.sin(dLng / 2) *
      Math.sin(dLng / 2);

  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return Number((R * c).toFixed(2));
};

/**
 * Ước tính thời gian đến nơi (ETA - phút) dựa trên khoảng cách km và tốc độ trung bình trong đô thị
 */
export const estimateEtaMinutes = (distanceKm, avgSpeedKmh = 30) => {
  if (distanceKm === null || distanceKm === undefined) return 15;
  const minutes = Math.ceil((distanceKm / avgSpeedKmh) * 60) + 3;
  return Math.max(5, minutes);
};
