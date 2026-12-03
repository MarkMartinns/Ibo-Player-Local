package io.realm;
public class Realm {
    public static Realm getInstance(RealmConfiguration configuration) { return null; }
    public RealmConfiguration getConfiguration() { return null; }
    public <E> RealmQuery<E> where(Class<E> clazz) { return null; }
    public void close() {}
}
