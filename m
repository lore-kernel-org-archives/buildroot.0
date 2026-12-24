Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A643606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OCV3Uv9e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hOyZOqxM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 414C760B59;
	Thu, 24 Dec 2026 08:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dl__0b9TWa_s; Thu, 24 Dec 2026 08:54:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D342F60B16
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102492;
	b=fzSTGnemGaem/L+er58Ez4NTONUZ3fE7jOhkoarHMX6SpL+Q5pwJbG8UacL6lc6juJDN
	 dMDb5BT45eW1uzp7UhudrnVsj2lCnferLnUFreA73dNi3mbFfA/yGxZ4fsZbLayr7CGL+
	 qzNn0sjRoF0fTPuBZRNK1NbU2091Ox4XBrnliB8kluHfX88aEkTuqIYD6CzhJ1Hu3D/Yw
	 1pS4a5rsSioBieTvJnHyYM1gb7t9OSuE/J37YIUre2UG9sbCVDk1ZWsBopltxu4D2Y3j8
	 UfamhKkflxqMwDH4oW2b/FDICiOrIWFHs8XHDvT/Qn5AUqx19ZL0bAsRnTwJSMimedw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102492;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eYqi4ooyXPNNoLG2FgWcZk6MziEVAsmKoWi7Tw8aVyU=;
	b=mxh5cMyQLdCcDowarMVFwcJhXfXd7tVHMOHEDYNt/Dli4+lasBBTyXWTfOl8L695SI52
	 YvhosT5EWj9+uph3WoCMnFNELroc5Nlj9SG3Fx4xQ3951QIEZmLpdK3CAwvHrhiCFhWkV
	 OePrjJgeYsJVJ5iMenJqGh4ypcH/lbYw6po7dKO2yvvPqxasKMdtJnYBdphJRGlC74HbB
	 tmJe3oiFe3ijRNJF5dZLjAip/XNwWAKvohiTKIkIbMIev+KlLFwAuN+xWm3PUFDWfJHQw
	 hzKH1LphMn1FKeMCA3R8t/a2R82VESbNab1H0dtRYf3PFcLB7Ied4Nkvk/HZ+eCUZpg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102492;
	bh=eYqi4ooyXPNNoLG2FgWcZk6MziEVAsmKoWi7Tw8aVyU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OCV3Uv9eTmjlQUaYK3LO3QR+D1KhWElliHcU3P+QQ1M4VAokc5yDIBF63AF6aLGim
	 ywVSMQoSp6oUnzn7A5gW4QPKVA/5DfO4sToYykDkc6gT7D6/gZQVniNGq3wAynTd+A
	 4nLbosCC/3bxvrW8k6sEsFrLgyWCXgcPEQUmmL0s+pYgHvtJRPGgNXzgSjMANS2mhg
	 olPPMwYIhjLZm34p6WXZyDH2wg0/kSUR9ex5jV5S979NevDwlV7oJgqOgpmJGxZzib
	 6YtezxRQRdkolBxWKuG3r8OVdthLObFlOGX/yISCqJzbNrpatW3WAa3KEux2gXFTDX
	 RO43M0HoZ7b3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D342F60B16;
	Thu, 24 Dec 2026 08:54:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B0DB1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 20E76810B0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lsdmvWWb2lM7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 69A80810A3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=hOyZOqxM
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 69A80810A3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:54:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id geawxK39piOfWgeayx7NA7; Thu, 24 Dec 2026 09:54:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102484; bh=ddV00EXhGlFpKtcvkDoDK3H7Z0BhxPMLUj/Mn5kZyvU=;
 h=From:To:Subject:Date:MIME-Version;
 b=hOyZOqxM8LBDDHvjEjbub7BzIaJt8dKTQQwgwNb9zxvipjgX2wFShSNi1KrQs2aLP
 xifhmnM0bYDq3g49f45Ch91oQEEMxK2KgQ5kbxvgwZANd5YTCFbBs3XD3gofwuExzQ
 +Tl9gHLWo//G5DLwWC9jKLkJtnFZ7xXrIo4ykNpZGC4oMrL/+XyDGHg4BlFsrm6qx6
 iMMfQuOMCQZ3NImsMF6ExEmfChUOthC7HwwoosEhP3MS59l0dKo0kOHgcUBOKjyvtv
 h7lvEBK5QZ0e7tEfMQrdNlGU3X1kgCVUvGFfixoCT1/s5s+aP6yPnlP2TuYZSCkIvP
 UCmVcvLfyluOQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Thu, 24 Dec 2026 09:54:39 +0100
Message-ID: <0fe82e631a26c5fc4e8402c65e96f52fc5a790ef.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOvXCfWMKqNDH4u/khVuDC+8JM92Mbfbd4WP/4OY7Kn6hfZkt8jhqYd4IN68A4S97ZcOofHHk4TIIQ+JmAgPih1a2DCRk3R8widc4G2zD5aSuACUTK7C
 2Hva/qxl8+qGVLFiorjXvJ0nbCnw+UWfbTnR3l0yQPcw3rBtGNXjHMkdF/eHORHiyOj7lQp2fB3C4pXx8bFuv9akiQhnyDmOovvgJcJ181E3IXSV+M49f/Kj
 Qs3XQWxXVZ5g3C9T0UtZ+g==
Subject: [Buildroot] [PATCH 04/10] package/libyuv: disable NEON with the ARM
 soft-float ABI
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The new CMake build defines LIBYUV_NEON on 32-bit ARM and builds the
NEON objects with -mfpu=neon. With -mfloat-abi=soft GCC does not define
__ARM_NEON__, so the implementations are omitted but the dispatch code
still references them. This breaks the link of yuvconvert.

Define LIBYUV_DISABLE_NEON in this case to disable the corresponding
dispatch paths as well.

Fixes:
https://autobuild.buildroot.org/results/00859e5634aea34ac7affa4604833faa0b7df99f

Fixes: 92e1a1552234 ("package/libyuv: bump version")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libyuv/libyuv.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/libyuv/libyuv.mk b/package/libyuv/libyuv.mk
index 676a95c3d7..ccea90564b 100644
--- a/package/libyuv/libyuv.mk
+++ b/package/libyuv/libyuv.mk
@@ -12,4 +12,10 @@ LIBYUV_LICENSE_FILES = LICENSE
 LIBYUV_INSTALL_STAGING = YES
 LIBYUV_DEPENDENCIES = $(if $(BR2_PACKAGE_JPEG),jpeg)
 
+# CMake enables NEON dispatch on ARM, but -mfpu=neon does not define
+# __ARM_NEON__ with -mfloat-abi=soft, so the NEON routines are missing.
+ifeq ($(BR2_ARM_SOFT_FLOAT),y)
+LIBYUV_CONF_OPTS += -DCMAKE_CXX_FLAGS="$(TARGET_CXXFLAGS) -DLIBYUV_DISABLE_NEON"
+endif
+
 $(eval $(cmake-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
