package loanservice.runner;

import com.intuit.karate.junit5.Karate;

class LoanServiceRunnerTest {

    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:loanservice").relativeTo(getClass());
    }
}
