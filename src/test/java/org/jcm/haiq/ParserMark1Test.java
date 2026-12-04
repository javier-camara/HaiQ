package org.jcm.haiq;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import java.io.File;

import org.jcm.haiq.parse.ParserMark1;
import org.junit.Test;

public class ParserMark1Test {

    @Test
    public void parsesClientServerExample() {
        ParserMark1 parser = new ParserMark1();
        parser.setDebugMode(false);
        parser.loadSource(new File("examples/clientserver/clientserver.haiq").getPath());
        parser.parse();

        assertEquals(2, parser.getProperties().size());
        assertTrue(parser.getProperties().get(0).getId().startsWith("rangeP"));
        assertTrue(parser.getProperties().get(1).getId().startsWith("maxPmax"));
        assertEquals(3, parser.getBehavioralModel().getProcesses().size());
        assertTrue(parser.getBehavioralModel().getProcesses().containsKey("comp"));
        assertTrue(parser.getBehavioralModel().getProcesses().containsKey("c"));
        assertTrue(parser.getBehavioralModel().getProcesses().containsKey("s"));
        assertTrue(parser.getM_n_commands() > 0);
        assertTrue(parser.getAlloySource().contains("pred clientserver"));
    }
}
