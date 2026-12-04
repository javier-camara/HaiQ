package org.jcm.haiq;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

import org.junit.Test;

public class HaiQCliTest {

    @Test
    public void displaysHelpSuccessfully() throws Exception {
        ProcessResult result = run("-h");

        assertEquals(result.output, 0, result.exitCode);
        assertTrue(result.output.contains("Usage: haiq"));
    }

    @Test
    public void rejectsMissingModelFileClearly() throws Exception {
        ProcessResult result = run("-model[/path/that/does/not/exist.haiq]", "-properties[0]");

        assertEquals(result.output, 2, result.exitCode);
        assertTrue(result.output.contains("model file does not exist or is not readable"));
    }

    private static ProcessResult run(String... arguments) throws Exception {
        String[] fullCommand = new String[4 + arguments.length];
        fullCommand[0] = "java";
        fullCommand[1] = "-cp";
        fullCommand[2] = System.getProperty("java.class.path");
        fullCommand[3] = "org.jcm.haiq.analyzer.HaiQ";
        System.arraycopy(arguments, 0, fullCommand, 4, arguments.length);

        Process process = new ProcessBuilder(fullCommand).redirectErrorStream(true).start();
        String output = readOutput(process.getInputStream());
        int exitCode = process.waitFor();
        return new ProcessResult(exitCode, output);
    }

    private static String readOutput(InputStream inputStream) throws Exception {
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        byte[] buffer = new byte[4096];
        int bytesRead;
        while ((bytesRead = inputStream.read(buffer)) != -1)
            output.write(buffer, 0, bytesRead);
        return new String(output.toByteArray(), StandardCharsets.UTF_8);
    }

    private static class ProcessResult {
        private final int exitCode;
        private final String output;

        private ProcessResult(int exitCode, String output) {
            this.exitCode = exitCode;
            this.output = output;
        }
    }
}
