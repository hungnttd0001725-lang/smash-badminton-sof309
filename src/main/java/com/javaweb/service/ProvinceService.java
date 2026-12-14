package com.javaweb.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.util.*;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Service quản lý địa giới hành chính Việt Nam theo cơ cấu chính thức có hiệu lực từ 01/07/2025:
 * - 34 Đơn vị hành chính cấp tỉnh (28 tỉnh + 6 thành phố trực thuộc Trung ương).
 * - 3.321 Đơn vị hành chính cấp xã (687 phường, 2.621 xã, 13 đặc khu).
 * - Riêng TP. Đà Nẵng mới: đúng 94 đơn vị cấp xã (23 phường, 70 xã, 1 đặc khu Hoàng Sa).
 * - Mô hình phân cấp chuẩn mới: Tỉnh/Thành phố -> Phường/Xã/Đặc khu -> Số nhà, tên đường chi tiết.
 * - Server-side validation chặt chẽ và bảo toàn 100% snapshot lịch sử có Quận/Huyện cũ.
 */
public class ProvinceService {
    private static final Logger LOGGER = Logger.getLogger(ProvinceService.class.getName());
    private static final ProvinceService INSTANCE = new ProvinceService();

    public static class Ward {
        private final String id;
        private final String name;

        public Ward(String id, String name) {
            this.id = id;
            this.name = name;
        }

        public String getId() { return id; }
        public String getName() { return name; }

        @Override
        public String toString() {
            return name;
        }
    }

    public static class Province {
        private final String id;
        private final String name;
        private final List<Ward> wards;
        private final Map<String, Ward> wardById = new HashMap<>();
        private final Map<String, Ward> wardByNameNormalized = new HashMap<>();

        public Province(String id, String name, List<Ward> wards) {
            this.id = id;
            this.name = name;
            this.wards = Collections.unmodifiableList(wards);
            for (Ward w : wards) {
                wardById.put(w.getId(), w);
                wardByNameNormalized.put(normalizeKey(w.getName()), w);
            }
        }

        public String getId() { return id; }
        public String getName() { return name; }
        public List<Ward> getWards() { return wards; }

        public Ward findWard(String identifier) {
            if (identifier == null) return null;
            String clean = identifier.trim();
            if (clean.isEmpty()) return null;

            if (wardById.containsKey(clean)) {
                return wardById.get(clean);
            }
            String norm = normalizeKey(clean);
            if (norm.isEmpty()) return null;

            if (wardByNameNormalized.containsKey(norm)) {
                return wardByNameNormalized.get(norm);
            }

            // Đối sánh chính xác với tên gốc đã chuẩn hóa
            for (Ward w : wards) {
                String wNorm = normalizeKey(w.getName());
                if (wNorm.equals(norm)) {
                    return w;
                }
            }
            return null;
        }

        @Override
        public String toString() {
            return name;
        }
    }

    private final List<Province> provincesList = new ArrayList<>();
    private final Map<String, Province> provinceById = new HashMap<>();
    private final Map<String, Province> provinceByNameNormalized = new HashMap<>();
    private String cachedAllProvincesJson = "[]";
    private final Map<String, String> cachedWardsJsonByProvince = new ConcurrentHashMap<>();

    public static ProvinceService getInstance() {
        return INSTANCE;
    }

    private ProvinceService() {
        loadAdministrativeData();
    }

    private synchronized void loadAdministrativeData() {
        String jsonContent = readDataFile();
        if (jsonContent == null || jsonContent.trim().isEmpty()) {
            LOGGER.log(Level.SEVERE, "Không thể đọc dữ liệu vietnam_administrative_units_2025.json!");
            return;
        }

        parseData(jsonContent);
    }

    private String readDataFile() {
        // 1. Thử đọc từ Classpath Resource
        try (InputStream is = getClass().getResourceAsStream("/data/vietnam_administrative_units_2025.json")) {
            if (is != null) {
                return readStreamToString(is);
            }
        } catch (Exception e) {
            LOGGER.log(Level.FINE, "Không tìm thấy trong classpath resource: " + e.getMessage());
        }

        // 2. Thử đọc từ relative file paths
        String[] potentialPaths = {
            "src/main/resources/data/vietnam_administrative_units_2025.json",
            "src/main/webapp/assets/data/vietnam-address-2025.json",
            "target/classes/data/vietnam_administrative_units_2025.json",
            "target/Java_web_mvc-1.0-SNAPSHOT/assets/data/vietnam-address-2025.json",
            "../src/main/resources/data/vietnam_administrative_units_2025.json"
        };

        for (String p : potentialPaths) {
            File f = new File(p);
            if (f.exists() && f.isFile()) {
                try (InputStream is = new FileInputStream(f)) {
                    return readStreamToString(is);
                } catch (Exception ignored) {}
            }
        }

        return null;
    }

