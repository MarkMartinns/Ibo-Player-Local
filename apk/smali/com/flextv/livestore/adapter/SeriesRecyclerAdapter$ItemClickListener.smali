.class public interface abstract Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter$ItemClickListener;
.super Ljava/lang/Object;
.source "SeriesRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flextv/livestore/adapter/SeriesRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ItemClickListener"
.end annotation


# virtual methods
.method public abstract onFavClick(Lcom/flextv/livestore/models/SeriesModel;I)V
.end method

.method public abstract onFocusPosition(I)V
.end method

.method public abstract onItemClick(Lcom/flextv/livestore/models/SeriesModel;I)V
.end method

.method public abstract onUnFavClick(Lcom/flextv/livestore/models/SeriesModel;I)V
.end method
