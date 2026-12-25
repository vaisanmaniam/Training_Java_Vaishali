package com.medicart.dao;
import java.util.*;
public interface IPrescriptionService {
 Optional<Map<String,Object>> getById(int id)throws Exception;
 List<Map<String,Object>> getAll()throws Exception;
 int add(Map<String,Object> data)throws Exception;
 boolean update(Map<String,Object> data)throws Exception;
 boolean delete(int id)throws Exception;
}
