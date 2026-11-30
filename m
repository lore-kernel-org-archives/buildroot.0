Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F878606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 16:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TWy8mtjR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D767040612;
	Mon, 30 Nov 2026 16:00:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7TUPapJ-qNeS; Mon, 30 Nov 2026 16:00:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CA02C40586
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796054402;
	b=kOIhNmIgQXikjZD7pBJu7PpHm+Vxfffp+kEqQLQUoVNdw081mAqQ2aS2ECIXXrF3YAkD
	 4jvMncmKWARNxfNUE2gjE7iKyMfFbJ8rPjVrM4F9UwXmsj00lUcWAGXMuCQfrbx5CCoaf
	 VOOGuCnCC3RyaA6adA8+U4EZEVW4ttRhbX/7/5EJWiuaSVwMZnIWOoLjOeh8rU4/3UBU0
	 V7bazZ1aBn1h+u/N7XgGXFUk9lIJ/o7s27wn50NFtuiCfG00wcMZuUrv+7RImxjuTTXYA
	 aXU1fM7eSLRTQNFU9GucrX2dmuV9QKDz6TDWBi6sXySa0+ADeAF85cfg83UwjCX930w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796054402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fPPfEopQkwvmleXhBLjBxgv9XbJ3wUuqPck6qU3tJ8E=;
	b=HPuH3V3gBGRzL3NJw6XxvJhauREJ46LHo71I3HPn3l366k6sWIjO2z9BLH0w69/d/R/i
	 W7vok7f3/lw8YaSTiNDVErT1g2zYGKwHQHj/P2r3+4DqFLI2arD/nERUlRswSRK5hSM5K
	 TgzSiulCqTO+v7VhUzHBHawqabeMnXMOlkVPV7nwAXW7kFQ08Ssgu3i/BXxW1Ie2Xc4j2
	 hb26g5QkKHAsR1kYID1/6Hto66/c5RnGyPDzTXBp1kycQ+KjySdki/QEwX2uca2bQUdHc
	 hOlKpBfJ8SdcyiwPuNEmnGUT+Q/m7TrUrsvhbTMW6AJ/T99kAuyZrXarRtSsxjFXrZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796054402;
	bh=fPPfEopQkwvmleXhBLjBxgv9XbJ3wUuqPck6qU3tJ8E=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=TWy8mtjRDlzK+kvogUxaxuB4X/uSYlg+pmKD81NX7kCayL7wBrV2TFBbRvUqZ9spO
	 34kz5688Km4pN19wPg353SEOTEP4gItJhtDrqDlwOfCdcoB9If2lrkeIm0bNmP27bW
	 XV3qct3CkE/OtetuaEIfa0oKv8JZDUbtGHgkvz+3lFJoSadrdhwL1IkjcB7fQS9OKu
	 5UlEIA43GfJlf/GfkRogOPN1gqLVOCqo3xmfa8e2Jo9qU8FlQxHsKFgQUZHSra4Ibz
	 e4SDiZI4E3HSeJDTbA7uk61ibb0miPl4WkB5y9pSqHxw3tDLKssQl2u2y4OlmlWuKL
	 5akoN1245bxhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA02C40586;
	Mon, 30 Nov 2026 16:00:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EEBACD1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:00:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D7CAA401FE
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:00:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 67YQ74V9Se2h for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 16:00:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3C0EA4016D
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3C0EA4016D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 15:59:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 66C961814BE; Mon, 30 Nov 2026 16:59:52 +0100 (CET)
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 16:59:12 +0100
Message-ID: <20261130155914.3728278-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/sdbus-cpp: bump to version 2.4.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Cc: Sergey Bobrenok <bobrofon@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

changelog:
https://github.com/Kistler-Group/sdbus-cpp/releases/tag/v2.4.0

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
---
 package/sdbus-cpp/sdbus-cpp.hash | 2 +-
 package/sdbus-cpp/sdbus-cpp.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/sdbus-cpp/sdbus-cpp.hash b/package/sdbus-cpp/sdbus-cpp.hash
index 839757cdcb..378ff36fc2 100644
--- a/package/sdbus-cpp/sdbus-cpp.hash
+++ b/package/sdbus-cpp/sdbus-cpp.hash
@@ -1,4 +1,4 @@
 # Locally computed:
-sha256  3a289eded586c26d06c1387de72c7bf7c809527a70d51ba6401fe61059b19626  sdbus-cpp-2.3.1.tar.gz
+sha256  83aa631f6a51646ef3e7b12bb0d2705ae2059ae96c593d493621f27da46338ec  sdbus-cpp-2.4.0.tar.gz
 sha256  20c17d8b8c48a600800dfd14f95d5cb9ff47066a9641ddeab48dc54aec96e331  COPYING
 sha256  a1c9e75e25d8f2ce18017c88978edab2f0dbc7814ad0697d4ff2e5e59959f657  COPYING-LGPL-Exception
diff --git a/package/sdbus-cpp/sdbus-cpp.mk b/package/sdbus-cpp/sdbus-cpp.mk
index ad5f999c5c..972af8907a 100644
--- a/package/sdbus-cpp/sdbus-cpp.mk
+++ b/package/sdbus-cpp/sdbus-cpp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SDBUS_CPP_VERSION = 2.3.1
+SDBUS_CPP_VERSION = 2.4.0
 SDBUS_CPP_SITE = $(call github,Kistler-Group,sdbus-cpp,v$(SDBUS_CPP_VERSION))
 SDBUS_CPP_INSTALL_STAGING = YES
 SDBUS_CPP_DEPENDENCIES = host-pkgconf systemd
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
