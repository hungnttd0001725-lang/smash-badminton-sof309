/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: NETWORK GUARDIAN
 * File: network-guardian.js
 * Giám sát trạng thái kết nối mạng (Online/Offline), lưu hàng đợi tác vụ khi rớt mạng
 * và tự động phát cảnh báo Toast tương tác theo thời gian thực (WEB1044 Bài 6 & 8).
 * ==============================================================================
 */

class NetworkGuardian {
    constructor() {
        this.isOnline = (typeof navigator !== 'undefined' && typeof navigator.onLine === 'boolean') ? navigator.onLine : true;
        this.offlineQueue = [];
        this.storageKey = 'smash_offline_task_queue';
        this.init();
    }

    init() {
        if (typeof window === 'undefined') return;
        this.loadQueueFromStorage();
        this.bindNetworkEvents();
    }

    bindNetworkEvents() {
        window.addEventListener('online', () => {
            this.isOnline = true;
            this.handleOnlineRestoration();
        });

        window.addEventListener('offline', () => {
            this.isOnline = false;
            this.handleOfflineDisconnection();
        });
    }

    handleOfflineDisconnection() {
        if (window.BadmintonToast) {
            window.BadmintonToast.warning(
                'Mất kết nối Internet! Hệ thống chuyển sang chế độ Offline an toàn. Mọi thao tác giỏ hàng sẽ được lưu tạm.',
                'MẠNG GIÁN ĐOẠN'
            );
        }
    }

    async handleOnlineRestoration() {
        if (window.BadmintonToast) {
            window.BadmintonToast.success(
                'Đã khôi phục kết nối Internet! Đang tự động đồng bộ lại dữ liệu...',
                'MẠNG HOẠT ĐỘNG'
            );
        }
        await this.flushQueue();
    }

    enqueueTask(task) {
        if (!task || !task.endpoint) return;
        this.offlineQueue.push({
            ...task,
            timestamp: Date.now()
        });
        this.saveQueueToStorage();
    }

    async flushQueue() {
        if (this.offlineQueue.length === 0) return;

        const tasksToRun = [...this.offlineQueue];
        this.offlineQueue = [];
        this.saveQueueToStorage();

        for (const task of tasksToRun) {
            try {
                await fetch(task.endpoint, {
                    method: task.method || 'POST',
                    headers: task.headers || { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: task.body
                });
            } catch (err) {
                if (typeof window !== 'undefined' && window.ErrorHandler) {
                    window.ErrorHandler.handle(err, 'NetworkGuardianFlush');
                }
            }
        }
    }

    loadQueueFromStorage() {
        try {
            if (typeof localStorage !== 'undefined') {
                const raw = localStorage.getItem(this.storageKey);
                if (raw) {
                    const parsed = JSON.parse(raw);
                    if (Array.isArray(parsed)) this.offlineQueue = parsed;
                }
            }
        } catch (e) {
            console.warn('[NetworkGuardian] Không thể tải hàng đợi từ localStorage:', e.message);
            this.offlineQueue = [];
        }
    }

    saveQueueToStorage() {
        try {
            if (typeof localStorage !== 'undefined') {
                localStorage.setItem(this.storageKey, JSON.stringify(this.offlineQueue));
            }
        } catch (e) {
            console.warn('[NetworkGuardian] Không thể lưu hàng đợi vào localStorage:', e.message);
        }
    }
}

if (typeof window !== 'undefined') {
    if (!window.SmashNetworkGuardian) {
        const guardian = new NetworkGuardian();
        window.NetworkGuardian = guardian;
        window.SmashNetworkGuardian = guardian;
    }
}

if (typeof module !== 'undefined' && module.exports) {
    NetworkGuardian.NetworkGuardian = NetworkGuardian;
    NetworkGuardian.default = NetworkGuardian;
    module.exports = NetworkGuardian;
}
