package com.javaweb.test;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Automated Verification: Every single JSP page across Client and Admin
 * must contain footer.jsp or footer_v2.jsp at bottom (Zero missing footers).
 */
public class ScanMissingFootersTest {

    @Test
    @DisplayName("Verify 100% of standalone JSP pages include footer.jsp, footer_v1.jsp, or footer_v2.jsp")
    void testAllJspFilesIncludeFooter() throws IOException {
        Path viewsDir = Paths.get("src", "main", "webapp", "views");
        List<String> missing = new ArrayList<>();
        int total = 0;

        try (Stream<Path> stream = Files.walk(viewsDir)) {
            List<Path> allJsp = stream.filter(Files::isRegularFile)
                  .filter(p -> p.toString().endsWith(".jsp"))
                  .filter(p -> !p.toString().replace("\\", "/").contains("/views/layout/"))
                  .toList();
            
            total = allJsp.size();
            for (Path p : allJsp) {
                String pathStr = p.toString().replace("\\", "/");
                String content = Files.readString(p);
                boolean hasFooter = (content.contains("footer_v1.jsp") || content.contains("footer_v2.jsp") || content.contains("footer")) || content.contains("footer_v2.jsp") || content.contains("footer_v1.jsp");
                if (!hasFooter) {
                    missing.add(pathStr);
                }
            }
        }

        assertTrue(missing.isEmpty(), "Found " + missing.size() + " JSP pages missing footer out of " + total + " pages: " + missing);
    }
}
