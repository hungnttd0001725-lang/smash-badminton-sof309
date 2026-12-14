package com.javaweb.service;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Kho lưu trữ 100 mô tả kỹ thuật thực chiến (3 câu chuẩn quốc tế) cho từng sản phẩm vợt cầu lông
 * thuộc CSDL BadmintonShop. Đồng bộ trực tiếp với cột SAN_PHAM.DacTinhThucChien.
 */
public final class ProductCombatDescriptionsData {

    private static final Map<String, String> DATA = new LinkedHashMap<>(120);

    static {
        // 1. Apacs Z Ziggler
        DATA.put("Apacs Z Ziggler",
            "Khung vợt vát cạnh Compact Quad Voltaic siêu mỏng kết hợp sợi Carbon Toray 40T Nhật Bản giúp gia tăng gia tốc vung vợt chớp nhoáng. " +
            "Thiết kế nặng đầu chuyên biệt cho lối đánh tấn công dồn dập, bộc phát uy lực đập cầu smash búa bổ khiến đối thủ không kịp trở tay. " +
            "Thân vợt trợ lực tối ưu với khả năng chịu cân lên tới 38 lbs, đem lại cảm giác đầm tay và độ phản hồi nhạy bén trong mọi pha cầu.");

        // 2. Li-Ning Aeronaut 9000C
        DATA.put("Li-Ning Aeronaut 9000C",
            "Công nghệ rãnh thoát khí Aeronaut độc quyền xẻ dọc khung vợt giúp triệt tiêu sức cản gió và duy trì tốc độ vung vợt mượt mà đỉnh cao. " +
            "Thân vợt có độ cứng trung bình trợ lực hoàn hảo cho những pha gài cầu tinh tế, phản tạt đôi công chớp nhoáng và đập cầu gập cổ tay hiểm hóc. " +
            "Hệ thống sợi carbon cấp độ quân sự cùng công nghệ hấp thụ xung chấn Wing Stabilizer mang lại cảm giác cầu chân thật và tiếng nổ đanh giòn mê hoặc.");

        // 3. Victor Auraspeed 90K II
        DATA.put("Victor Auraspeed 90K II",
            "Tích hợp cấu trúc khung vát Dynamic-Sword và công nghệ Nano Fortify TR+ cho khả năng tái tạo lực đánh thần tốc sau mỗi cú đánh. " +
            "Cây vợt là vũ khí tối thượng cho các tay vợt ưa chuộng lối đánh đánh chặn trên lưới, tì đè phản tạt và bọc lót khu vực cuối sân linh hoạt. " +
            "Trục vợt WES 2.0 đàn hồi vượt trội giúp giải phóng năng lượng smash nhanh như chớp và duy trì độ ổn định tuyệt đối suốt trận đấu.");

        // 4. Apacs Lethal 10
        DATA.put("Apacs Lethal 10",
            "Thiết kế khung Isometric tăng cường diện tích điểm ngọt tối đa kết hợp chất liệu Carbon Graphite chịu va đập cực tốt. " +
            "Phù hợp hoàn hảo cho người chơi phong trào ưa chuộng lối đánh tấn công mạnh mẽ với những cú phông cầu cuối sân thanh thoát và đập cầu đầm tay. " +
            "Độ cứng thân vợt vừa phải trợ lực êm ái, giảm thiểu tối đa áp lực lên khớp cổ tay và hỗ trợ mức căng cước an toàn lên đến 30 lbs.");

        // 5. Apacs EdgeSaber 10
        DATA.put("Apacs EdgeSaber 10",
            "Sở hữu khung vợt cân bằng công thủ toàn diện với công nghệ Slim Frame khí động học giúp tăng tốc độ xử lý cầu trong cự ly hẹp. " +
            "Cây vợt đem đến khả năng điều cầu chính xác tuyệt đối, hỗ trợ xoay chuyển linh hoạt giữa các pha bỏ nhỏ tinh tế và phòng thủ phản tạt thoát cầu. " +
            "Khung carbon dẻo dai chống rung chấn hiệu quả, mang lại độ bền cơ học ấn tượng cùng trải nghiệm cầm nắm thoải mái suốt thời gian thi đấu.");

        // 6. Mizuno Fortius 10 Quick
        DATA.put("Mizuno Fortius 10 Quick",
            "Thiết kế khung Torque Technology T8 hạn chế tối đa độ xoắn vặn và nâng cao độ chuẩn xác tới từng milimet trong quỹ đạo bay của quả cầu. " +
            "Độ cân bằng hoàn hảo giúp lông thủ chuyển đổi trạng thái từ phòng thủ sang tấn công phản công một cách chớp nhoáng và thanh thoát. " +
            "Vật liệu than chì cao cấp đến từ Nhật Bản triệt tiêu xung lực thừa, mang lại cảm giác êm tay và bảo vệ cổ tay an toàn tối đa.");

        // 7. Victor Auraspeed 100X
        DATA.put("Victor Auraspeed 100X",
            "Cấu trúc khung kết hợp công nghệ SRS và chất liệu Pyrofil siêu nhẹ mang lại tốc độ vung vợt phi thường cùng khả năng hồi phục khung thần tốc. " +
            "Được thiết kế tối ưu cho lối đánh đôi tốc độ cao với các pha phản tạt bắt lưới nhạy bén và phòng thủ cài cầu sâu cuối sân cực kỳ chuẩn xác. " +
            "Trục vợt chống rung Anti-Torsion System đem đến cảm giác cầu đầm chắc, triệt tiêu phản lực rung lắc khi tiếp xúc cầu uy lực.");

        // 8. Mizuno Caliber AF
        DATA.put("Mizuno Caliber AF",
            "Khung vợt hình lục giác khí động học Aero Hexagram tối ưu hóa tốc độ xé gió, gia tăng sức mạnh bộc phát cho từng pha vung vợt. " +
            "Thân vợt cứng cáp hỗ trợ người chơi có lực cổ tay tốt phát huy tối đa các cú đập cầu chéo sân cắm vạch và cắt cầu hiểm hóc. " +
            "Công nghệ Nano PEF siêu bền gia cố độ cứng vững cho khung, giúp vợt chịu được mức căng cao và giữ vững quỹ đạo cầu ổn định.");

        // 9. Apacs Vanguard 11
        DATA.put("Apacs Vanguard 11",
            "Khung vợt chế tác từ Carbon Nano cao cấp kết hợp đũa vợt dẻo trợ lực vượt trội cho những pha phông cầu nhẹ nhàng không tốn sức. " +
            "Lối chơi công thủ linh hoạt, rất thích hợp cho người mới bắt đầu và người chơi phong trào cần cây vợt dễ thuần và hỗ trợ cổ tay tối đa. " +
            "Độ bền bỉ trứ danh của dòng Vanguard giúp bạn an tâm thi đấu cọ xát với mức căng cước linh hoạt từ 24 đến 28 lbs.");

        // 10. Victor Auraspeed 70K
        DATA.put("Victor Auraspeed 70K",
            "Ứng dụng công nghệ Sword Frame tăng cường sức mạnh cắt gió và gia tốc vung vợt trong các pha đôi công áp đảo tốc độ cao. " +
            "Cây vợt hỗ trợ đắc lực cho những pha bắt lưới nhanh như chớp và phản tạt sắc bén, đẩy đối phương vào thế bị động phòng thủ. " +
            "Độ cứng đũa vợt cao tạo cảm giác chạm cầu đanh chắc và đường cầu đi cắm, thỏa mãn đam mê thi đấu bán chuyên đỉnh cao.");

        // 11. Apacs Commander 80
        DATA.put("Apacs Commander 80",
            "Thiết kế khung gia cường chịu lực Armor High Speed Frame cho phép thực hiện những cú vung vợt nhanh với độ ổn định khung cực cao. " +
            "Thân vợt siêu cứng kết hợp điểm cân bằng đầm đầu kiến tạo nên những cú smash uy lực sấm sét xé tan hàng phòng ngự đối phương. " +
            "Vật liệu Graphite 30T chịu lực va đập vượt trội, chịu mức căng khủng lên tới 35 lbs cho âm thanh tiếng nổ cầu giòn tan vang dội.");

        // 12. Yonex Astrox 100 ZZ
        DATA.put("Yonex Astrox 100 ZZ",
            "Sử dụng vật liệu Namd tiên tiến nhất cùng thiết kế đũa Hyper Slim Shaft siêu mảnh giảm thiểu tối đa sức cản không khí khi vung vợt. " +
            "Hệ thống phân bổ trọng lượng đối trọng Rotational Generator System độc quyền tối đa hóa năng lượng cho những cú đập cầu dốc thẳng đầy hủy diệt. " +
            "Khung vợt Isometric mở rộng vùng điểm ngọt kết hợp khả năng kiểm soát cầu tinh vi, xứng danh cây vợt huyền thoại của các nhà vô địch thế giới.");

        // 13. Li-Ning Axforce 80
        DATA.put("Li-Ning Axforce 80",
            "Ứng dụng sợi carbon cấp độ quân sự TB Nano siêu bền cùng công nghệ trục vợt UHB Shaft tối ưu hóa điểm uốn trợ lực mạnh mẽ. " +
            "Dành riêng cho các lông thủ theo đuổi phong cách tấn công áp đảo toàn diện với những cú smash uy lực và phông cầu đầm tay. " +
            "Đầu vợt đầm kết hợp công nghệ triệt tiêu chấn động Wing Stabilizer mang lại cảm giác vung vợt dứt khoát và tiếng nổ cầu đanh thép.");

        // 14. Victor Jetspeed S12 II
        DATA.put("Victor Jetspeed S12 II",
            "Phiên bản nâng cấp huyền thoại tích hợp công nghệ Nano Fortify TR+ và cấu trúc đũa vợt Pyrofil tăng cường độ đàn hồi vượt trội. " +
            "Khả năng xoay chuyển nhịp nhàng giữa tấn công và phòng thủ, bộc phát tốc độ phản tạt nhanh như cắt tại khu vực giữa sân. " +
            "Khung vợt Aero-Sword giảm sức cản không khí tối đa, tạo nên cảm giác tiếp xúc cầu mượt mà, thanh thoát và vô cùng chính xác.");

        // 15. Yonex Nanoflare 800 Pro
        DATA.put("Yonex Nanoflare 800 Pro",
            "Thiết kế khung Wide Profile Frame kết hợp công nghệ Sonic Flare System cho tốc độ ra vợt nhanh nhất trong lịch sử các dòng vợt Yonex. " +
            "Cực kỳ phù hợp cho người chơi chuyên nghiệp yêu thích lối đánh tì đè phản tạt, bắt lưới thần tốc và phản công chớp nhoáng. " +
            "Vật liệu M40X và Super HMG thế hệ mới mang lại độ nảy cầu đàn hồi phi thường cùng cảm giác chạm cầu sắc bén, chuẩn xác.");

        // 16. Victor DriveX 9X
        DATA.put("Victor DriveX 9X",
            "Khung vợt hình hộp Dynamic-Hex kết hợp vật liệu Spiral Carbon đan chéo mang lại độ đầm chắc và kiểm soát nhịp độ trận đấu hoàn hảo. " +
            "Thân vợt dẻo dai hỗ trợ người chơi điều tiết các pha cầu gài góc khó, phông cầu cuối sân chính xác và bung lực phản tạt thoát hiểm. " +
            "Cán cầm Free Core tổng hợp nhân tạo hấp thụ sốc tối đa, đem lại cảm giác cầm êm ái và bảo vệ cơ bắp tay trong những pha cầu căng thẳng.");

        // 17. Li-Ning Turbo Charging 75
        DATA.put("Li-Ning Turbo Charging 75",
            "Đột phá với thiết kế khung vát rãnh Turbo Charging hình thang giúp giải phóng sức gió tối đa, tạo gia tốc vung vợt mãnh liệt. " +
            "Cân bằng công thủ tuyệt đỉnh, mang lại lợi thế bọc lót linh hoạt từ các pha gài lưới đến đập cầu ghi điểm quyết định. " +
            "Hệ thống vật liệu Carbon sinh học dẻo dai giúp tăng độ bền cơ học và giữ vững độ ổn định sau hàng ngàn giờ thi đấu liên tục.");

        // 18. Mizuno Fortius 11 Power
        DATA.put("Mizuno Fortius 11 Power",
            "Khung vợt phân bổ năng lượng Trans Force Frame tập trung toàn bộ động năng vào điểm tiếp xúc cầu, tạo ra lực phát cầu bùng nổ. " +
            "Dòng vợt smash đỉnh cao của Mizuno, biến những pha tấn công cuối sân thành những phát bắn sấm sét có độ cắm sát vạch biên. " +
            "Hệ thống kiểm soát rung Torque Core System giữ mặt vợt luôn cân bằng, đem lại tiếng nổ uy lực làm nức lòng khán giả trên khán đài.");

        // 19. Mizuno Luminasonic IF
        DATA.put("Mizuno Luminasonic IF",
            "Khung vợt siêu nhẹ với công nghệ nén Carbon cao cấp tạo nên sự thanh thoát tuyệt đối trong từng đường cầu kỹ thuật. " +
            "Đặc biệt xuất sắc trong các pha xoay sở nơi cự ly hẹp, gài cầu lưới tinh vi và phòng ngự phản tạt giải vây áp lực. " +
            "Đũa vợt uốn cong nhịp nhàng trợ lực tối ưu cho người có lực tay vừa phải, giữ cho cổ tay luôn dẻo dai và không bị mỏi cơ.");

        // 20. Li-Ning Aeronaut 8000
        DATA.put("Li-Ning Aeronaut 8000",
            "Thừa hưởng công nghệ rãnh gió khí động học Aeronaut kết hợp đũa vợt cứng cáp chuẩn thi đấu quốc tế cho độ ổn định mặt vợt tuyệt đối. " +
            "Lối chơi toàn diện chuẩn mực, kiểm soát không gian sân cầu bằng những pha gài cầu điểm rơi và đập cầu gập cổ tay sắc sảo. " +
            "Vật liệu MPCF Reinforcing tăng cường mật độ sợi carbon, đảm bảo khả năng chịu va chạm bền bỉ và mức căng cước thi đấu lên đến 32 lbs.");

        // 21. Yonex Astrox 99 Pro
        DATA.put("Yonex Astrox 99 Pro",
            "Vợt được trang bị vật liệu Volume Cut Resin và Namd trên toàn bộ khung, gia tăng thời gian giữ cầu và chuyển hóa 100% lực vung thành uy lực đập. " +
            "Cây vợt tấn công đơn và đôi nam đỉnh cao dành cho người chơi có cổ tay khỏe, mang lại những quả smash nặng nề cắm sát vạch sân. " +
            "Công nghệ Rotational Generator System cải tiến hỗ trợ hồi phục góc vung vợt nhanh chóng để sẵn sàng cho cú đánh tiếp theo.");

        // 22. Victor Thruster F Claw
        DATA.put("Victor Thruster F Claw",
            "Thiết kế khung Tri-Formation kết hợp phần đầu đầm nặng kiến tạo nên những cú smash búa bổ có độ cắm hiểm hóc bậc nhất. " +
            "Đũa vợt Anti-Torsion 6.5mm gia cố độ chính xác cho từng pha phông cầu cuối sân và đập nhồi liên tục áp đảo hoàn toàn đối thủ. " +
            "Vật liệu Pyrofil mang lại phản xạ đàn hồi tức thì, bảo vệ cổ tay tối ưu và tạo nên tiếng chạm cầu đanh giòn vang dội sân đấu.");

        // 23. Yonex Nanoflare 1000Z
        DATA.put("Yonex Nanoflare 1000Z",
            "Khung vợt AERO Frame với diện tích mặt cắt siêu mỏng tạo ra tốc độ vung vợt nhanh kỷ lục cùng khả năng thoát cầu xé gió. " +
            "Đem lại lợi thế áp đảo trong các pha phản tạt tì đè và bắt lưới tốc độ cao, biến các pha cầu bị động thành đòn phản công hiểm hóc. " +
            "Vật liệu M40X kết hợp trục Ultra Slim Shaft siêu cứng truyền tải toàn bộ lực đánh vào quả cầu, tạo tiếng nổ cầu đanh tai đầy phấn khích.");

        // 24. Li-Ning Bladex 800
        DATA.put("Li-Ning Bladex 800",
            "Cấu trúc khung sắc bén Flying Shark kết hợp vật liệu carbon dẻo dai M46 + Ultra Carbon cho tốc độ vung vợt chớp nhoáng trên lưới. " +
            "Tối ưu cho lối đánh đôi hiện đại với khả năng bắt lưới chớp nhoáng, chặn cầu tì đè và bẻ hướng cầu cực kỳ bất ngờ. " +
            "Đũa vợt siêu mỏng 6.8mm đàn hồi cao giúp phục hồi vị trí sẵn sàng ngay tức khắc sau mỗi pha đôi công nảy lửa.");

        // 25. Li-Ning Halbertec 8000
        DATA.put("Li-Ning Halbertec 8000",
            "Dòng vợt kiểm soát thế hệ mới với công nghệ trục 6.8mm UHB Shaft và vật liệu T1100 Carbon cao cấp mang lại sự cân bằng hoàn mỹ. " +
            "Hỗ trợ người chơi làm chủ hoàn toàn thế trận với những cú phông cầu cao sâu, gài lưới hiểm hóc và đập cầu góc rộng khó lường. " +
            "Khả năng giảm chấn tuyệt vời giúp cảm giác chạm cầu êm ái, đầm chắc và loại bỏ hoàn toàn hiện tượng rung lắc đầu vợt.");

        // 26. Apacs Virtuoso Performance
        DATA.put("Apacs Virtuoso Performance",
            "Khung vợt High Speed Slim kết hợp công nghệ gia cường Nano Sponge mang lại tốc độ cắt gió phi thường và khả năng tích lũy động năng. " +
            "Lối chơi thiên công dũng mãnh, trợ lực mạnh mẽ cho những cú đập cầu smash bộc phát và những pha đẩy cầu sâu về hai góc sân. " +
            "Khả năng chịu mức căng lên tới 35 lbs đảm bảo độ bền vô địch, đem đến trải nghiệm thi đấu chuyên nghiệp với chi phí tối ưu.");

        // 27. Victor Hypernano X 900
        DATA.put("Victor Hypernano X 900",
            "Cấu trúc khung Aero-Diamond kết hợp vật liệu Nano Fortify gia tăng khả năng kiểm soát cầu và duy trì độ ổn định khung ở mức tối đa. " +
            "Cực kỳ thích hợp cho các trận đấu đôi căng thẳng đòi hỏi sự cơ động trong phòng thủ tì đè và phản công nhanh chớp nhoáng. " +
            "Trục vợt 6.8mm trợ lực êm ái giúp triệt tiêu rung chấn, bảo vệ khớp vai và cổ tay an toàn trong suốt các set đấu kéo dài.");

        // 28. Li-Ning Tectonic 7
        DATA.put("Li-Ning Tectonic 7",
            "Công nghệ sợi carbon Tectonic đàn hồi cao bố trí tại góc 5 giờ và 7 giờ giúp tích tụ năng lượng uốn và giải phóng uy lực bùng nổ khi tiếp xúc cầu. " +
            "Khả năng phản xạ linh hoạt trong các pha đôi công, hỗ trợ đập cầu smash cắm sâu và chuyển đổi phòng thủ sang phản công trong nháy mắt. " +
            "Vật liệu TB Nano cao cấp chống xoắn vặn mặt vợt, mang lại quỹ đạo bay chuẩn xác tuyệt đối và tiếng nổ cầu đanh chắc.");

        // 29. Yonex Arcsaber 7 Pro
        DATA.put("Yonex Arcsaber 7 Pro",
            "Sở hữu khung vợt linh hoạt Arcsaber Frame với khả năng uốn cong giữ quả cầu lâu hơn trên mặt vợt để kiểm soát hướng đánh tinh vi. " +
            "Lý tưởng cho lối chơi điều cầu, gài lưới và phòng thủ bền bỉ nhờ độ chính xác đến từng centimet trong từng pha chạm cầu. " +
            "Công nghệ Ultra PEF siêu nhẹ trợ lực đắc lực cho những pha phông cầu cao sâu và ve cầu trái tay thoát cầu mượt mà.");

        // 30. Li-Ning Axforce 100
        DATA.put("Li-Ning Axforce 100",
            "Đỉnh cao công nghệ tấn công của Li-Ning với vật liệu Superb Carbon M50 siêu cứng cáp và đũa vợt siêu mỏng 6.0mm linh hoạt. " +
            "Sức công phá hủy diệt trên sân cầu, biến mỗi cú smash thành một quả đạn pháo cắm thẳng xuống mặt sân đối phương. " +
            "Hệ thống hấp thụ sốc HDF Shock Absorption System loại bỏ hoàn toàn dư chấn, tạo cảm giác tiếp xúc cầu cực đầm và âm thanh nổ rền vang.");

        // 31. Yonex Astrox 77 Pro
        DATA.put("Yonex Astrox 77 Pro",
            "Phiên bản nâng cấp trang bị vật liệu Flex Fuse ở khớp nối chữ T giúp hấp thụ sốc tối đa và kéo dài cảm giác tiếp xúc cầu êm ái. " +
            "Lối chơi công thủ toàn diện với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. " +
            "Đũa vợt Namd trợ lực tối ưu giúp các tay vợt phong trào dễ dàng thuần thục và tung ra những cú đánh uy lực từ mọi vị trí trên sân.");

        // 32. Li-Ning Halbertec 9000
        DATA.put("Li-Ning Halbertec 9000",
            "Được mệnh danh là thanh bảo kiếm kiểm soát trận đấu với hệ thống khung Composite Carbon T1100 và đũa vợt đàn hồi cực đại 6.6mm. " +
            "Khả năng điều phối nhịp độ trận đấu tinh tế, kiến tạo những đường cầu hiểm hóc và kết liễu đối thủ bằng những pha smash bất ngờ. " +
            "Khung vợt chống rung chấn đa trục giữ cho mặt vợt luôn vững vàng, đem lại cảm giác cầu thanh thoát và tiếng chạm cầu giòn tan vang dội.");

        // 33. Li-Ning Axforce 90 Tiger
        DATA.put("Li-Ning Axforce 90 Tiger",
            "Mang biểu tượng mãnh hổ với trọng tâm đầu vợt nặng đầm kết hợp đũa vợt 6.2mm UHB Shaft dồn toàn bộ quán tính vào quả đập cầu. " +
            "Lối đánh tấn công vũ bão áp đảo hoàn toàn đối phương, đặc biệt phát huy uy lực tối đa trong những pha đập cầu ghi điểm quyết định. " +
            "Sợi carbon M50 gia cố khả năng chịu lực va đập, bảo đảm độ bền vượt thời gian và đem lại cảm giác vung vợt chắc nịch.");

        // 34. Apacs Finapi 232
        DATA.put("Apacs Finapi 232",
            "Khung vợt khí động học Aero Wide Frame kết hợp công nghệ Nano Carbon bền chắc giúp tăng cường lực đẩy cầu trong từng pha vung vợt. " +
            "Cây vợt cân bằng quốc dân cực kỳ dễ thuần, hỗ trợ lối chơi công thủ toàn diện linh hoạt cho cả người mới chơi lẫn lông thủ lâu năm. " +
            "Độ bền cơ học ấn tượng với khả năng chịu mức căng cước lên tới 35 lbs, đem lại sự an tâm tuyệt đối khi thi đấu đối kháng.");

        // 35. Apacs Blizzard Pro
        DATA.put("Apacs Blizzard Pro",
            "Khung vợt chế tác từ Graphite 40T Nhật Bản gia cường công nghệ Armor Hexagon tăng cường tốc độ xoay chuyển và độ cứng vững cấu trúc. " +
            "Thân vợt siêu cứng hỗ trợ người chơi có nền tảng thể lực tốt kiểm soát từng milimet đường cầu và tung ra những cú đập cầu cắm sân. " +
            "Khả năng triệt tiêu rung chấn đỉnh cao giúp mặt vợt không bị vặn xoắn, giữ cho mọi đường cầu luôn đạt độ chính xác cao nhất.");

        // 36. Yonex Astrox 88D Pro
        DATA.put("Yonex Astrox 88D Pro",
            "Được thiết kế chuyên biệt cho vị trí cầu sau trong đánh đôi với công nghệ Rotational Generator System gia tăng lực truyền động tối đa. " +
            "Khung vợt mở rộng vùng điểm ngọt trên đỉnh đầu vợt, giúp mọi cú đập cầu smash đều đạt độ dốc và uy lực bùng nổ vượt bậc. " +
            "Trục vợt Extra Slim Shaft cứng cáp triệt tiêu rung lắc, đảm bảo quỹ đạo cầu bay chuẩn xác và ổn định ở cường độ thi đấu cao.");

        // 37. Li-Ning Windstorm 72
        DATA.put("Li-Ning Windstorm 72",
            "Trọng lượng siêu nhẹ chỉ 72g (6U) kết hợp công nghệ Super Light Carbon Fiber phá vỡ mọi giới hạn tốc độ vung vợt trên sân đấu. " +
            "Cực kỳ linh hoạt trong các pha xoay sở phản tạt, bắt lưới thần tốc và ve cầu hiểm hóc khiến đối phương không kịp phòng ngự. " +
            "Đũa vợt dẻo trợ lực êm ái giúp phông cầu nhẹ nhàng không tốn sức, bảo vệ cổ tay tối đa cho các tay vợt nữ và người chơi kỹ thuật.");

        // 38. Victor Thruster K Onigiri
        DATA.put("Victor Thruster K Onigiri",
            "Cấu trúc khung Power Box hình hộp vững chãi kết hợp vật liệu Maganense Graphite gia tăng tối đa sức nén và truyền lực đập cầu. " +
            "Lối chơi thiên công dũng mãnh, đặc biệt lợi hại trong các pha smash cầu dốc và đập cầu góc hẹp áp đảo đối phương. " +
            "Trục vợt 6.4mm thanh mảnh triệt tiêu lực cản không khí, đem lại cảm giác tiếp xúc cầu đầm tay và tiếng nổ cầu đanh thép đầy tự tin.");

        // 39. Victor Thruster Ryuga
        DATA.put("Victor Thruster Ryuga",
            "Lấy cảm hứng từ loài rồng dũng mãnh với khung vợt tích hợp sợi Pyrofil và công nghệ Hard Cored Technology gia cố độ cứng vững tối đa. " +
            "Đầu vợt nặng đầm chuyên dụng cho các tay đập hạng nặng, kiến tạo nên những cú smash sấm sét xuyên thủng mọi hàng phòng thủ kiên cố. " +
            "Cán vợt Free Core tổng hợp nhân tạo hấp thụ hoàn toàn xung lực thừa, mang lại cảm giác vung vợt mượt mà và tiếng nổ cầu rền vang.");

        // 40. Li-Ning Halbertec 7000
        DATA.put("Li-Ning Halbertec 7000",
            "Thiết kế khung Dynamic-Optimum Frame kết hợp công nghệ sợi carbon T1100 đem lại sự cân bằng hoàn hảo giữa tấn công và phòng ngự. " +
            "Hỗ trợ người chơi thực hiện các pha phản tạt sắc bén, gài cầu lưới khéo léo và smash nhồi liên tục giữ vững thế trận chủ động. " +
            "Khả năng hấp thụ xung lực tuyệt hảo từ trục vợt 6.8mm giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi tay.");

        // 41. Mizuno Fortius 11 Quick
        DATA.put("Mizuno Fortius 11 Quick",
            "Ứng dụng công nghệ khung Beyond Force System phân bổ trọng lượng thông minh giúp tốc độ vung vợt đạt gia tốc tối đa trong tích tắc. " +
            "Vũ khí tối thượng cho các pha đôi công bắt lưới tốc độ cao, tì đè chớp nhoáng và ép đối phương vào thế phòng thủ bị động. " +
            "Vật liệu than chì cao cấp Nhật Bản triệt tiêu rung chấn tức thì, đem lại cảm giác chạm cầu đanh giòn và độ chính xác tuyệt đối.");

        // 42. Apacs Tantrum 200
        DATA.put("Apacs Tantrum 200",
            "Huyền thoại bền bỉ của Apacs với khung vợt Carbon Nano Tube gia cường độ cứng vững và khả năng chịu va chạm tuyệt vời. " +
            "Cây vợt công thủ toàn diện với khả năng điều cầu chính xác, trợ lực phông cầu cuối sân thanh thoát và thủ cầu ổn định. " +
            "Khả năng chịu mức căng cước kỷ lục lên đến 35 lbs khẳng định chất lượng vượt trội, thỏa mãn đam mê thi đấu của mọi lông thủ.");

        // 43. Li-Ning Bladex 900 Sun
        DATA.put("Li-Ning Bladex 900 Sun",
            "Phiên bản Sun rực lửa với trọng tâm đầu đầm hơn kết hợp sợi carbon Accele Tech tối ưu hóa tốc độ ra vợt và uy lực công phá. " +
            "Chuyên trị các pha bắt lưới tốc độ cao và đập cầu góc hẹp chớp nhoáng, dồn ép đối thủ vào chân tường trong tích tắc. " +
            "Đũa vợt siêu mỏng 6.6mm đàn hồi cao giúp hoàn trả năng lượng nhanh chóng, tạo cảm giác cầu thanh thoát và tiếng nổ đanh tai.");

        // 44. Yonex Arcsaber 11 Pro
        DATA.put("Yonex Arcsaber 11 Pro",
            "Tuyệt tác kiểm soát trận đấu với công nghệ Enhanced Arcsaber Frame gia tăng thời gian tiếp xúc cầu để người chơi định vị điểm rơi chuẩn xác. " +
            "Đem lại những đường cầu gài lưới điêu luyện, phòng thủ phản tạt thoát hiểm hoàn hảo và đập cầu có độ hiểm hóc cao. " +
            "Vật liệu Pocketing Booster và đũa Super HMG mang lại cảm giác chạm cầu êm ái, đầm tay và tiếng nổ cầu giòn vang tinh tế.");

        // 45. Mizuno JPX 8.5
        DATA.put("Mizuno JPX 8.5",
            "Khung vợt Aero Hexagram kết hợp vát 3D Power Matrix tăng cường độ cứng vững và hạn chế triệt để hiện tượng biến dạng khi vung mạnh. " +
            "Lối đánh tấn công linh hoạt, hỗ trợ đập cầu smash uy lực và điều chuyển hướng cầu linh hoạt đẩy đối phương vào thế bị động. " +
            "Công nghệ Nano PEF giảm chấn tối ưu, đem lại trải nghiệm cầm vợt đầm chắc và bảo vệ an toàn cho khớp cổ tay.");

        // 46. Victor Thruster K 9900
        DATA.put("Victor Thruster K 9900",
            "Cấu trúc khung Power Box kết hợp công nghệ Energy Bow System tích lũy năng lượng tối đa khi vung vợt để bộc phát cú đập búa bổ. " +
            "Rất thích hợp cho lông thủ ưa chuộng lối đánh tấn công áp đảo từ cuối sân với các quả smash nặng nề có quỹ đạo cắm sâu. " +
            "Hệ thống giảm chấn Multi-Layer Graphene mang lại độ bền cơ học cao, triệt tiêu rung chấn và tạo tiếng nổ cầu đanh giòn.");

        // 47. Apacs Feather Weight 55
        DATA.put("Apacs Feather Weight 55",
            "Cây vợt nhẹ nhất thế giới với trọng lượng kỷ lục chỉ 58g (8U) mang lại tốc độ vung vợt thần sầu không đối thủ nào sánh bằng. " +
            "Khả năng xoay xở bắt lưới chớp nhoáng, phản tạt tì đè và ve cầu thoát hiểm cực kỳ linh hoạt không tốn chút sức lực nào. " +
            "Khung vợt Armor High Speed gia cường sợi Carbon 30T chịu mức căng lên đến 30 lbs, đảm bảo độ bền bỉ đáng kinh ngạc.");

        // 48. Li-Ning Windstorm 78
        DATA.put("Li-Ning Windstorm 78",
            "Trọng lượng nhẹ 78g (5U) kết hợp công nghệ Super Light Carbon đem lại sự cân bằng xuất sắc giữa tốc độ và lực đánh. " +
            "Lối chơi công thủ toàn diện với khả năng phản tạt bắt lưới nhạy bén, đồng thời vẫn giữ được uy lực smash tương đối đầm tay. " +
            "Đũa vợt có độ dẻo đàn hồi tốt trợ lực tối đa cho những pha phông cầu cuối sân, giảm thiểu áp lực lên cổ tay người chơi.");

        // 49. Apacs Nano Fusion Speed 722
        DATA.put("Apacs Nano Fusion Speed 722",
            "Thiết kế khung mỏng Slim Frame kết hợp công nghệ Nano Fusion tăng cường tốc độ xé gió và độ linh hoạt khi xử lý cầu nhanh. " +
            "Phù hợp tuyệt vời cho người mới bắt đầu và người chơi phong trào cần cây vợt nhẹ đầu dễ thuần, thủ cầu chắc và phản tạt êm. " +
            "Mức chịu căng lên tới 30 lbs cùng độ bền cơ học cao giúp bạn tự tin tung hoành trong các trận cầu giao lưu sôi động.");

        // 50. Victor Thruster K Falcon
        DATA.put("Victor Thruster K Falcon",
            "Phiên bản gắn liền với huyền thoại Tai Tzu Ying, trang bị sợi Pyrofil siêu nhẹ và cấu trúc khung Tri-Formation xé gió uy lực. " +
            "Hỗ trợ các pha xử lý cầu biến hóa khôn lường, từ bỏ nhỏ gài lưới tinh tế đến những cú đập cầu smash bất ngờ cắm vạch biên. " +
            "Hệ thống Anti-Torsion System giữ cho mặt vợt luôn ổn định tuyệt đối, đem lại cảm giác cầu thanh thoát và tiếng nổ cầu đanh thép.");

        // 51. Li-Ning Tectonic 9
        DATA.put("Li-Ning Tectonic 9",
            "Công nghệ sợi Carbon Tectonic cao cấp tại điểm uốn khung giải phóng lực đàn hồi cực đại trong từng pha ra vợt tấn công. " +
            "Vũ khí ưa chuộng của các vận động viên đơn nam hàng đầu, biến các cú đập cầu smash thành những đòn kết liễu không thể chống đỡ. " +
            "Hệ thống hấp thụ chấn động Wing Stabilizer triệt tiêu rung chấn tức thì, mang lại cảm giác vung vợt chắc nịch và tiếng nổ vang dội.");

        // 52. Apacs Terrific 168
        DATA.put("Apacs Terrific 168",
            "Khung vợt Isometric mở rộng diện tích tiếp xúc cầu tối ưu kết hợp công nghệ Hi-Tech Carbon Graphite gia tăng độ bền chắc. " +
            "Lối đánh công thủ toàn diện đầm tay, hỗ trợ điều cầu chính xác và bộc phát lực smash mạnh mẽ khi có cơ hội thuận lợi. " +
            "Khả năng chịu mức căng thi đấu lên tới 35 lbs đem lại độ tin cậy tuyệt đối cho mọi tay vợt phong trào và bán chuyên.");

        // 53. Victor Thruster Ryuga Metallic
        DATA.put("Victor Thruster Ryuga Metallic",
            "Đột phá với lớp phủ hợp kim Metallic Carbon trên khung vợt mang lại độ cứng vững siêu việt và khả năng truyền lực không thất thoát. " +
            "Tạo ra những quả đập cầu smash nặng đô có tốc độ kinh hoàng, dồn ép mọi hàng thủ đối phương vào thế vỡ trận hoàn toàn. " +
            "Trục vợt WES 2.0 đàn hồi cao kết hợp cán Free Core giúp cảm giác chạm cầu đầm chắc và âm thanh tiếng nổ cầu đanh thép vang dội.");

        // 54. Victor DriveX 7K
        DATA.put("Victor DriveX 7K",
            "Khung vợt Dynamic-Hex lục giác tối ưu hóa sức cản không khí kết hợp vật liệu Nano Fortify TR gia cố độ bền cấu trúc. " +
            "Chuyên trị lối đánh điều tiết nhịp độ trận đấu, bắt lưới phản tạt tốc độ cao và phông cầu chuẩn xác đến từng milimet. " +
            "Đũa vợt chống xoắn vặn hiệu quả mang lại sự ổn định tuyệt đối cho mặt vợt trong những pha đôi công căng thẳng nhất.");

        // 55. Mizuno D-Drive
        DATA.put("Mizuno D-Drive",
            "Cấu trúc khung AeroBox tối tân của Mizuno kết hợp vật liệu than chì cao cấp mang lại cảm giác vung vợt thanh thoát và đầm tay. " +
            "Hỗ trợ hoàn hảo cho lối đánh đôi toàn diện, tì đè phản tạt sắc lẹm trên lưới và phòng ngự bền bỉ giải tỏa áp lực đối phương. " +
            "Công nghệ giảm chấn độc quyền triệt tiêu rung lắc, bảo vệ cổ tay và mang lại âm thanh chạm cầu giòn tan đầy uy lực.");

        // 56. Yonex Arcsaber FB
        DATA.put("Yonex Arcsaber FB",
            "Mẫu vợt siêu nhẹ trứ danh của Yonex với trọng lượng chỉ 73g (F) tích hợp vật liệu Nanometric giúp tăng tốc độ ra vợt tối đa. " +
            "Đem lại khả năng kiểm soát cầu tuyệt đối, xoay trở cực nhanh trên lưới và thực hiện các pha bỏ nhỏ tinh vi đến từng centimet. " +
            "Khung Arcsaber uốn cong giữ cầu êm ái, mang lại trải nghiệm thi đấu nhẹ nhàng, thanh thoát và không gây áp lực lên cổ tay.");

        // 57. Apacs Assailant Pro
        DATA.put("Apacs Assailant Pro",
            "Khung vợt khí động học High Speed kết hợp công nghệ Nano Sponge tăng cường mật độ phân tử carbon, tăng lực phát cầu tối đa. " +
            "Lối chơi công thủ linh hoạt, rất thích hợp cho các tay vợt ưa chuộng phản tạt đôi công cự ly hẹp và smash hiểm hóc. " +
            "Mức căng cước an toàn lên tới 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, khẳng định đẳng cấp dòng vợt Pro của Apacs.");

        // 58. Apacs Slayer 99
        DATA.put("Apacs Slayer 99",
            "Thiết kế khung tăng cường gia tốc với công nghệ Slim Frame khí động học giúp người chơi thực hiện các pha vung vợt chớp nhoáng. " +
            "Cây vợt hỗ trợ tối đa cho các pha tấn công smash dồn dập, ép đối thủ lùi sâu và tạo cơ hội kết liễu trận đấu nhanh chóng. " +
            "Khả năng hấp thụ xung lực tuyệt hảo từ trục carbon cao cấp giúp cổ tay luôn êm ái và không bị chấn động sau các pha va chạm mạnh.");

        // 59. Yonex Duora 10
        DATA.put("Yonex Duora 10",
            "Công nghệ Dual Optimum System mang tính cách mạng kết hợp mặt Box đập cầu sấm sét cho thuận tay và mặt Aero phản tạt chớp nhoáng cho trái tay. " +
            "Kiểm soát toàn diện mọi tình huống trên sân, giúp lông thủ làm chủ thế trận từ các pha smash búa bổ đến phản tạt thoát cầu sắc lẹm. " +
            "Vật liệu Nanometric DR và Ni-Ti Fiber gia cố độ đàn hồi tối đa, đem lại cảm giác chạm cầu đầm chắc và tiếng nổ cầu giòn vang.");

        // 60. Yonex Voltric Z-Force II
        DATA.put("Yonex Voltric Z-Force II",
            "Huyền thoại tấn công số một thế giới với hệ thống Tri-Voltage System độc quyền kết hợp đũa vợt Extra Slim mỏng nhất lịch sử Yonex. " +
            "Tạo ra những cú smash có vận tốc kỷ lục thế giới, quỹ đạo cầu cắm sát vạch sân xé toạc mọi hàng phòng ngự kiên cố nhất. " +
            "Cấu trúc Sound Filter triệt tiêu rung chấn thừa và tạo nên âm thanh tiếng nổ cầu đanh giòn sấm sét làm nức lòng khán giả.");

        // 61. Yonex Nanoflare 700
        DATA.put("Yonex Nanoflare 700",
            "Thiết kế khung Aero Frame kết hợp công nghệ Sonic Flare System sử dụng vật liệu Torayca M40X thế hệ mới gia tăng lực đẩy cầu bùng nổ. " +
            "Lối chơi đôi công chớp nhoáng, hỗ trợ bắt lưới thần tốc, tì đè phản tạt và phông cầu cao sâu không tốn chút sức lực. " +
            "Trọng lượng nhẹ kết hợp độ đàn hồi đũa vợt tuyệt hảo giúp bảo vệ khớp tay tối đa và tạo tiếng nổ cầu giòn tan vang dội.");

        // 62. Apacs Furious 2000
        DATA.put("Apacs Furious 2000",
            "Khung vợt Armor High Speed kết hợp công nghệ tăng cường độ bền sợi than chì giúp gia tăng tốc độ xử lý cầu trong mọi góc sân. " +
            "Thiên về lối đánh tấn công mạnh mẽ với các pha đập cầu smash đầm tay và phông cầu sâu đẩy đối thủ vào góc sân khó đỡ. " +
            "Chịu được mức căng cước kỷ lục lên đến 35 lbs, đem lại độ bền bỉ cơ học vô song cùng chi phí đầu tư cực kỳ hợp lý.");

        // 63. Victor DriveX 10 Metallic
        DATA.put("Victor DriveX 10 Metallic",
            "Tích hợp sợi hợp kim Metallic Carbon trên toàn bộ thân và khung vợt, tối ưu hóa độ truyền lực chính xác và tốc độ phản hồi tức thì. " +
            "Lối chơi công thủ toàn diện đỉnh cao, kiểm soát nhịp độ trận đấu tinh vi với các pha điều cầu sắc bén và smash uy lực. " +
            "Cán cầm Free Core tổng hợp hấp thụ sốc tối đa, đem lại cảm giác tiếp xúc cầu mượt mà, đầm chắc và không bị rung tay.");

        // 64. Yonex Astrox 88 Play
        DATA.put("Yonex Astrox 88 Play",
            "Kế thừa thiết kế danh tiếng từ dòng 88 Pro với hệ thống Rotational Generator System phân bổ trọng lượng đối trọng linh hoạt. " +
            "Rất thích hợp cho người mới bắt đầu và người chơi phong trào cần cây vợt dễ thuần, công thủ toàn diện và hỗ trợ lực phông cầu. " +
            "Khung Isometric mở rộng điểm ngọt tối đa kết hợp đũa dẻo trợ lực êm ái, mang lại trải nghiệm thi đấu hứng khởi và thoải mái.");

        // 65. Victor Brave Sword 12
        DATA.put("Victor Brave Sword 12",
            "Thanh kiếm huyền thoại với cấu trúc khung vát hình thanh kiếm Sword Frame độc quyền xé toạc không khí với tốc độ vung vợt chớp nhoáng. " +
            "Vũ khí đánh đôi hoàn hảo cho những pha tì đè phản tạt bắt lưới nhanh như cắt và phòng thủ thoát cầu cực kỳ chuẩn xác. " +
            "Vật liệu Ultra High Modulus Graphite đem lại độ bền bỉ vượt thời gian cùng âm thanh tiếng nổ cầu đanh giòn mê hoặc mọi lông thủ.");

        // 66. Li-Ning 3D Calibar 900B
        DATA.put("Li-Ning 3D Calibar 900B",
            "Thiết kế khung vát đa giác 3D Calibar độc đáo giảm thiểu lực cản không khí tối đa, gia tăng tốc độ vung vợt trong từng pha cầu. " +
            "Độ cân bằng hoàn hảo hỗ trợ lối đánh công thủ toàn diện sắc sảo, chuyển đổi nhịp nhàng giữa phòng thủ và tấn công ghi điểm. " +
            "Vật liệu sợi carbon cấp độ quân sự TB Nano mang lại độ cứng vững kết cấu tuyệt đối và khả năng chống rung lắc mặt vợt ấn tượng.");

        // 67. Apacs Accurate 99
        DATA.put("Apacs Accurate 99",
            "Khung vợt khí động học Compact Frame kết hợp công nghệ High Modulus Carbon tăng cường độ chính xác cho từng đường cầu kỹ thuật. " +
            "Thiên về lối đánh tấn công kiểm soát, hỗ trợ đập cầu smash đầm chắc và điều cầu điểm rơi hiểm hóc khiến đối thủ bất ngờ. " +
            "Khả năng chịu mức căng lên tới 35 lbs đảm bảo độ bền cơ học ấn tượng, mang lại tiếng nổ cầu đanh thép đầy tự tin.");

        // 68. Mizuno Altius 01 Speed
        DATA.put("Mizuno Altius 01 Speed",
            "Khung vợt Beyond Force System phân bổ năng lượng đối trọng tối ưu giúp nâng cao tốc độ ra vợt lên mức đỉnh cao. " +
            "Lựa chọn hoàn hảo cho lối đánh tì đè phản tạt cự ly ngắn, bắt lưới thần tốc và phản công chớp nhoáng tại khu vực giữa sân. " +
            "Than chì cao cấp đến từ Nhật Bản triệt tiêu hoàn toàn xung chấn thừa, đem lại cảm giác chạm cầu êm ái và kiểm soát tuyệt đối.");

        // 69. Yonex Voltric 80 E-tune
        DATA.put("Yonex Voltric 80 E-tune",
            "Đột phá với hệ thống gen liên kết E-tune cho phép tùy chỉnh trọng lượng đầu vợt để tối đa hóa uy lực đập cầu theo phong cách riêng. " +
            "Công nghệ Tri-Voltage System kết hợp đũa vợt siêu cứng đem lại những quả smash nặng nề có sức công phá búa bổ không thể cản phá. " +
            "Vật liệu Nanopreme gia cường cấu trúc khung, mang lại độ nảy cầu phi thường cùng cảm giác tiếp xúc cầu đầm chắc chuẩn thi đấu.");

        // 70. Li-Ning Bladex 700
        DATA.put("Li-Ning Bladex 700",
            "Cấu trúc khung sắc bén Flying Shark kết hợp trục vợt mỏng 6.8mm đàn hồi cao tối ưu hóa tốc độ ra vợt trong các pha đôi công. " +
            "Chuyên trị các pha bắt lưới tốc độ cao, tì đè phản tạt và gài cầu lưới tinh tế đẩy đối phương vào thế bị động phòng thủ. " +
            "Vật liệu carbon M46 bền chắc chống vặn xoắn mặt vợt, đem lại cảm giác tiếp xúc cầu thanh thoát và tiếng nổ đanh giòn.");

        // 71. Li-Ning Axforce Cannon
        DATA.put("Li-Ning Axforce Cannon",
            "Mệnh danh là khẩu thần công trên sân đấu với trọng tâm đầu vợt đầm chắc và đũa vợt trợ lực tối đa cho người chơi phong trào. " +
            "Dễ dàng tung ra những cú smash bùng nổ uy lực và những pha phông cầu nhẹ nhàng bay sâu xuống tận cuối sân đối phương. " +
            "Cấu trúc carbon đa lớp chịu lực va đập tuyệt vời, hỗ trợ mức căng thi đấu cao và mang lại tiếng nổ cầu giòn tan vang dội.");

        // 72. Victor Auraspeed 80X
        DATA.put("Victor Auraspeed 80X",
            "Ứng dụng cấu trúc khung Dynamic-Sword kết hợp công nghệ Sonic-Rebound System giúp hồi phục vị trí khung vợt trong chớp mắt. " +
            "Vũ khí đánh đôi tốc độ cao với các pha phản tạt bắt lưới nhạy bén, tì đè thoát cầu và điều cầu biến hóa khôn lường. " +
            "Trục vợt chống rung Anti-Torsion System giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.");

        // 73. Apacs Nano 900 Power
        DATA.put("Apacs Nano 900 Power",
            "Khung vợt gia cường Carbon Nano Tube tăng cường độ cứng vững và lực đẩy cầu trong từng pha vung vợt quyết định. " +
            "Lối chơi công thủ linh hoạt, rất thích hợp cho lông thủ phong trào cần cây vợt đầm tay, thủ cầu chắc và smash có lực. " +
            "Độ bền cơ học trứ danh của dòng Nano 900 với mức chịu căng lên tới 35 lbs đem lại sự an tâm tuyệt đối suốt quá trình tập luyện.");

        // 74. Li-Ning Tectonic 6
        DATA.put("Li-Ning Tectonic 6",
            "Ứng dụng công nghệ sợi carbon Tectonic đàn hồi cao giúp tích lũy và giải phóng năng lượng uốn cực nhanh trong các pha va chạm cầu. " +
            "Lối chơi kiểm soát trận đấu toàn diện, kiến tạo những cú gài lưới tinh xảo và phản tạt đôi công chớp nhoáng áp đảo đối phương. " +
            "Khung vợt chống xoắn vặn tối ưu giữ cho đường cầu luôn đi đúng quỹ đạo dự kiến, tạo cảm giác cầu cực êm và ổn định.");

        // 75. Apacs Dual Power
        DATA.put("Apacs Dual Power",
            "Thiết kế khung vợt kép Dual Frame độc đáo tối ưu hóa khí động học cho cả pha tấn công đập cầu và phòng thủ phản tạt. " +
            "Thân vợt cứng cáp hỗ trợ người chơi có lực tay tốt phát huy tối đa các cú smash uy lực và điều cầu có độ chính xác cao. " +
            "Vật liệu Graphite cao cấp chịu mức căng cước lên tới 35 lbs, khẳng định độ bền bỉ vượt trội của thương hiệu Apacs.");

        // 76. Apacs Honor Pro
        DATA.put("Apacs Honor Pro",
            "Khung vợt gia cường Armor High Speed kết hợp sợi Carbon Toray 40T cao cấp mang lại tốc độ vung vợt thanh thoát và lực đẩy mạnh mẽ. " +
            "Chuyên biệt cho lối đánh tấn công dồn dập, bộc phát uy lực đập cầu smash búa bổ khiến đối thủ không kịp trở tay. " +
            "Trục vợt siêu mỏng 6.4mm triệt tiêu lực cản không khí, đem lại cảm giác chạm cầu đầm tay và tiếng nổ cầu giòn tan đanh vang.");

        // 77. Li-Ning 3D Calibar 900
        DATA.put("Li-Ning 3D Calibar 900",
            "Cấu trúc khung vát hình học 3D Calibar giảm thiểu sức cản gió tối đa, giúp gia tăng gia tốc vung vợt trong các pha tấn công. " +
            "Đầu vợt đầm nặng kiến tạo nên những cú smash dốc thẳng đầy uy lực, dồn ép đối thủ vào chân tường với thế trận áp đảo. " +
            "Công nghệ sợi carbon quân sự TB Nano tăng cường độ bền cơ học, đảm bảo mặt vợt luôn vững chãi ở cường độ thi đấu đỉnh cao.");

        // 78. Victor Light Fighter 7400
        DATA.put("Victor Light Fighter 7400",
            "Dòng vợt siêu nhẹ trứ danh Light Fighter với trọng lượng chỉ khoảng 76g kết hợp cấu trúc khung Aero-Sword xé gió mượt mà. " +
            "Cực kỳ linh hoạt trong các pha bắt lưới tốc độ cao, ve cầu thoát hiểm và phản tạt cự ly ngắn không tốn sức lực. " +
            "Vật liệu than chì cao cấp hấp thụ triệt để xung chấn, đem lại cảm giác chạm cầu thanh thoát và bảo vệ cổ tay người chơi an toàn.");

        // 79. Apacs Slayer 88
        DATA.put("Apacs Slayer 88",
            "Khung vợt Slim Box kết hợp vật liệu High Modulus Carbon tăng cường độ ổn định cấu trúc và độ chính xác trong từng đường cầu. " +
            "Lối chơi công thủ toàn diện với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. " +
            "Mức căng cước thi đấu an toàn lên đến 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, thỏa mãn niềm đam mê của mọi lông thủ.");

        // 80. Mizuno Altius 05 Pace
        DATA.put("Mizuno Altius 05 Pace",
            "Khung vợt Beyond Force System phân bổ trọng lượng đối trọng linh hoạt giúp lông thủ dễ dàng làm chủ tốc độ trận đấu. " +
            "Hỗ trợ tối ưu cho các pha điều cầu gài góc khó, phông cầu cuối sân thanh thoát và phòng thủ phản tạt tì đè chuẩn xác. " +
            "Chất liệu than chì Nhật Bản cao cấp triệt tiêu rung động tức thì, đem lại cảm giác tiếp xúc cầu êm ái và đầm chắc.");

        // 81. Victor Thruster Ryuga II
        DATA.put("Victor Thruster Ryuga II",
            "Phiên bản nâng cấp tối thượng tích hợp trục WES 2.0 đàn hồi cao và cán cầm Free Core tổng hợp nhân tạo hấp thụ sốc tối đa. " +
            "Đầu vợt nặng đầm bộc phát những quả smash sấm sét có độ cắm sát vạch sân, biến mọi pha tấn công thành điểm số trực tiếp. " +
            "Vật liệu Pyrofil siêu bền gia cố độ cứng vững cho khung, đem lại cảm giác chạm cầu chắc nịch và tiếng nổ cầu đanh thép vang dội.");

        // 82. Li-Ning Axforce 90 Dragon
        DATA.put("Li-Ning Axforce 90 Dragon",
            "Biểu tượng rồng thiêng với thiết kế đầu vợt đầm chắc kết hợp đũa vợt 6.2mm UHB Shaft dồn toàn bộ năng lượng vào quả đập cầu. " +
            "Lối đánh tấn công vũ bão áp đảo hoàn toàn đối phương, đặc biệt phát huy uy lực tối đa trong những pha đập cầu ghi điểm quyết định. " +
            "Sợi carbon M50 gia cố khả năng chịu lực va đập, bảo đảm độ bền vượt thời gian và đem lại cảm giác vung vợt chắc nịch.");

        // 83. Li-Ning Aeronaut 9000I
        DATA.put("Li-Ning Aeronaut 9000I",
            "Phiên bản Instinct siêu nhẹ với công nghệ rãnh gió khí động học Aeronaut giúp gia tăng tốc độ vung vợt lên mức chớp nhoáng. " +
            "Vũ khí tối thượng cho các tay vợt ưa chuộng lối đánh đánh chặn trên lưới, tì đè phản tạt và bọc lót khu vực giữa sân linh hoạt. " +
            "Hệ thống hấp thụ chấn động Wing Stabilizer giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.");

        // 84. Victor Auraspeed 98K
        DATA.put("Victor Auraspeed 98K",
            "Khung vợt khí động học Sword Frame kết hợp vật liệu Pyrofil gia tăng gia tốc vung vợt và tốc độ phản xạ trong các pha cầu nhanh. " +
            "Chuyên trị các pha bắt lưới tốc độ cao, tì đè phản tạt và gài cầu lưới tinh tế đẩy đối phương vào thế bị động phòng thủ. " +
            "Trục vợt chống rung Anti-Torsion System giữ cho mặt vợt luôn ổn định vững vàng, đem lại cảm giác cầu thanh thoát và chính xác.");

        // 85. Mizuno Speedflex 7.1
        DATA.put("Mizuno Speedflex 7.1",
            "Khung vợt Aero Hexagram hình lục giác vát mỏng giảm ma sát không khí tối đa, gia tăng tốc độ ra vợt trong tích tắc. " +
            "Cây vợt cân bằng công thủ toàn diện cực kỳ dễ thuần, hỗ trợ lối chơi linh hoạt cho cả người mới chơi lẫn lông thủ lâu năm. " +
            "Vật liệu Nano PEF giảm chấn tối ưu, đem lại trải nghiệm cầm vợt đầm chắc và bảo vệ an toàn cho khớp cổ tay.");

        // 86. Mizuno JPX Limited Edition
        DATA.put("Mizuno JPX Limited Edition",
            "Phiên bản giới hạn đỉnh cao với khung vợt vát 3D Power Matrix kết hợp vật liệu than chì cao cấp đến từ Nhật Bản. " +
            "Lối đánh tấn công mạnh mẽ với những cú phông cầu cuối sân thanh thoát và đập cầu smash búa bổ có độ cắm sát vạch sân. " +
            "Khả năng triệt tiêu rung chấn hoàn hảo giúp mặt vợt không bị vặn xoắn, giữ cho mọi đường cầu luôn đạt độ chính xác cao nhất.");

        // 87. Apacs Force 80 II
        DATA.put("Apacs Force 80 II",
            "Khung vợt gia cường Armor High Speed Frame cho phép thực hiện những cú vung vợt nhanh với độ ổn định khung cực cao. " +
            "Thân vợt dẻo dai trợ lực tối ưu cho các pha phông cầu cuối sân nhẹ nhàng không tốn sức và phòng ngự phản tạt thoát cầu. " +
            "Chịu được mức căng cước thi đấu lên đến 35 lbs, đem lại độ bền bỉ cơ học vô song cùng tiếng nổ cầu đanh giòn sảng khoái.");

        // 88. Victor JetSpeed S 08
        DATA.put("Victor JetSpeed S 08",
            "Cấu trúc khung Aero-Sword giảm thiểu lực cản gió tối đa kết hợp công nghệ Nano Fortify tăng độ đàn hồi thân vợt vượt bậc. " +
            "Lối chơi đôi công tốc độ cao, hỗ trợ đắc lực cho những pha bắt lưới nhanh như chớp và phản tạt sắc bén đẩy đối phương vào thế bị động. " +
            "Khả năng hấp thụ xung lực tuyệt hảo giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi tay.");

        // 89. Li-Ning Axforce 90 Max
        DATA.put("Li-Ning Axforce 90 Max",
            "Đỉnh cao dòng Axforce với sự kết hợp hoàn hảo giữa vật liệu Superb Carbon M50 và đũa vợt siêu mỏng 6.2mm truyền lực nguyên bản. " +
            "Sức công phá bùng nổ trên sân cầu, biến mỗi cú smash thành một quả đạn pháo cắm thẳng xuống mặt sân đối phương. " +
            "Hệ thống hấp thụ sốc HDF Shock Absorption System loại bỏ hoàn toàn dư chấn, tạo cảm giác tiếp xúc cầu cực đầm và âm thanh nổ rền vang.");

        // 90. Victor Jetspeed S10
        DATA.put("Victor Jetspeed S10",
            "Huyền thoại phản tạt tốc độ với đũa vợt siêu cứng và khung Aero-Sword vát mỏng tạo nên tốc độ ra vợt nhanh như một tia chớp. " +
            "Được mệnh danh là hung thần tì đè trên lưới với những pha bắt cầu chớp nhoáng và đập cầu gập cổ tay hiểm hóc đến nghẹt thở. " +
            "Công nghệ Pyrofil và Nano Fortify gia cố độ bền cấu trúc, đem lại cảm giác chạm cầu đanh giòn và tiếng nổ cầu vang dội sân đấu.");

        // 91. Mizuno Carbo Pro 825
        DATA.put("Mizuno Carbo Pro 825",
            "Khung vợt cân bằng công thủ toàn diện đúc từ sợi than chì Carbon Graphite cao cấp với độ bền cơ học ấn tượng. " +
            "Hỗ trợ người chơi thực hiện các pha phản tạt sắc bén, gài cầu lưới khéo léo và smash nhồi liên tục giữ vững thế trận chủ động. " +
            "Khả năng hấp thụ xung lực tuyệt hảo giúp người chơi thi đấu bền bỉ suốt nhiều set đấu mà không lo mỏi cổ tay.");

        // 92. Li-Ning Bladex 900 Moon
        DATA.put("Li-Ning Bladex 900 Moon",
            "Phiên bản Moon ánh trăng với trọng tâm cân bằng hơn kết hợp sợi carbon Accele Tech tối ưu hóa khả năng kiểm soát và phản xạ. " +
            "Cực kỳ phù hợp cho người chơi chuyên nghiệp yêu thích lối đánh tì đè phản tạt, bắt lưới thần tốc và phản công chớp nhoáng. " +
            "Đũa vợt siêu mỏng 6.6mm đàn hồi cao giúp hoàn trả năng lượng nhanh chóng, tạo cảm giác cầu thanh thoát và tiếng nổ đanh tai.");

        // 93. Victor Auraspeed Metallic
        DATA.put("Victor Auraspeed Metallic",
            "Ứng dụng lớp phủ hợp kim Metallic Carbon trên khung vợt mang lại độ cứng vững siêu việt và khả năng truyền lực không thất thoát. " +
            "Cực kỳ thích hợp cho các trận đấu đôi căng thẳng đòi hỏi sự cơ động trong phòng thủ tì đè và phản công nhanh chớp nhoáng. " +
            "Trục vợt WES 2.0 đàn hồi cao kết hợp cán Free Core giúp cảm giác chạm cầu đầm chắc và âm thanh tiếng nổ cầu đanh thép vang dội.");

        // 94. Mizuno Altius 01 Feel
        DATA.put("Mizuno Altius 01 Feel",
            "Cấu trúc khung Beyond Force System phân bổ trọng lượng đối trọng thông minh giúp tối đa hóa cảm giác tiếp xúc cầu chân thật. " +
            "Đem lại những đường cầu gài lưới điêu luyện, phòng thủ phản tạt thoát hiểm hoàn hảo và đập cầu có độ hiểm hóc cao. " +
            "Vật liệu than chì cao cấp Nhật Bản triệt tiêu xung chấn tức thì, đem lại cảm giác chạm cầu đanh giòn và độ chính xác tuyệt đối.");

        // 95. Apacs Stardom Pro
        DATA.put("Apacs Stardom Pro",
            "Khung vợt Slim Aero Box kết hợp công nghệ sợi than chì Toray cao cấp tăng cường gia tốc vung vợt và độ ổn định mặt vợt. " +
            "Lối chơi công thủ toàn diện với khả năng điều cầu chính xác, trợ lực phông cầu cuối sân thanh thoát và thủ cầu ổn định. " +
            "Mức căng cước thi đấu an toàn lên đến 35 lbs cho âm thanh tiếng nổ cầu giòn đanh, thỏa mãn niềm đam mê của mọi lông thủ.");

        // 96. Apacs Sensuous 10
        DATA.put("Apacs Sensuous 10",
            "Thiết kế khung Isometric tăng cường diện tích điểm ngọt tối đa kết hợp đũa vợt dẻo trợ lực êm ái cho người có lực tay vừa phải. " +
            "Hỗ trợ xoay chuyển linh hoạt giữa các pha bỏ nhỏ tinh tế và phòng thủ phản tạt thoát cầu nhẹ nhàng không tốn sức. " +
            "Khung carbon dẻo dai chống rung chấn hiệu quả, mang lại độ bền cơ học ấn tượng cùng trải nghiệm cầm nắm thoải mái suốt thời gian thi đấu.");

        // 97. Yonex Astrox 88S Pro
        DATA.put("Yonex Astrox 88S Pro",
            "Thiết kế chuyên biệt cho vị trí cầu trước trong đánh đôi với công nghệ Rotational Generator System và đũa vợt dài hơn 5mm linh hoạt. " +
            "Làm chủ hoàn toàn khu vực trên lưới với những pha bắt cầu chớp nhoáng, tì đè phản tạt sắc bén và gài cầu bỏ nhỏ tinh tế. " +
            "Vật liệu Namd và Volume Cut Resin gia tăng thời gian giữ cầu trên mặt vợt, mang lại độ chuẩn xác tới từng milimet và tiếng nổ cầu đanh giòn.");

        // 98. Li-Ning Turbo Charging 70
        DATA.put("Li-Ning Turbo Charging 70",
            "Thiết kế khung rãnh thoát khí Turbo Charging hình thang giúp giảm thiểu sức cản không khí, tăng cường tốc độ vung vợt trong cự ly hẹp. " +
            "Khả năng xoay chuyển nhịp nhàng giữa tấn công và phòng thủ, bộc phát tốc độ phản tạt nhanh như cắt tại khu vực giữa sân. " +
            "Hệ thống vật liệu Carbon sinh học dẻo dai giúp tăng độ bền cơ học và giữ vững độ ổn định sau hàng ngàn giờ thi đấu liên tục.");

        // 99. Mizuno Prototype X
        DATA.put("Mizuno Prototype X",
            "Khung vợt khí động học Aero Hexagram độc đáo với các cạnh vát kim cương giảm ma sát gió, tạo tốc độ vung vợt sắc bén. " +
            "Lối đánh thiên công chớp nhoáng giúp người chơi dễ dàng thực hiện những cú gõ cầu và smash nhanh bất ngờ đẩy đối thủ vào thế bị động. " +
            "Vật liệu Nano PEF siêu nhẹ hấp thụ chấn động tối ưu, đảm bảo độ đầm tay tuyệt vời và tiếng nổ cầu đanh thép vang dội.");

        // 100. Yonex Astrox Nextage
        DATA.put("Yonex Astrox Nextage",
            "Tích hợp vật liệu lưới giảm chấn VDM (Vibration Dampening Mesh) tại khung vợt giúp triệt tiêu triệt để rung chấn và bảo vệ khớp tay người chơi. " +
            "Lối chơi công thủ toàn diện êm ái với khả năng điều cầu sắc sảo, công phá uy lực nhưng vẫn đảm bảo sự linh hoạt tuyệt đối khi phòng thủ. " +
            "Khung Isometric mở rộng vùng điểm ngọt kết hợp hệ thống đối trọng Rotational Generator System tạo nên trải nghiệm thi đấu đẳng cấp thế hệ mới.");
    }

    public static Map<String, String> getAllDescriptions() {
        return Collections.unmodifiableMap(DATA);
    }

    public static String getDescription(String productName) {
        if (productName == null) return null;
        return DATA.get(productName.trim());
    }

    public static boolean contains(String productName) {
        if (productName == null) return false;
        return DATA.containsKey(productName.trim());
    }

    public static int size() {
        return DATA.size();
    }
}
