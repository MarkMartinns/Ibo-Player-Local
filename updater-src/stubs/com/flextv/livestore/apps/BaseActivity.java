package com.flextv.livestore.apps;
import androidx.appcompat.app.AppCompatActivity;
import com.flextv.livestore.models.WordModels;
public class BaseActivity extends AppCompatActivity {
    public void goToLogin(String url, WordModels wm) {}
    public void goToXUILogin(String url, WordModels wm) {}
    public void reloadM3UData(String url, WordModels wm) {}
    public void doNextTask(boolean success) {}
    public void setStop(boolean stop) {}
}