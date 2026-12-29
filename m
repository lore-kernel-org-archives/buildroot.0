Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CF2606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HxgZxxld;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbixIdM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCF7A606EB;
	Tue, 29 Dec 2026 12:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id paCxi8gkLY4k; Tue, 29 Dec 2026 12:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 492D360702
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798547297;
	b=A8Tra4zTBqv02G2i1Z43sTYIXzNr/v5fDFOvIebSTa30+4mkUnmFXKsJ2dRvU7jSWNfz
	 5BtB5anI562IfYzpnFfwAeiRXTR3dTEPDVuFSapPD0OWi0F2NdC1oyLilzLSHHvCoiBkQ
	 JQpZ7nvswoTC/wywsCFqMQmvT/pktLxZU444pSlhdHJI7HQUGatPHPsjCz0rgGlnPGSCC
	 L+QC6NMcCk8ev2pD9pLDhgiNeXtsWgwT3NFxuQBw8X0IjKqBCm/Wld6rBi6PjxbrdEz7v
	 /V5XJeEhpBWv9XbQ78b7dTXnO7PwQP1c2BZ8Qmj9lS3uDEb7+VGyQQI1+bywtuE6aGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798547297;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IO8aqLEjE8I61Pq/4GJBlyNSeOuXiW/UOvuUQ6TsIYs=;
	b=WSX9/HA8Gqe5kYe/TTZjONI61LyzII9419FDbnuy+RBhAhpL3B9L4bnj7H2sHuj9K5x9
	 6VG5uUX/PM0cKFtAfD/8nI/oWYxTbcQMkjKQ7I9/IZBk+rnP4/maE8Qnfh3bN0YJMyGJ5
	 8xsAR9uJ2MST7i67xSBoau6Or1uF0uzjNVM/Et/o8QPL+MkOIsWsv61ujshkBJ28HSIUt
	 pHT9HXq59uh2N4bSALlFvD6S32LWAZWYWmyWDINhYUNkcjcMhnQ0uzLvA+6RtGpHdoYFl
	 dkn4dSQnHXVD+abgAcNOyQ+roPEJt33FfCjWCaIY2VLH109toAsxA4T4+WYdX3nMHnA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjbixIdM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798547297;
	bh=IO8aqLEjE8I61Pq/4GJBlyNSeOuXiW/UOvuUQ6TsIYs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=HxgZxxld+n7dXDWGdvdDymbziOMnca3+J/qmHQgTD73tpsvI6UdY0jh5lTS5zo1lp
	 AF8+A0hSDmGCzzw8BRrc+KYZvq4FB/UGDZvMebYOaOtrQW/nRIeS5LfVDd1CgmKnF+
	 GAMET2KKWKPaJWEEvqIp1SOJuhSN3b3RHKxrswdAr/OuNxZVxrn97uXyvFvnVrP3/T
	 JyBRJN4ananwFIRtM5SJLnnF6bP88lZb/dRjm/c92XIhL50tsJsMAfaixxP4VD5gI0
	 AyGJEi4pcmeEY1984oWBNYPrudBJfGdBczSb3srfyodQJhU5BjDIFbTeEFvL9k3XMl
	 2ms9810hVuW8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 492D360702;
	Tue, 29 Dec 2026 12:28:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 01AC61A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:28:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2ACF606FF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:28:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rxIoEOdW0v7O for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:28:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 43EE560787
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tjbixIdM
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 43EE560787
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:26:32 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso51346145e9.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 04:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798547191; x=1799151991; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jgwyg7+FCQc2JMPtNuG/J5Xa4GLpXvDMNMeEqrmMI1M=;
 b=tjbixIdM98vi0hY325S8ppia2FdfXSXvyEErTJVazFDXIlipc7XKIv3Fnw3ji3Ckr3
 /fXcBvVGpMSHhWeK58mLDQbHRN2D7ariXwctOD53RwRpqwjSQ15jYxt0jLQgOKwv2gI8
 bJk5O5IDJuniP5Fhw4B6W669tZ44AqDppcmDAw1C2KBcgz8RWA2oF/wqYixPwEiAY9+t
 YQ4PPqKX5083Hwux9YJ7g6Jow+T/kpXJNtFcKPtBP64uJpV4hRO/m6M8yLz8ZIUhxkHt
 p9JJP84lik5kAcTXnQMdsOvwqZaXI+ltqaTp2h1+QVCEP7VpotvwM18FoHne4LM5N73w
 bNbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798547191; x=1799151991;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Jgwyg7+FCQc2JMPtNuG/J5Xa4GLpXvDMNMeEqrmMI1M=;
 b=ukjxUemmD8n4Nkmt1b/OOOLsqdqOhxhdkeSM+0TmhA80iZWS/9sZ8cb7vkseMiw313
 2N129fHFE4ll7Oox0iELJK90F1O7iqTlaRiq808cVP8ZRgLicc+0NI3eCbFlezX71y+u
 gu6M79jDfDz8IBWdF7tpz3ozNlvhpOxGDB1ASBr2pzLOhksN5jewo9iI4S/1ZuvzLYFk
 N5C0WSNUs+E4Iha5UD5h8MsQQ0bvUVEyO0VMbCU6reyi6n7dWRzo13OuAwK51JCMWA0X
 mx0I1gTfWtjT+UfKmQVsLtZb5bpXe9Pa90CY88As+wew/jTTcaan+ubzu/jMSWfCwlu4
 N/Dw==
