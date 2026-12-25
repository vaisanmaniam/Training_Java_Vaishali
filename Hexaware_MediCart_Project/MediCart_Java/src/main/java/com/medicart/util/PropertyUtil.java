package com.medicart.util;
import java.io.InputStream;import java.util.Properties;
public final class PropertyUtil{
 private PropertyUtil(){}
 public static Properties properties(){
  Properties p=new Properties();
  try(InputStream in=PropertyUtil.class.getClassLoader().getResourceAsStream("db.properties")){
   if(in==null)throw new IllegalStateException("db.properties missing");p.load(in);return p;
  }catch(Exception e){throw new IllegalStateException("Cannot load DB properties",e);}
 }
 public static String getPropertyString(){Properties p=properties();return "jdbc:mysql://"+p.getProperty("host")+":"+p.getProperty("port")+"/"+p.getProperty("database")+"?serverTimezone=UTC";}
}
