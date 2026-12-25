Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B94606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qA2zqi3j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A1TgxgBt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5AD4A80DEC;
	Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hr9I1r0-6m21; Fri, 25 Dec 2026 10:21:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7789380DFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194080;
	b=WXNjm0XiRBpol8wLNsTGD78XKywiGbjb8J4yaWGnijNz8v/aH+ZC+fwX2tr3TNMbAvDh
	 5bWfkoQt+7OW/q2BfNNcD2UAJQKRhVJMMg4DAZFtfihQ+BYByDv4tPCUFIBTBUis1EVP0
	 Q9zJlSoOrDbDNZ4Mapjm05+usEP9mjB3Ly0tpIgyDWNniN9nPddOVEV8Pas8J0EoAYUiR
	 5TiGqU9hliFPC/SIykoi95WsC8UEC0pDCGTQSh7VLXy8/QFLLt8GjuGxnNmQM4rc09FK1
	 wsFGufNa5cfv7HH+JW8XOP1QtkZn2rMMd3WWNr3/1WNaiwzCULbPew4DbHMu7TYbkdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zMM/jUHmHEZdZcElA6ajkX4lcdSwXixEGnweuBhcNE8=;
	b=f0wTi9ghVvGIjQWyViE6j2oKxYlCtdnM7bp6bKkkWiu2q1Voe/tkPud0YAjWbwW0Loc5
	 6SgJguFTFo88CRSnkKH1IigeD7zcT+6PqsbOxa6/09SlRZBTyhOzrk6C7Ne/MMTiE+n5r
	 asrKS38E5wRuJ1fLgOqMGw0Ib5LpugpWqa6DNE+Ogm4MO/iDg+fS1MOiRSKoSkMOzBjzt
	 LAM8wGZd2BB+2J9MXNOKy7wk1tXilN4P/zakqFIK+KpqSwXjWdROV/5lBQOUE2PnQhk2Z
	 2N6qNJJAj3IBVklCLGDYPksgq8Hs8gGOkE55nrwW648gdkuazfBAIxqvXiUeeVf5Tag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194080;
	bh=zMM/jUHmHEZdZcElA6ajkX4lcdSwXixEGnweuBhcNE8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qA2zqi3jcLEoIEditm4dSrGNGOVZ0C7Hjs13W2jBAaKBw6LtEbJggO6lYj0MS0KxT
	 VxF/hjD1YJ9Gv1bWIx4FLT3VpA4WLAYDp2oF8Owinz9tqDz2ArOzsd/WvxA1EKzQhM
	 /M+HOp+AW+d+kss6X+P0ud8BygFgJosbBqOoSN5m/CxaSGHZ1oMQNgkWJCaKamhjKk
	 Fj9dI1OnrmyX0UqbfwWBtKct++rVv+SLxizaEp+Ho+P/U7ryrciOBQtZ0Zg/uc9p6w
	 Q+8jO24FrdLjBpWSZ/RLgDXjBueEBisD/ygV5okMadNcdU4Zr9/YTiadPbWyqpxM46
	 sUSLmnlAsxVsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7789380DFA;
	Fri, 25 Dec 2026 10:21:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6356E3C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 548FC406CE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FAmAKTT-wbvl for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 13D02406D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=A1TgxgBt
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13D02406D8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:12 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QAxvmm7ct6mh2QAxEiYT; Fri, 25 Dec 2026 11:21:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194070; bh=zEAf0HWhEoplR2dSi5qyTUH7l+5zzqso8A3hvG0ZrEE=;
 h=From:To:Subject:Date:MIME-Version;
 b=A1TgxgBtWmICjgGW0zpCe74NG9S9q/T+oO7ViKse3HuL+dnIg5WdRWeMrePbR1JlM
 vWF9i0IzKDOCOzqHzDxnMglVnmrnqafcnYLfQEumqO/yKDqXPO33fNt0MNxokbwXNw
 AyMj0viI/N/GfQvtlyHNCupCVgL+4M4pq0R/MlkiU8l+FhctwAGQbenB6rxjjDp4Am
 OwhBnRl6qRPe1Y57kX3isScjHrC3ij+azhM0e/0qw9xgpVxYhPbR/P3COrjNWQb6Tq
 D4z+KJU5Mh5wX/4Mf71ItsoeIefH9LXwNqpVvDldtQjy8JXRb2E45RZHdfsb+3Zhcy
 7K+DNJ3YBTLnw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 11:20:35 +0100
Message-ID: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIQ6aAdEW+NtZswSmCpmvR+hZaXwRkV6gxTxFbMgbJoCbFayVdJGNNd862zziSNuhsKHsEJsd1+plksAvgCnNwiJ2O8QBNn2kcB8cdP/vOPGKp2AVSqK
 3aIas568oPTwkAufZpZYxxWToO1gOXDqIXjEDKqEW0SmDEfzV6+yy5oP1LxEsOcux8dLfMZXSARborsTPia+U7LMxb1Quep4DBvuYbjPvVc7y6ZYMm1OmZok
 NtxrA5dHgaYM7ZPUbNSbuQ==
Subject: [Buildroot] [PATCH 01/10] package/trinity: fix x86-64 build without
 optimization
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

The 32-bit syscall wrapper uses %rbp for its sixth argument. At -O0 GCC
reserves that register for the frame pointer and rejects the inline
assembly. Let GCC omit the frame pointer on x86-64.

Fixes:
https://autobuild.buildroot.org/results/fcaa2bec4d4d47d3fa730f6330759c2ac97f29c7

Fixes: ae326e335141 ("trinity: bump to version 1.6")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/trinity/trinity.mk | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/package/trinity/trinity.mk b/package/trinity/trinity.mk
index d236c188ea..009c77dba0 100644
--- a/package/trinity/trinity.mk
+++ b/package/trinity/trinity.mk
@@ -10,8 +10,14 @@ TRINITY_LICENSE = GPL-2.0
 TRINITY_LICENSE_FILES = COPYING
 TRINITY_CPE_ID_VALID = YES
 
+TRINITY_CFLAGS = $(TARGET_CFLAGS)
 TRINITY_LDFLAGS = $(TARGET_LDFLAGS)
 
+# syscall32 uses %rbp for the sixth system call argument.
+ifeq ($(BR2_x86_64),y)
+TRINITY_CFLAGS += -fomit-frame-pointer
+endif
+
 ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
 TRINITY_DEPENDENCIES += libexecinfo
 TRINITY_LDFLAGS += -lexecinfo
@@ -22,11 +28,13 @@ define TRINITY_CONFIGURE_CMDS
 endef
 
 define TRINITY_BUILD_CMDS
-	$(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) LDFLAGS="$(TRINITY_LDFLAGS)"
+	$(TARGET_CONFIGURE_OPTS) CFLAGS="$(TRINITY_CFLAGS)" \
+		$(MAKE) -C $(@D) LDFLAGS="$(TRINITY_LDFLAGS)"
 endef
 
 define TRINITY_INSTALL_TARGET_CMDS
-	$(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) \
+	$(TARGET_CONFIGURE_OPTS) CFLAGS="$(TRINITY_CFLAGS)" \
+		$(MAKE) -C $(@D) \
 		LDFLAGS="$(TRINITY_LDFLAGS)" DESTDIR=$(TARGET_DIR)/usr install
 endef
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
