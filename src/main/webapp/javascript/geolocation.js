/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: GEOLOCATION
 * File: geolocation.js
 * Định vị vị trí người dùng (HTML5 Geolocation) và tìm Showroom gần nhất.
 * ==============================================================================
 */

class GeoLocationService {
    constructor() {
        this.userCoords = null;
    }

    /**
     * Yêu cầu quyền định vị từ trình duyệt
     * @returns {Promise<{lat: number, lng: number}>}
     */
    async getCurrentPosition() {
        return new Promise((resolve, reject) => {
            if (!navigator.geolocation) {
                reject(new Error('Trình duyệt không hỗ trợ Geolocation API.'));
                return;
            }

            navigator.geolocation.getCurrentPosition(
                (pos) => {
                    this.userCoords = {
                        lat: pos.coords.latitude,
                        lng: pos.coords.longitude
                    };
                    if (window.SmashStorage) {
                        window.SmashStorage.set(window.STORAGE_KEYS.LAST_LOCATION, this.userCoords);
                    }
                    if (window.SmashEvents) {
                        window.SmashEvents.emit(window.SYSTEM_EVENTS.LOCATION_FOUND, this.userCoords);
                    }
                    resolve(this.userCoords);
                },
                (err) => {
                    reject(err);
                },
                { enableHighAccuracy: true, timeout: 8000, maximumAge: 60000 }
            );
        });
    }

    /**
     * Công thức Haversine tính khoảng cách giữa 2 tọa độ GPS (km)
     */
    calculateDistance(lat1, lon1, lat2, lon2) {
        const R = 6371; // Bán kính Trái Đất (km)
        const dLat = (lat2 - lat1) * Math.PI / 180;
        const dLon = (lon2 - lon1) * Math.PI / 180;
        const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                  Math.cos(lat1 * Math.PI / 180) * Math.cos(lat2 * Math.PI / 180) *
                  Math.sin(dLon / 2) * Math.sin(dLon / 2);
        const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return Math.round((R * c) * 10) / 10;
    }

    /**
     * Tìm Showroom gần vị trí hiện tại nhất
     */
    findNearestShowroom(userLat, userLng) {
        const showrooms = window.SHOWROOMS || [];
        if (!showrooms.length) return null;

        let nearest = null;
        let minDistance = Infinity;

        showrooms.forEach(sr => {
            const dist = this.calculateDistance(userLat, userLng, sr.lat, sr.lng);
            if (dist < minDistance) {
                minDistance = dist;
                nearest = { ...sr, distanceKm: dist };
            }
        });

        return nearest;
    }

    /**
     * Tự động tìm showroom gần nhất và hiển thị Toast thông báo
     */
    async locateAndNotify() {
        try {
            const coords = await this.getCurrentPosition();
            const nearest = this.findNearestShowroom(coords.lat, coords.lng);
            if (nearest && window.SmashRenderer) {
                window.SmashRenderer.showToast({
                    title: 'Định vị Showroom gần bạn',
                    message: `Cửa hàng gần nhất: <strong>${nearest.name}</strong> (cách khoảng ${nearest.distanceKm} km).`,
                    type: 'info',
                    duration: 4500
                });
            }
        } catch (e) {
            console.log('[GeoLocation] Không thể lấy tọa độ GPS tự động.');
        }
    }
}

if (typeof window !== 'undefined') {
    window.SmashGeo = new GeoLocationService();
}
