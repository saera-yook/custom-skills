package {{BASE_PACKAGE}}.domain.{{domain}};

import static org.assertj.core.api.Assertions.assertThatThrownBy;

import org.junit.jupiter.api.Test;

class {{Domain}}Test {

    @Test
    void throwsWhenNameIsBlank() {
        assertThatThrownBy(() -> new {{Domain}}(" "))
                .isInstanceOf(IllegalArgumentException.class);
    }
}
