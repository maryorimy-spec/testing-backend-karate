package config;

import com.intuit.karate.junit5.Karate;

public class TestRunner {
    @Karate.Test
    Karate principal(){
        return Karate.run("classpath:features/user").tags("deleteUser_noExiste");
    }

}
