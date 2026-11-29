package in.ashokit.controller;

import in.ashokit.binding.Student;
import in.ashokit.entity.StudentEntity;
import in.ashokit.repository.StudentRepo;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Controller
public class StudentController {
    // Field injction
    @Autowired
    private StudentRepo repo;
    // method to load student form
    @GetMapping("/")
    public String loadform(Model model){
        loadFormData(model);
        return "index";
    }

    // Boiler plate code
    private static void loadFormData(Model model) {
        // course details
        List<String> courseList = new ArrayList<>();
        courseList.add("Java");
        courseList.add("DevOps");
        courseList.add("AWS");
        // Timing details
        List<String> timings = new ArrayList<>();
        timings.add("Morning");
        timings.add("AfterNoon");
        timings.add("Evening");
        // sending data controller to UI
        model.addAttribute("course",courseList);
        model.addAttribute("time",timings);
        // binding object
        Student student = new Student();
        model.addAttribute("student",student);
    }

    // method to save student
    @PostMapping("/save")
    public String handleSubmit(Student s ,Model model){
        System.out.println(s);

        loadFormData(model); // solve not null
        // logic to save db
        StudentEntity entity = new StudentEntity();
        // copying data from binding obj to entity obj
        BeanUtils.copyProperties(s,entity);
        // timings String[] manually
        entity.setTimings(Arrays.toString(s.getTimings())); // order matters
        //save
        repo.save(entity);

        model.addAttribute("msg","User Saved");
        return "index";
    }
    // View Students and save Url
    // mapped to link with index.jsp
    @GetMapping("/viewStudents")
    public String showStudent(Model model){
        List<StudentEntity> studentsList= repo.findAll();
        model.addAttribute("students",studentsList);
        return "data";
    }


}
