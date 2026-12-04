package org.jcm.haiq;

import static org.junit.Assert.assertTrue;

import java.io.File;

import org.jcm.alloyutils.AlloySolution;
import org.jcm.haiq.core.HQProcess;
import org.jcm.haiq.parse.ParserMark1;
import org.jcm.haiq.translate.PrismTranslator;
import org.junit.Test;

public class PrismTranslatorTest {

    @Test
    public void translatesConcreteProcessToPrism() {
        ParserMark1 parser = new ParserMark1();
        parser.setDebugMode(false);
        parser.loadSource(new File("examples/clientserver/clientserver.haiq").getPath());
        parser.parse();

        HQProcess process = parser.getBehavioralModel().getProcesses().get("c");
        PrismTranslator translator = new PrismTranslator(parser.getBehavioralModel(), new AlloySolution());
        String prism = translator.generateProcess(process, "c_0");

        assertTrue(prism.startsWith("formula c_0_p = 0;\nmodule c_0\n"));
        assertTrue(prism.contains("c_0_x : bool init false;"));
        assertTrue(prism.contains("endmodule"));
    }
}
