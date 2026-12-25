package com.medicart.util;
import java.sql.*;import java.util.Properties;
public final class DBConnection{
 private static Connection connection;private DBConnection(){}
 public static synchronized Connection getConnection()throws SQLException{
  if(connection==null||connection.isClosed()){Properties p=PropertyUtil.properties();connection=DriverManager.getConnection(PropertyUtil.getPropertyString(),p.getProperty("username"),p.getProperty("password"));}
  return connection;
 }
 public static void close(){try{if(connection!=null)connection.close();}catch(SQLException ignored){}}
}
