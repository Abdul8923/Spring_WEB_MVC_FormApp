package in.ashokit.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Data
@Table(name="student_tbl")
public class StudentEntity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer sid;
    private String name;
    private String email;
    private String gender;
    private String course;
    private String timings;

}
