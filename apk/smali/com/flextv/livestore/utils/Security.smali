.class public Lcom/flextv/livestore/utils/Security;
.super Ljava/lang/Object;
.source "Security.java"


# static fields
.field private static final ALLOWED_CHARACTERS:Ljava/lang/String; = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890"

.field private static final KEY_FACTORY_ALGORITHM:Ljava/lang/String; = "RSA"

.field private static final SIGNATURE_ALGORITHM:Ljava/lang/String; = "SHA1withRSA"

.field private static final TAG:Ljava/lang/String; = "IABUtil/Security"


# direct methods
.method public native constructor <init>()V
.end method

.method public static native decrypt([B[B)[B
.end method

.method public static native generatePublicKey(Ljava/lang/String;)Ljava/security/PublicKey;
.end method

.method public static native getAddData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native getDecodedString(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native getDeleteData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native getEncryptKey(I)Ljava/lang/String;
.end method

.method private static native getEncryptKeyPosition(Ljava/lang/String;)I
.end method

.method private static native getEncryptPositionString(I)Ljava/lang/String;
.end method

.method public static native getFileData(I)Lorg/json/JSONObject;
.end method

.method public static native getJsonData(Ljava/lang/String;)Lorg/json/JSONObject;
.end method

.method public static native getParentData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native getStringData(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
.end method

.method public static native getUserObject(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
.end method

.method public static native verify(Ljava/security/PublicKey;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public static native verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method
