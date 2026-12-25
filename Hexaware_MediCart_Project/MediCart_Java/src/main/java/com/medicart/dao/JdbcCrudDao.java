package com.medicart.dao;
import com.medicart.util.DBConnection;import java.sql.*;import java.util.*;
public class JdbcCrudDao implements CrudDao{
 private final String table,id;private final List<String> cols;
 public JdbcCrudDao(String table,String id,String...cols){this.table=table;this.id=id;this.cols=List.of(cols);}
 public Optional<Map<String,Object>> getById(int key)throws Exception{
  try(PreparedStatement p=DBConnection.getConnection().prepareStatement("SELECT * FROM `"+table+"` WHERE `"+id+"`=?")){
   p.setInt(1,key);try(ResultSet r=p.executeQuery()){return r.next()?Optional.of(row(r)):Optional.empty();}
  }
 }
 public List<Map<String,Object>> getAll()throws Exception{
  List<Map<String,Object>> a=new ArrayList<>();try(Statement s=DBConnection.getConnection().createStatement();ResultSet r=s.executeQuery("SELECT * FROM `"+table+"`")){while(r.next())a.add(row(r));}return a;
 }
 public int add(Map<String,Object>d)throws Exception{
  StringJoiner c=new StringJoiner(","),q=new StringJoiner(",");for(String x:cols){c.add("`"+x+"`");q.add("?");}
  try(PreparedStatement p=DBConnection.getConnection().prepareStatement("INSERT INTO `"+table+"`("+c+") VALUES("+q+")",Statement.RETURN_GENERATED_KEYS)){
   int i=1;for(String x:cols)p.setObject(i++,d.get(x));p.executeUpdate();try(ResultSet k=p.getGeneratedKeys()){return k.next()?k.getInt(1):0;}
  }
 }
 public boolean update(Map<String,Object>d)throws Exception{
  StringJoiner set=new StringJoiner(",");for(String x:cols)set.add("`"+x+"`=?");
  try(PreparedStatement p=DBConnection.getConnection().prepareStatement("UPDATE `"+table+"` SET "+set+" WHERE `"+id+"`=?")){
   int i=1;for(String x:cols)p.setObject(i++,d.get(x));p.setObject(i,d.get(id));return p.executeUpdate()>0;
  }
 }
 public boolean delete(int key)throws Exception{try(PreparedStatement p=DBConnection.getConnection().prepareStatement("DELETE FROM `"+table+"` WHERE `"+id+"`=?")){p.setInt(1,key);return p.executeUpdate()>0;}}
 private Map<String,Object> row(ResultSet r)throws SQLException{Map<String,Object>m=new LinkedHashMap<>();ResultSetMetaData d=r.getMetaData();for(int i=1;i<=d.getColumnCount();i++)m.put(d.getColumnLabel(i),r.getObject(i));return m;}
}
