package com.medicart.dao;
import java.util.*;
public interface ICustomerService {
 Optional<Map<String,Object>> getById(int id)throws Exception;
 List<Map<String,Object>> getAll()throws Exception;
 int add(Map<String,Object> data)throws Exception;
 boolean update(Map<String,Object> data)throws Exception;
 boolean delete(int id)throws Exception;
}