    private String readStreamToString(InputStream is) throws Exception {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
            String line;
            while ((line = br.readLine()) != null) {
                sb.append(line).append("\n");
            }
        }
        return sb.toString();
    }

    private void parseData(String json) {
        provincesList.clear();
        provinceById.clear();
        provinceByNameNormalized.clear();
        cachedWardsJsonByProvince.clear();

        // Regex parsing: Trích xuất các province và wards
        // Từng province có dạng: {"id": "...", "name": "...", "wards": [...]}
        Pattern provPattern = Pattern.compile(
            "\\{\\s*\"id\":\\s*\"([^\"]+)\",\\s*\"name\":\\s*\"([^\"]+)\",\\s*\"wards\":\\s*\\[(.*?)\\]\\s*\\}",
            Pattern.DOTALL
        );
        Pattern wardPattern = Pattern.compile(
            "\\{\\s*\"id\":\\s*\"([^\"]+)\",\\s*\"name\":\\s*\"([^\"]+)\"\\s*\\}"
        );

        Matcher provMatcher = provPattern.matcher(json);
        while (provMatcher.find()) {
            String pId = provMatcher.group(1).trim();
            String pName = provMatcher.group(2).trim();
            String wardsBlock = provMatcher.group(3);

            List<Ward> wards = new ArrayList<>();
            Matcher wardMatcher = wardPattern.matcher(wardsBlock);
            while (wardMatcher.find()) {
                String wId = wardMatcher.group(1).trim();
                String wName = wardMatcher.group(2).trim();
                wards.add(new Ward(wId, wName));
            }

            Province province = new Province(pId, pName, wards);
            provincesList.add(province);
            provinceById.put(pId, province);
            provinceByNameNormalized.put(normalizeKey(pName), province);
        }

        // Tạo cache JSON cho toàn bộ tỉnh
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < provincesList.size(); i++) {
            Province p = provincesList.get(i);
            if (i > 0) sb.append(",");
            int numericCode = 0;
            try { numericCode = Integer.parseInt(p.getId()); } catch (Exception ignored) {}
            sb.append("{\"id\":\"").append(p.getId()).append("\",")
              .append("\"code\":").append(numericCode).append(",")
              .append("\"name\":\"").append(escapeJson(p.getName())).append("\",")
              .append("\"totalWards\":").append(p.getWards().size()).append("}");
        }
        sb.append("]");
        cachedAllProvincesJson = sb.toString();

        LOGGER.info(String.format("Đã nạp thành công %d Tỉnh/Thành phố và %d Xã/Phường/Đặc khu theo chuẩn 01/07/2025.",
                provincesList.size(), getTotalWards()));
    }

    public List<Province> getAllProvincesList() {
        return Collections.unmodifiableList(provincesList);
    }

    public String getAllProvinces() {
        return cachedAllProvincesJson;
    }

    public Province findProvince(String identifier) {
        if (identifier == null) return null;
        String clean = identifier.trim();
        if (clean.isEmpty()) return null;

        if (provinceById.containsKey(clean)) {
            return provinceById.get(clean);
        }
        // Thử zero-pad nếu là số (e.g. "1" -> "01")
        if (clean.matches("\\d{1}")) {
            String padded = "0" + clean;
            if (provinceById.containsKey(padded)) {
                return provinceById.get(padded);
            }
        }
        String norm = normalizeKey(clean);
        if (norm.isEmpty()) return null;

        if (provinceByNameNormalized.containsKey(norm)) {
            return provinceByNameNormalized.get(norm);
        }

        // Đối sánh chính xác với tên đầy đủ đã chuẩn hóa của các tỉnh
        for (Province p : provincesList) {
            String pNorm = normalizeKey(p.getName());
            if (pNorm.equals(norm)) {
                return p;
            }
        }
        return null;
    }

    public List<Ward> getWardsListByProvince(String provinceIdentifier) {
        Province p = findProvince(provinceIdentifier);
        return p != null ? p.getWards() : Collections.emptyList();
    }

    public String getWardsByProvince(String provinceIdentifier) {
        Province p = findProvince(provinceIdentifier);
        if (p == null) {
            return "[]";
        }

        return cachedWardsJsonByProvince.computeIfAbsent(p.getId(), id -> {
            StringBuilder sb = new StringBuilder("[");
            List<Ward> list = p.getWards();
            for (int i = 0; i < list.size(); i++) {
                Ward w = list.get(i);
                if (i > 0) sb.append(",");
                sb.append("{\"id\":\"").append(w.getId()).append("\",")
                  .append("\"name\":\"").append(escapeJson(w.getName())).append("\"}");
            }
            sb.append("]");
            return sb.toString();
        });
    }

    public String getWardsByProvince(int provinceCode) {
        String pId = provinceCode < 10 ? "0" + provinceCode : String.valueOf(provinceCode);
        return getWardsByProvince(pId);
    }

    /**
     * Backward compatibility cho mã cũ gọi districts.
     * Vì cấp Quận/Huyện không còn là cấp hành chính hiện hành sau 01/07/2025,
     * trả về mảng rỗng để không crash các controller cũ.
     */
    public String getDistrictsByProvince(int provinceCode) {
        return "{\"code\":" + provinceCode + ",\"districts\":[]}";
    }

    public String getWardsByDistrict(int districtCode) {
        return "{\"code\":" + districtCode + ",\"wards\":[]}";
    }

    /**
     * Kiểm tra Tỉnh/Thành phố có hợp lệ theo danh mục 34 đơn vị hành chính chuẩn hay không.
     */
    public boolean isValidProvince(String provinceName) {
        return findProvince(provinceName) != null;
    }

    /**
     * Kiểm tra Phường/Xã/Đặc khu có trực thuộc Tỉnh/Thành phố hợp lệ hay không.
     */
    public boolean isValidWard(String provinceName, String wardName) {
        Province p = findProvince(provinceName);
        if (p == null) return false;
        return p.findWard(wardName) != null;
    }

    /**
     * Chuẩn hóa địa chỉ hệ thống theo đúng quy chuẩn 2025:
     * "[Số nhà, tên đường], [Phường/Xã/Đặc khu], [Tỉnh/Thành phố]"
     */
    public String standardizeAddress(String street, String ward, String province) {
        StringBuilder sb = new StringBuilder();
        if (street != null && !street.trim().isEmpty()) {
            sb.append(street.trim());
        }

        if (ward != null && !ward.trim().isEmpty()) {
            Province p = findProvince(province);
            Ward w = p != null ? p.findWard(ward) : null;
            String wardDisplay = w != null ? w.getName() : ward.trim();
            if (sb.length() > 0) sb.append(", ");
            sb.append(wardDisplay);
        }

        if (province != null && !province.trim().isEmpty()) {
            Province p = findProvince(province);
            String provDisplay = p != null ? p.getName() : province.trim();
            if (sb.length() > 0) sb.append(", ");
            sb.append(provDisplay);
        }

        return sb.toString();
    }

    /**
     * Hỗ trợ địa chỉ lịch sử: Nếu bản ghi cũ có chứa Quận/Huyện, giữ nguyên chuỗi cũ.
     * Nếu nhập mới không có Quận/Huyện, tự động chuẩn hóa dạng 2 cấp.
     */
    public String formatAddressWithHistoricalSupport(String street, String ward, String district, String province) {
        if (district != null && !district.trim().isEmpty()) {
            StringBuilder sb = new StringBuilder();
            if (street != null && !street.trim().isEmpty()) sb.append(street.trim());
            if (ward != null && !ward.trim().isEmpty()) {
                if (sb.length() > 0) sb.append(", ");
                sb.append(ward.trim());
            }
            if (district != null && !district.trim().isEmpty()) {
                if (sb.length() > 0) sb.append(", ");
                sb.append(district.trim());
            }
            if (province != null && !province.trim().isEmpty()) {
                if (sb.length() > 0) sb.append(", ");
                sb.append(province.trim());
            }
            return sb.toString();
        }
        return standardizeAddress(street, ward, province);
    }

    public int getTotalProvinces() {
        return provincesList.size();
    }

    public int getTotalWards() {
        int count = 0;
        for (Province p : provincesList) {
            count += p.getWards().size();
        }
        return count;
    }

    public int getDaNangWardsCount() {
        Province dn = findProvince("48");
        return dn != null ? dn.getWards().size() : 0;
    }

    public static String normalizeKey(String input) {
        if (input == null) return "";
        String s = input.trim().toLowerCase();
        // Bỏ tiền tố hành chính phổ biến để đối sánh linh hoạt
        s = s.replaceAll("^(thành phố|tỉnh|phường|xã|đặc khu|thị trấn|quận|huyện|thị xã)\\s+", "");
        // Bỏ dấu tiếng Việt
        s = Normalizer.normalize(s, Normalizer.Form.NFD);
        s = s.replaceAll("\\p{M}", "");
        s = s.replaceAll("đ", "d");
        s = s.replaceAll("[^a-z0-9]", "");
        return s;
    }

    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }
}
