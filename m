Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748E4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gzn59uGf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=b4tKgIyR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5058260B1A;
	Thu, 24 Dec 2026 00:05:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S_nRxhXMvyHg; Thu, 24 Dec 2026 00:05:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5B38860BA4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070736;
	b=ZLYU7xqKu2HyWpCrMskfku5197i6r2gJYc2qIOjcGgD6jtm8vUsHo2gfMQkecNcXxtVQ
	 HZgVDwDVHS8AdOWnggPRxhwWqW3jpfhehWTPm6HtkIzwTdAbjwT5rjm/tc4gtODuclHW2
	 cCg88wNNDcanApajG46iMjBtbQgwRKZfuAgzToQDS4ET2KV0X/eVG7dYAyld+LmC8miFm
	 iDMVCgWrB7TeSeQ4y3Ju/VoegnfXJG7bqNcvHRjML0WmOzQSkMCSWfk/XyKQLLc3EuXFy
	 0QYDadkEk5Yifc1e5/x0IyaInPOwN5M5L/wFuymHIp+nh3rmxYqf1LfRXwS2xrlZlMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070736;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=l3gb6vC0dxCA9E1ZpgjaTVh5n8GT/wR/UDxhJNrHwLY=;
	b=dfdihMl8UpuJzShqpSJhujEY6D1nD4C3lNG59AIU+IvyMkAZGPZRvDLmeTTeu0hg3Ab0
	 43L8DfZVfk/1r+ysrGxfVQ6r8h0D8Q758wKCiRLtmyg3yEYlkTwkrR7EY1KBSqTIuCaeK
	 LcYnOBncTHYit1a7zm+qXn/Eb3cXh2QcoVWHtlHj25z8+FdFzAocdMm197Jk9QKnu3Ia4
	 feh0yXa6CCGyBQDAF7XYpThhOYpajMXP/jXMSoWLHxDYhuaQSjMw3jLvo5CU80lPqzBpN
	 /ycMI78qilcDcRda2uiFFaadvIOs2mvTJNCGcSHVF5nnBQpGw3DA4kOnJJPlHubimsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070736;
	bh=l3gb6vC0dxCA9E1ZpgjaTVh5n8GT/wR/UDxhJNrHwLY=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=gzn59uGfTVCc0Ajbd1htMsw8+Y5D5GS0LGtzOtDypT3T+y9dU1pw1gXhq1q9iFJ2/
	 md3dVmG9ej0bvTOBTYJA+rEWJiu6n5wGHInA8OiDzwSqAUjqIWVslK/CwCihh7n5GH
	 if55BLjUXNASwkJsfs/xFBSfllIwZvcTvL3yQPD823CFwGTg1jMwP6xYVCcGRQAWwa
	 PTj7+Sgor4ayvjvBYmKdsfHc8713DA4zx5yl86Vt4Fcq2OyJ1c1J2aGYwvGxf/Nla4
	 0KR7eKRSTW/LMGZRWQxmW5IGIEByxWksVCWGMSTUqiw4rH+s6rqv8dg3OIBiAswzmo
	 G2CqpjmnLbjUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B38860BA4;
	Thu, 24 Dec 2026 00:05:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E51E32A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CB8D2400FF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lxww3cfHz3nt for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7CFF14008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=b4tKgIyR
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7CFF14008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:32 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWKoxqBHnkTaPgWKoxQvEZ; Thu, 24 Dec 2026 01:05:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070730; bh=D5Hbn6g+GW/SpdVQ1RlTsJzofWeqPW8OucpoJpKOgyM=;
 h=From:To:Subject:Date:MIME-Version;
 b=b4tKgIyRmZOsf2C3tNVfkdxsmVg1E9tAmRJcicO0NSsKkqAbYG4lCE2p147L11ybS
 Ex1q95a3jnMfIC3L2m6tGTS8WU6JWhNdog+hwr74MMvA8afGcOKgSZAs74La5du4Rs
 KOTQEdbuoYgLSHMvMLobvrU3G+07PLHoTxIvvXbCBw5vfwen13K3ijFMqbLVtRdDON
 D4KXVTghCnYkpw6OOZyUghFpb2L1ev91VNd3GCIwcRb+m1aUA4kk9sy+GsfrZCXNTJ
 DqFuEUVGmFT8QcQHmZUSrbMlGBEmKDtc/zC/uvOPGvL3fSZBH0NDtI6UEk/rc1YFNq
 2KNUmtav7/Dyg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 01:05:18 +0100
Message-ID: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMStFvtFywjAvi5YrK8THrLoBxmlJnL9I5JqsaJhGI2qHgPckhN/9sY9Pvg4/jZgwEw71YBINxYQpNXzXf1hzWneC53AleWIz4H32rJpFayR6iOQopxm
 GpyceD5uZsf/+oCR1Il2Ny/mbs9+9u8Z1a4VGxefuCcwxLzerziWfLddy5XW+p5U2creC+lX7xJpxBpzVZgnk7Dt4maVkyDc4PGAXhQ0ku0AaP7gYx+9mOwV
Subject: [Buildroot] [PATCH 01/10] package/duma: fix build with glibc
 fortification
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DUMA defines its own memcpy(). With _FORTIFY_SOURCE, glibc also provides
an always_inline wrapper for the same function. GCC fails to inline it
when compiling duma.c.

Filter the fortify define out of the C flags. Pass the same flags to
both install steps since the upstream makefile rebuilds objects during
installation.

Fixes:
https://autobuild.buildroot.org/results/16685b70cc5563065efc50c269e60a628d4906aa

Fixes: 20a4583ebf7f ("security hardening: add RELFO, FORTIFY options")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/duma/duma.mk | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/package/duma/duma.mk b/package/duma/duma.mk
index 80fe8a5d64..7f01e25dd5 100644
--- a/package/duma/duma.mk
+++ b/package/duma/duma.mk
@@ -14,11 +14,16 @@ DUMA_INSTALL_STAGING = YES
 DUMA_OPTIONS = \
 	$(if $(BR2_PACKAGE_DUMA_NO_LEAKDETECTION),-DDUMA_LIB_NO_LEAKDETECTION)
 
+# DUMA provides its own memcpy(), which conflicts with the fortified
+# inline implementation in glibc.
+DUMA_CFLAGS = $(filter-out -D_FORTIFY_SOURCE=%,$(TARGET_CFLAGS))
+
 # The dependency of some source files in duma_config.h, which is generated at
 # build time, is not specified in the Makefile. Force non-parallel build.
 define DUMA_BUILD_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE1) $(TARGET_CONFIGURE_OPTS) \
 		OS=linux \
+		CFLAGS="$(DUMA_CFLAGS)" \
 		DUMA_OPTIONS="$(DUMA_OPTIONS)" \
 		HOST_CFLAGS="$(HOST_CFLAGS)" \
 		CPPFLAGS="$(TARGET_CXXFLAGS) -std=c++11" -C $(@D)
@@ -26,12 +31,14 @@ endef
 
 define DUMA_INSTALL_STAGING_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) \
-		OS=linux prefix=$(STAGING_DIR)/usr install -C $(@D)
+		OS=linux CFLAGS="$(DUMA_CFLAGS)" \
+		prefix=$(STAGING_DIR)/usr install -C $(@D)
 endef
 
 define DUMA_INSTALL_TARGET_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) \
-		OS=linux prefix=$(TARGET_DIR)/usr install -C $(@D)
+		OS=linux CFLAGS="$(DUMA_CFLAGS)" \
+		prefix=$(TARGET_DIR)/usr install -C $(@D)
 endef
 
 $(eval $(generic-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
