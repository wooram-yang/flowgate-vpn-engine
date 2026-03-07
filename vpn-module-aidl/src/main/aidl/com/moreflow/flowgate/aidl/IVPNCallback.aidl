package com.moreflow.flowgate.aidl;

oneway interface IVPNCallback {
    void onStatusChanged(String state, String message, int level);
    void onByteCount(long inBytes, long outBytes, long diffIn, long diffOut);
}
