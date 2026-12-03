package org.json;
import java.util.Iterator;
public class JSONObject {
    public JSONObject() {}
    public JSONObject(String json) throws Exception {}
    public boolean has(String name) { return false; }
    public int optInt(String name, int fallback) { return fallback; }
    public long optLong(String name, long fallback) { return fallback; }
    public double optDouble(String name, double fallback) { return fallback; }
    public boolean optBoolean(String name, boolean fallback) { return fallback; }
    public String optString(String name, String fallback) { return fallback; }
    public JSONObject optJSONObject(String name) { return null; }
    public JSONArray optJSONArray(String name) { return null; }
    public Iterator<String> keys() { return null; }
    public JSONObject put(String name, Object value) throws Exception { return this; }
    public JSONObject put(String name, boolean value) throws Exception { return this; }
    public JSONObject put(String name, int value) throws Exception { return this; }
    public JSONObject put(String name, long value) throws Exception { return this; }
    public Object remove(String name) { return null; }
    public String toString() { return "{}"; }
}
