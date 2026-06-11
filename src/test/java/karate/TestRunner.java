package karate;

import com.intuit.karate.junit5.Karate;

class TestRunner {

    @Karate.Test
    Karate testAll() {
        return Karate.run("api", "soulsoundhifi")
                .relativeTo(getClass())
                .configDir("classpath:karate"); // Explicitly tell Karate to load config from 'karate' package
    }

}
