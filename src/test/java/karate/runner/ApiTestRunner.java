package karate.runner;

import com.intuit.karate.junit5.Karate;

class ApiTestRunner {

    @Karate.Test
    Karate testPetstore() {
        return Karate.run("classpath:karate/users/users.feature");
    }
}