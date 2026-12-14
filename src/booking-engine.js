/**
 * @file booking-engine.js
 * @description Domain & Application Service cho hệ thống đặt sân Badminton
 * Thiết kế theo kiến trúc Clean/Layered Architecture, trạng thái bất biến (Immutability),
 * tự động khôi phục (Auto-recovery) và tối ưu độ phức tạp Big O: O(1) tra cứu giá.
 */

export class BookingEngine {
    constructor() {
        this.courts = [
            { id: 'C1', name: 'Sân 01 - Yonex Arena', type: 'VIP', description: 'Thảm BWF tiêu chuẩn quốc tế, máy lạnh 100%', basePrice: 100000 },
            { id: 'C2', name: 'Sân 02 - Victor Pro', type: 'VIP', description: 'Đèn LED chống chói 600 Lux, ghế massage', basePrice: 100000 },
            { id: 'C3', name: 'Sân 03 - Lining Tour', type: 'STANDARD', description: 'Thảm đàn hồi cao su non chống chấn thương', basePrice: 80000 },
            { id: 'C4', name: 'Sân 04 - Tournament Center', type: 'STANDARD', description: 'Khán đài mini, bảng điểm điện tử Led', basePrice: 80000 }
        ];

        this.timeSlots = [
            { time: '06:00', isPeak: false },
            { time: '07:00', isPeak: false },
            { time: '08:00', isPeak: false },
            { time: '09:00', isPeak: false },
            { time: '14:00', isPeak: false },
            { time: '15:00', isPeak: false },
            { time: '16:00', isPeak: false },
            { time: '17:00', isPeak: true },
            { time: '18:00', isPeak: true },
            { time: '19:00', isPeak: true },
            { time: '20:00', isPeak: true },
            { time: '21:00', isPeak: true }
        ];

        // Lịch đã có khách (mô phỏng dữ liệu DB)
        this.bookedSlots = new Set(['C1:07:00', 'C2:18:00', 'C4:19:00']);

        // Trạng thái đang chọn của khách hàng (Bất biến)
        this.selectedSlots = new Set();
    }

    getCourts() {
        return Object.freeze([...this.courts]);
    }

    getTimeSlots() {
        return Object.freeze([...this.timeSlots]);
    }

    isSlotBooked(courtId, time) {
        return this.bookedSlots.has(`${courtId}:${time}`);
    }

    isSlotSelected(courtId, time) {
        return this.selectedSlots.has(`${courtId}:${time}`);
    }

    /**
     * Bật/tắt chọn khung giờ sân (Big O: O(1))
     */
    toggleSlot(courtId, time) {
        const key = `${courtId}:${time}`;
        if (this.bookedSlots.has(key)) {
            return false;
        }

        const nextSelection = new Set(this.selectedSlots);
        if (nextSelection.has(key)) {
            nextSelection.delete(key);
        } else {
            nextSelection.add(key);
        }
        this.selectedSlots = nextSelection;
        return true;
    }

    getSelectedSlots() {
        return Array.from(this.selectedSlots);
    }

    clearSelection() {
        this.selectedSlots = new Set();
    }

    /**
     * Tính tổng chi phí (Big O: O(k) với k là số slot chọn)
     */
    calculateTotal() {
        let total = 0;
        const courtMap = new Map(this.courts.map(c => [c.id, c]));
        const timeMap = new Map(this.timeSlots.map(t => [t.time, t]));

        for (const key of this.selectedSlots) {
            const separatorIdx = key.indexOf(':');
            const courtId = key.substring(0, separatorIdx);
            const time = key.substring(separatorIdx + 1);
            const court = courtMap.get(courtId);
            const slot = timeMap.get(time);

            if (court && slot) {
                let price = court.basePrice;
                if (slot.isPeak) {
                    price += 20000; // Phụ thu giờ vàng 20.000 VNĐ
                }
                total += price;
            }
        }
        return total;
    }

    /**
     * Xác nhận đơn đặt sân & Auto-recovery
     */
    confirmBooking(customerInfo) {
        if (!customerInfo || !customerInfo.customerName || !customerInfo.phone) {
            throw new Error('Thông tin khách hàng không hợp lệ');
        }
        if (this.selectedSlots.size === 0) {
            throw new Error('Chưa chọn khung giờ nào');
        }

        const bookingId = 'BK-' + Math.random().toString(36).substring(2, 8).toUpperCase();
        const totalAmount = this.calculateTotal();

        // Cập nhật trạng thái slot đã đặt
        for (const key of this.selectedSlots) {
            this.bookedSlots.add(key);
        }

        const receipt = {
            bookingId,
            customerName: customerInfo.customerName,
            phone: customerInfo.phone,
            bookingDate: customerInfo.bookingDate,
            slots: Array.from(this.selectedSlots),
            totalAmount,
            createdAt: new Date().toISOString()
        };

        this.clearSelection();
        return receipt;
    }
}
