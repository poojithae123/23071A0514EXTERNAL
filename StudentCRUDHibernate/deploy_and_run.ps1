$tomcatPath = "C:\Users\CSE-E130-Sys13\Downloads\apache-tomcat-10.1.52-windows-x64\apache-tomcat-10.1.52"
$projectPath = "C:\Users\CSE-E130-Sys13\Desktop\23071A0514\StudentCRUDHibernate"
$webInfPath = "$projectPath\WebContent\WEB-INF"
$classesPath = "$webInfPath\classes"
$libPath = "$webInfPath\lib"

# 1. Update Servlet API to Jakarta in StudentServlet.java
$servletFile = "$projectPath\src\com\vnrvjiet\controller\StudentServlet.java"
(Get-Content $servletFile) -replace 'javax\.servlet', 'jakarta.servlet' | Set-Content $servletFile

# 2. Update JSTL in JSP files
$jspFiles = Get-ChildItem -Path "$projectPath\WebContent" -Filter *.jsp
foreach ($file in $jspFiles) {
    (Get-Content $file.FullName) -replace 'http://java.sun.com/jsp/jstl/core', 'jakarta.tags.core' | Set-Content $file.FullName
}

# 3. Change Hibernate to H2 in-memory
$hibernateCfg = "$projectPath\hibernate.cfg.xml"
$h2Cfg = @"
<?xml version='1.0' encoding='utf-8'?>
<!DOCTYPE hibernate-configuration PUBLIC
        "-//Hibernate/Hibernate Configuration DTD 3.0//EN"
        "http://www.hibernate.org/dtd/hibernate-configuration-3.0.dtd">
<hibernate-configuration>
    <session-factory>
        <property name="connection.driver_class">org.h2.Driver</property>
        <property name="connection.url">jdbc:h2:mem:studentdb;DB_CLOSE_DELAY=-1</property>
        <property name="connection.username">sa</property>
        <property name="connection.password"></property>
        <property name="dialect">org.hibernate.dialect.H2Dialect</property>
        <property name="show_sql">true</property>
        <property name="hbm2ddl.auto">update</property>
        <mapping class="com.vnrvjiet.model.Student"/>
    </session-factory>
</hibernate-configuration>
"@
Set-Content -Path $hibernateCfg -Value $h2Cfg
if (!(Test-Path -Path $classesPath)) { New-Item -ItemType Directory -Path $classesPath | Out-Null }
Copy-Item $hibernateCfg -Destination $classesPath

# 4. Download H2 and Jakarta JSTL jars
Write-Host "Downloading additional dependencies for Tomcat 10 and H2..."
Invoke-WebRequest -Uri "https://repo1.maven.org/maven2/com/h2database/h2/2.2.224/h2-2.2.224.jar" -OutFile "$libPath\h2-2.2.224.jar"
Invoke-WebRequest -Uri "https://repo1.maven.org/maven2/jakarta/servlet/jsp/jstl/jakarta.servlet.jsp.jstl-api/3.0.0/jakarta.servlet.jsp.jstl-api-3.0.0.jar" -OutFile "$libPath\jakarta.servlet.jsp.jstl-api-3.0.0.jar"
Invoke-WebRequest -Uri "https://repo1.maven.org/maven2/org/glassfish/web/jakarta.servlet.jsp.jstl/3.0.1/jakarta.servlet.jsp.jstl-3.0.1.jar" -OutFile "$libPath\jakarta.servlet.jsp.jstl-3.0.1.jar"

if (Test-Path "$libPath\jstl-1.2.jar") { Remove-Item "$libPath\jstl-1.2.jar" }

# 5. Compile Java Source Code
Write-Host "Compiling Java sources..."
$javaFiles = Get-ChildItem -Path "$projectPath\src" -Filter *.java -Recurse | Select-Object -ExpandProperty FullName
$cp = "$($tomcatPath)\lib\servlet-api.jar;$libPath\*"
javac -cp $cp -d $classesPath $javaFiles

# 6. Deploy to Tomcat
Write-Host "Deploying to Tomcat..."
$deployPath = "$tomcatPath\webapps\StudentCRUDHibernate"
if (Test-Path $deployPath) { Remove-Item -Recurse -Force $deployPath }
Copy-Item -Path "$projectPath\WebContent" -Destination $deployPath -Recurse

# 7. Start Tomcat
Write-Host "Starting Tomcat..."
Start-Process "$tomcatPath\bin\startup.bat"
Write-Host "Application deployed and Tomcat started!"
