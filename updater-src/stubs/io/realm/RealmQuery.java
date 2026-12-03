package io.realm;
public class RealmQuery<E> {
    public RealmQuery<E> equalTo(String fieldName, String value) { return this; }
    public RealmQuery<E> contains(String fieldName, String value, Case casing) { return this; }
    public E findFirst() { return null; }
    public RealmResults<E> findAll() { return null; }
}
