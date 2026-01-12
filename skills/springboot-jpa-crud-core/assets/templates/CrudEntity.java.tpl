package {{BASE_PACKAGE}}.domain.{{domain}};

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "{{table_name}}")
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
public class {{Domain}} {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    public {{Domain}}(final String name) {
        this.name = name;
    }

    public {{Domain}}(final Long id, final String name) {
        this.id = id;
        this.name = name;
    }
}
