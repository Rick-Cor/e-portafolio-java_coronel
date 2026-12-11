package com.portafolio.evidencias.dto;

public class MediaData {

    private final byte[] bytes;
    private final String contentType;
    private final long version;

    public MediaData(byte[] bytes, String contentType, Long version) {
        this.bytes = bytes;
        this.contentType = contentType;
        this.version = version != null ? version : 0L;
    }

    public byte[] getBytes() {
        return bytes;
    }

    public String getContentType() {
        return contentType;
    }

    public long getVersion() {
        return version;
    }
}