X-Gm-Message-State: AB4q+uH4lQRiaMmv+30CzBxwtFcWy2yHMdm4LRd2PnMI1Kd0l9bZvZLG
 VT+Zp/iwqbNHIeeLCOs/rm7/lH6mJ8O1SVCV6lS+gk6at2r5/9hMe8P+kY3v/mPc
X-Gm-Gg: AZFdTZe1pRiPhnmfCiZluWC/+xnPdcRKB/+be9HRqHtiarq+zFUsAnB3Vl0GR5ge327
 IiHK3yoVMJtzpSZz+0M9B6r6OnoYYatkmVmQbzfdvrR3lFoZ70xeDCyg2vyZYMQqTHW1emSIbkx
 9TYNPYfwz5aixFEtr6OBM7e03FcbywvbRNwZIuLFjcih2ZbFEisgCsWysrIP1hEBaUqm7Fca/5T
 0pBeKbUn8YFU092vxWmQ/fdokxUldImVUYGH9x0nSIYB/f7SZ/RYi/C2VuNdEBFBD8ZEqvqzgyW
 /o4w5sgTKr3hv6BdZxg5vG++ibzs9MfAWlzd4H9/1RE0in/HibDs4woAecSZogwnw2abZ9Ogyip
 H5G4/6E4HwnM7SaTLyu+S8rl4DOOe7pmB5BdtZASeaSV6PhGnr47TMfRZHzRdCof8qhQyIR00xf
 OmXHxt9nKRHzSFQxp7yRfhJ4V8Ewdl3ONNsp+xRb5m5nuuUUAQZdfdY8VPse3EdobjcfANVF5zX
 AG5mO8MpVGcGacGYX29BMzgh13dxz+JnTewLz7IKkSdRQZ82QPY+veaSiZyKc4ca3jd2vLXw62Y
 lqfT3Ys2JkjEHux2Dp1NiJn7vVH/VuOrN+BitXEniy63xmqeAl25s1RksM5YvpK3Mfzpk+Wc
X-Received: by 2002:a05:600c:4183:b0:4bd:912e:4f43 with SMTP id
 5b1f17b1804b1-4bdcce55da3mr247734555e9.4.1798547190926; 
 Tue, 29 Dec 2026 04:26:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f01653ea71sm47132392f8f.13.2026.12.29.04.26.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:26:30 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 13:26:29 +0100
Message-ID: <20261229122629.3921987-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libcurl: set CA bundle with GnuTLS and
 mbedTLS
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When cross-compiling, the curl configure script does not look for the
CA certificates. With GnuTLS or mbedTLS, libcurl then has no default CA
bundle, and HTTPS fails even with the ca-certificates package:
- the certificate of the server cannot be verified
- only programs that set the CA certificates themselves work

Pass the path of the bundle, as already done for OpenSSL and wolfSSL,
but only when ca-certificates is selected. Without the file, a default
bundle breaks the programs that set only their own CA directory.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 package/libcurl/libcurl.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/libcurl/libcurl.mk b/package/libcurl/libcurl.mk
index 0fe0cf741c..fad83f035b 100644
--- a/package/libcurl/libcurl.mk
+++ b/package/libcurl/libcurl.mk
@@ -65,6 +65,9 @@ endif
 
 ifeq ($(BR2_PACKAGE_LIBCURL_GNUTLS),y)
 LIBCURL_CONF_OPTS += --with-gnutls=$(STAGING_DIR)/usr
+ifeq ($(BR2_PACKAGE_CA_CERTIFICATES),y)
+LIBCURL_CONF_OPTS += --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt
+endif
 LIBCURL_DEPENDENCIES += gnutls
 else
 LIBCURL_CONF_OPTS += --without-gnutls
@@ -72,6 +75,9 @@ endif
 
 ifeq ($(BR2_PACKAGE_LIBCURL_MBEDTLS),y)
 LIBCURL_CONF_OPTS += --with-mbedtls=$(STAGING_DIR)/usr
+ifeq ($(BR2_PACKAGE_CA_CERTIFICATES),y)
+LIBCURL_CONF_OPTS += --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt
+endif
 LIBCURL_DEPENDENCIES += mbedtls
 else
 LIBCURL_CONF_OPTS += --without-mbedtls
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
