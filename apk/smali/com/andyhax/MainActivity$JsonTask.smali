.class Lcom/andyhax/MainActivity$JsonTask;
.super Landroid/os/AsyncTask;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/andyhax/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "JsonTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/andyhax/MainActivity;


# direct methods
.method private native constructor <init>(Lcom/andyhax/MainActivity;)V
.end method

.method native synthetic constructor <init>(Lcom/andyhax/MainActivity;Lcom/andyhax/MainActivity$1;)V
.end method


# virtual methods
.method protected bridge native synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method protected varargs native doInBackground([Ljava/lang/String;)Ljava/lang/String;
.end method

.method protected bridge native synthetic onPostExecute(Ljava/lang/Object;)V
.end method

.method protected native onPostExecute(Ljava/lang/String;)V
.end method

.method protected native onPreExecute()V
.end method
