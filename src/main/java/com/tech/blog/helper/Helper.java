package com.tech.blog.helper;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;

public class Helper {

    // Delete file safely
    public static boolean deleteFile(String path) {
        boolean f = false;
        try {
            File file = new File(path);
            if (file.exists()) {
                f = file.delete();
                System.out.println("Deleted old file: " + path);
            } else {
                System.out.println("File not found: " + path);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    // Save uploaded file correctly
    public static boolean saveFile(InputStream is, String path) {
        boolean f = false;
        try (FileOutputStream fos = new FileOutputStream(path)) {
            byte[] buffer = new byte[1024];  // 1KB buffer
            int bytesRead;
            while ((bytesRead = is.read(buffer)) != -1) {
                fos.write(buffer, 0, bytesRead); // ✅ Corrected
            }
            fos.flush();
            f = true;
            System.out.println("File saved successfully: " + path);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
}
