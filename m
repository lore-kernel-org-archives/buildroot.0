Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6BD606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z89KZvVP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=itSBrX4e
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EF6B80DFF;
	Fri, 25 Dec 2026 10:21:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2EsLd4ubrZT8; Fri, 25 Dec 2026 10:21:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7D42680E96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194090;
	b=tDlr6X1VJhZptEFU526ZuYjOQIZrxl6VKfkgRS4oZGwaqsHFfhsz2aEhGOv3K9uS4BwS
	 nEMXFGKsYhUDi2Z4BqPpl6Bx7StbmP7/sx/P/qXqKl7tY5t9MwKZaU4AcRVywFEDsSV6q
	 gPj8O+AUUSwvmqsmpYOgR2iawzK9eyVyfwvmpB8utWh06x1JC62Jb7b7NfIXnY5bBHRJE
	 Di3AyujrogeI8b0SdUlN1Pt2+wUiB7WWnZxzdNQT85WKYl4vhvZpbyjC9wi6AQMp69q1w
	 r+XlXipKF3xeWEQr4OXpd+ytKZeLjIJitb746fzK3Sl4R3ufVGJuZjqFqX1276rqZPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=I0qP8thwRZjo35totxlsT0Ni74Vg4eT59uR/rrSgJko=;
	b=LScYuZfqEbn5Ptv5yxmYWxCRMn3jAllYhBT8HgAPpND0O/zKVxhXDr3dVCuKvOPsrOZR
	 JJCnANME4il+76D6W3pCn2u1RwvtDN6iqR37JCdyH2gnAv78QTuoQEKRLC8E/UW881d6o
	 zZ584ra1wv8py/Ffc3zjfz/EJxgMkBiPr1OlaeWT7uyQmPR0VtaMi6T8hsi7Y2z+mebAq
	 OOVGLq0zTwN2bNXhT7bwpeWK1rbqEEAkALfdlGkQmIZKG38TcPU33LT/j65CyxlkIy4ee
	 r5cS1Zj0BPCL0elYSY37UWihcJImD6gDE8fiMnhH7rVaSQtlKzSpRFAhXb6C0HOQGxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194090;
	bh=I0qP8thwRZjo35totxlsT0Ni74Vg4eT59uR/rrSgJko=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z89KZvVPoeJhutLJYD4spV/2yE0soFlyFoCimoHNovgDLDCFCDyDiO0BUobBxqukO
	 d5P5cb68DDcxfp/bXaVMa82bhJe/qRcaVo0IYHRnys6JP8OH5UmB5p1alYjZ/cc1zn
	 Ovh0qWD1EgLKA9B19RHt2E6kDLEHQr8jsC4u3U9eNwX2ooTk2R0T4L15uLvJAetUaG
	 vw83RHLxfnd83Qiw05/iQt23NGLRi/VMFez2Glax60ECj/fJeEYy4e27r9VZ3epNIL
	 tzjpQwoAJp0uGVdrj5qMGsnBKPlRSn9jVmyT1bs+8kTEvZp5IlEhMZPws9WjEYKSPm
	 jMDLdAkGWemAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D42680E96;
	Fri, 25 Dec 2026 10:21:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4689A2A8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2937B6064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zk-gL6qkydgs for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0569760884
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=itSBrX4e
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0569760884
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QLxvmrdct6mh2QLxEia7; Fri, 25 Dec 2026 11:21:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194081; bh=kk8Baz0BY/oaTVira6PGwPK3yw2gdNv42UHHdtltH9U=;
 h=From:To:Subject:Date:MIME-Version;
 b=itSBrX4eIXkCkW+rJxGWTmsWiPmQm5yDuhVAxt1XU914aZU0dELLG58vf+3ql2wcG
 CprK9GGLbkJkQQV7wDwXg043jtGEY2A+m9/6SAFeGP21U77s7Rp6Y7XRNn3g5Lpz6n
 9dTmfQyDl09fl1+q/ljYYAfNR3t4MHDxukvKTo+nYaSwlUT3MpNHCZTB8ONSfSlchK
 /Nit22Mt2LvjFsOhMj09U8qf/7+DLwPhN7i5EH53nZ37vkFVPcK4JmbvcSbc04y6wy
 HUkuDygTkPGt88WbODoatk46CKy57gryHG/f8R+8NFSpAFpKYpN5qWl+KEgSSJd1Zz
 fCoCjj6nzmNRg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>
Date: Fri, 25 Dec 2026 11:20:43 +0100
Message-ID: <20261225102048.829656-9-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG8mUXH404L8BEcZap35nC7IxRuSoEt5lcDZMY5SzWTBIqoSus8JulQ7HGeHa/cXqQBs6mGpvp+n5P351BIDWNeBQ82qTgq55HOnW+QYnegoXFY6tkWg
 0sDZQ2tAJbfsncvg/MhWRKn6bIGWf+6D2U5JyK9hwRXB5THq17bxsqLXJnptrXj91oqIkU29YdoTDgKvcBsCK3oCDCuxVIZe9eq3x844OsISkh9ncmZceFA1
 vO+CfAp36hLI+nS4mtO7JtsazWKpN3o1BU/r2X2KvmQ=
Subject: [Buildroot] [PATCH 09/10] package/wpebackend-fdo: fix build with
 Rockchip Mali
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EGL client refactoring dropped the explicit conversion of the
Wayland display to EGLNativeDisplayType. Rockchip Mali supports Wayland
and GBM but its headers define the native display as a gbm_device
pointer. Restore the cast to fix the C++ build.

Fixes:
https://autobuild.buildroot.org/results/201c42dbf09f35b4b89e9221f94e0e7f54db1d25

Fixes: 994633108c62 ("package/wpebackend-fdo: bump to version 1.9.92")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-wayland-restore-native-display-cast.patch | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 package/wpebackend-fdo/0002-egl-client-wayland-restore-native-display-cast.patch

diff --git a/package/wpebackend-fdo/0002-egl-client-wayland-restore-native-display-cast.patch b/package/wpebackend-fdo/0002-egl-client-wayland-restore-native-display-cast.patch
new file mode 100644
index 0000000000..131fe8d005
--- /dev/null
+++ b/package/wpebackend-fdo/0002-egl-client-wayland-restore-native-display-cast.patch
@@ -0,0 +1,28 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] egl-client-wayland: restore the native display cast
+
+Commit 1123b61f49da explicitly converted the Wayland display to
+EGLNativeDisplayType. The EGLClient refactoring lost that conversion.
+
+Rockchip Mali supports Wayland and GBM with the same library but
+defines EGLNativeDisplayType as a gbm_device pointer. The implicit
+conversion from wl_display * fails in C++. Restore the explicit cast,
+as already done for the native window.
+
+Fixes: 0ef4cec63aed ("WS::EGLClient interface (#129)")
+
+Upstream: https://github.com/Igalia/WPEBackend-fdo/pull/210
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/src/egl-client-wayland.cpp b/src/egl-client-wayland.cpp
+--- a/src/egl-client-wayland.cpp
++++ b/src/egl-client-wayland.cpp
+@@ -41,7 +41,7 @@
+ 
+ EGLNativeDisplayType BackendWayland::nativeDisplay() const
+ {
+-    return m_base.display();
++    return EGLNativeDisplayType(m_base.display());
+ }
+ 
+ uint32_t BackendWayland::platform() const
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
