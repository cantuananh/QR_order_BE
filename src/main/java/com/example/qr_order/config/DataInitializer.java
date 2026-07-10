package com.example.qr_order.config;

import com.example.qr_order.entity.Category;
import com.example.qr_order.entity.User;
import com.example.qr_order.enums.Role;
import com.example.qr_order.repository.CategoryRepo;
import com.example.qr_order.repository.UserRepo;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
public class DataInitializer implements CommandLineRunner {
    private final UserRepo userRepo;
    private final PasswordEncoder passwordEncoder;
    private final CategoryRepo categoryRepo;
    private final JdbcTemplate jdbcTemplate;

    public DataInitializer(UserRepo userRepo,
            PasswordEncoder passwordEncoder, CategoryRepo categoryRepo, JdbcTemplate jdbcTemplate) {
        this.userRepo = userRepo;
        this.passwordEncoder = passwordEncoder;
        this.categoryRepo = categoryRepo;
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public void run(String... args) {
        try {
            jdbcTemplate.execute("ALTER TABLE product MODIFY COLUMN image_url LONGTEXT;");
            jdbcTemplate.execute("ALTER TABLE promotion MODIFY COLUMN promotion_image LONGTEXT;");
        } catch (Exception e) {
            // Safe ignore nếu bảng chưa tạo hoặc DB khác MySQL
        }

        seedUserIfNotExists("owner", "Admin", Role.OWNER, "Admin@123");
        seedUserIfNotExists("cashier", "Cashier", Role.CASHIER, "Cashier@123");
        seedUserIfNotExists("server", "Server", Role.SERVER, "Server@123");
        seedUserIfNotExists("chef", "Chef", Role.CHEF, "Chef@123");

        seedCategories();
    }

    private void seedCategories() {
        List<String> categoryNames = List.of(
                "Chicken", "Pizza", "Steak", "Noodle",
                "Burger", "Salad", "Drink", "Dessert");
        for (String name : categoryNames) {
            if (!categoryRepo.existsByName(name)) {
                Category category = new Category();
                category.setName(name);
                category.setDescription(name + " category");
                categoryRepo.save(category);
            }
        }
    }

    private void seedUserIfNotExists(String userName, String fullName, Role role, String rawPassword) {
        boolean userExists = userRepo.existsByUserName(userName);
        if (userExists) {
            return;
        }
        User user = new User();
        user.setUserName(userName);
        user.setFullName(fullName);
        user.setRole(role);
        user.setPasswordHash(passwordEncoder.encode(rawPassword));
        user.setActive(true);

        userRepo.save(user);
    }

}
