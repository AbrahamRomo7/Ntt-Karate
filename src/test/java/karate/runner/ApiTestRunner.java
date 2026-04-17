package karate.runner;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;

class ApiTestRunner {

    @Test
    void testAll() {
        Results results = Runner.path("classpath:karate/users/users.feature")
                .outputHtmlReport(true)
                .parallel(4);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}