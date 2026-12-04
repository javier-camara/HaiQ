package org.jcm.haiq;

import static org.junit.Assert.assertEquals;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

import org.junit.Assume;
import org.junit.Test;

public class HaiQIntegrationTest {

    @Test
    public void runsClientServerSmokeTestWhenPrismIsConfigured() throws Exception {
        String prismHome = System.getenv("PRISM_HOME");
        Assume.assumeTrue("Set PRISM_HOME to run the native PRISM integration test", prismHome != null);
        Assume.assumeFalse("The integration script requires a Unix shell", isWindows());

        ProcessBuilder processBuilder = new ProcessBuilder("bash", "scripts/smoke-test.sh");
        processBuilder.redirectErrorStream(true);
        processBuilder.environment().put("PRISM_HOME", prismHome);

        Process process = processBuilder.start();
        String output = readOutput(process.getInputStream());
        int exitCode = process.waitFor();

        assertEquals(output, 0, exitCode);
    }

    private static boolean isWindows() {
        return System.getProperty("os.name").toLowerCase().contains("win");
    }

    private static String readOutput(InputStream inputStream) throws Exception {
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        int bytesRead;
        while ((bytesRead = inputStream.read(buffer)) != -1) {
            output.write(buffer, 0, bytesRead);
        }
        return new String(output.toByteArray(), StandardCharsets.UTF_8);
    }
}
