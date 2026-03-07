package com.moreflow.flowgate.aidl;

import com.moreflow.flowgate.aidl.IVPNCallback;

interface IVPNService {
    void startVPNWithConfig(String config, String ip);
    void stopVPN(boolean replace);
    void updateNotification(String title, String content, long when);
    void registerStatusCallback(IVPNCallback cb);
    void unregisterStatusCallback(IVPNCallback cb);

    boolean isServiceRunning();
}
