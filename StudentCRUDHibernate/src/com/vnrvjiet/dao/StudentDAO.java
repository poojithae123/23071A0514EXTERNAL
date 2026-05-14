package com.vnrvjiet.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.vnrvjiet.model.Student;
import com.vnrvjiet.util.HibernateUtil;

public class StudentDAO {

    // Save Student
    public void saveStudent(Student student) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction transaction = null;
            try {
                transaction = session.beginTransaction();
                session.save(student);
                transaction.commit();
            } catch (Exception e) {
                if (transaction != null) transaction.rollback();
                e.printStackTrace();
                throw new RuntimeException("Error saving student: " + e.getMessage(), e);
            }
        }
    }

    // Update Student
    public void updateStudent(Student student) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction transaction = null;
            try {
                transaction = session.beginTransaction();
                session.update(student);
                transaction.commit();
            } catch (Exception e) {
                if (transaction != null) transaction.rollback();
                e.printStackTrace();
                throw new RuntimeException("Error updating student: " + e.getMessage(), e);
            }
        }
    }

    // Delete Student
    public void deleteStudent(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction transaction = null;
            try {
                transaction = session.beginTransaction();
                Student student = session.get(Student.class, id);
                if (student != null) {
                    session.delete(student);
                }
                transaction.commit();
            } catch (Exception e) {
                if (transaction != null) transaction.rollback();
                e.printStackTrace();
                throw new RuntimeException("Error deleting student: " + e.getMessage(), e);
            }
        }
    }

    // Get Student By ID
    public Student getStudent(int id) {
        Student student = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction transaction = null;
            try {
                transaction = session.beginTransaction();
                student = session.get(Student.class, id);
                transaction.commit();
            } catch (Exception e) {
                if (transaction != null) transaction.rollback();
                e.printStackTrace();
                throw new RuntimeException("Error fetching student: " + e.getMessage(), e);
            }
        }
        return student;
    }

    // Get All Students
    @SuppressWarnings("unchecked")
    public List<Student> getAllStudents() {
        List<Student> listOfStudent = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction transaction = null;
            try {
                transaction = session.beginTransaction();
                listOfStudent = session.createQuery("from Student").getResultList();
                transaction.commit();
            } catch (Exception e) {
                if (transaction != null) transaction.rollback();
                e.printStackTrace();
                throw new RuntimeException("Error fetching all students: " + e.getMessage(), e);
            }
        }
        return listOfStudent;
    }
}
