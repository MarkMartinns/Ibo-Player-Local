package org.json;
public class JSONObject {
    public JSONObject() {}
    public JSONObject(String json) throws Exception {}
    public boolean has(String name) { return false; }
    public int optInt(String name, int fallback) { return fallback; }
    public String optString(String name, String fallback) { return fallback; }
    public JSONArray optJSONArray(String name) { return null; }
    public JSONObject put(String name, Object value) throws Exception { return this; }
    public JSONObject put(String name, boolean value) throws Exception { return this; }
}