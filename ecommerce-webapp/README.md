# Ecommerce WebApp (Servlet + JSP + Hibernate + MySQL)

## Prerequisites
- JDK 17+
- Maven 3.8+
- MySQL running locally with a database named `ecommerce_db`
- Tomcat 10.1+ (or any Jakarta EE 10 compatible servlet container)

## Setup
1. Create DB:
   ```sql
   CREATE DATABASE IF NOT EXISTS ecommerce_db CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
   ```

2. Update DB credentials in `src/main/resources/hibernate.cfg.xml` if needed.

3. Build the WAR:
   ```bash
   mvn clean package
   ```

4. Deploy `target/ecommerce-webapp-1.0-SNAPSHOT.war` to Tomcat's `webapps/` or via the manager.

5. Open:
   - `http://localhost:8080/ecommerce-webapp-1.0-SNAPSHOT/`

## Notes
- This app uses Hibernate 6 and Jakarta EE 10 APIs.
- Orders page uses fetch joins to avoid LazyInitialization issues.
- JSTL taglib URI uses `jakarta.tags.core` (Jakarta JSTL 2.0).

Enjoy!
