Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FA7606A334
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nX2kPLzg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TjdsoUMh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 221ED405FF;
	Tue, 22 Dec 2026 08:40:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 18GmQKh_f1_8; Tue, 22 Dec 2026 08:40:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2C254069F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928825;
	b=Atqn5aLF+brz7F66gK10YG7L1pZ23oRepTWStmP2WLarjLBG3XvENP3mIugqraU5/BbL
	 wFj6VstfX5j7poUxTKgGfYB08PJBQgN5U7MApVIqcEFzR75XDaOZqNvnqJg0Fh5NMlnj8
	 LuU0i7KFksU1stWiIW3w7ReYXl1udcvMSyfQjFWlrDe0+79iHZxqLAXiPxQMknDdCd1Yv
	 av/x6fzEv8h9M4v4SIk9Lg/NKYP6tp7Leeu/mHWmee9bgMl6a1Z+vD6l5vH7L3wV/eKzi
	 LHUNPE+99knHsOmNgo+TAY5Lt3YJkOIKXplRLKoYMorxtotBU0p4rrhY5xgSlt7NgLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dYxqBHQQKQShjRz/oaFiVtTxH/CrZzcxWLkT1oEOvv4=;
	b=YR4FARq+ZXbxuytboPLG4hX4rGwJHYow2lJhtmbPnEiIVeiVbGm2PWHoK70A/oAL1igf
	 QdwvcHLLwof17y/dcyeFIPgy9TDMSkHu6KhSip6iAfVrRJ2pivmw/IqH/4fmyywz/JagE
	 QothQBOEKyRvwLsOnOlZv6bRFRkigO/0+toSdJesSdtvjuLSZramhBCRWRn6//jidQfgh
	 S+teggruObL4o234SS6tPDGTTTk0JyJpUqixvhrp5OfSXCB5kxzFkh12jD+39BAsF+kRd
	 O4zVkbSLBVIqaSveDMEHJzKRr4CTq9w8sxYE9y2zDD1R4GTG4hniSRs/LEW8ECFFXgQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928825;
	bh=dYxqBHQQKQShjRz/oaFiVtTxH/CrZzcxWLkT1oEOvv4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nX2kPLzgiHlAWcHCwCwSbxMXXAQhkX9MJxF9ivMMGt62irm6da9mBRi+7g3yxRUtJ
	 oTkcg53Gq2qX/iCYzE2dj1kElxcuHdDMBvIb5GCXuDt+fQ7wfq5Gro9In/Euz/oxQD
	 JVQGDm7Yl4PJA3E+ArHiFzXJ9QIS0kV1FK2rbyDjaX0/2AU0mZvE40i6/jhvIEAhzM
	 JyLG1xduOWVS94gNnC7BJebpSSK5ZGh3VwFsKCv+FhXGyT7OrnIx74BP5BC129Oq79
	 kQtQ5qwv8PJMWWM01inllchVSngnvNUiDL+waVKQFR0Ni2+jCAwTZV2p4Ap7KghH2d
	 wz+9yJB/uTVqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2C254069F;
	Tue, 22 Dec 2026 08:40:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C0BC1A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2781B80DCA
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y4fMf-rnchaa for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17C9380DC1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TjdsoUMh
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 17C9380DC1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:19 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPsx6cqLtleFfvPtxIbN6; Tue, 22 Dec 2026 09:40:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928818; bh=RFNQ3hJWBpcxs8pKF949ZOdNI6arKpOoSIjHW9nKe5o=;
 h=From:To:Subject:Date:MIME-Version;
 b=TjdsoUMhbYQp2lHwjWGycTfhM3bcncMfOt6TrbrXPDh9Xp4YRJh8vHR86P1WUFjgM
 uRJcJlgbmTmEVApKeVuj0l/o1uBS74/RQeS4k2PUNUpXQYlL36WwRLKSCetxPhiBzH
 TMosfE2BFWe/RuMqGm5rTfWfOEVCrCj6Bdoey6M+HfkSqgVW7hy2prH45tIss0xfZD
 Yy/G4OKpu16UAeinj3I6gbv602m3g8BgpGexsoMjzO74pb2Ob0eL69wtQ6DyHyivGY
 ryGQVGUiWgMni9K9cXB9cycSB1ZRdf8WpRuxSaktvj+nuD5UpXIwiPpKfPgrYHVlfE
 4FvstedLVQ/2g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Alex Michel <alex.michel@wiedemann-group.com>
Date: Tue, 22 Dec 2026 09:39:44 +0100
Message-ID: <20261222083950.198742-15-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfK7ngx4kL51SeO5MkRWUrbwZaEiancJMyiAOi310uRSE/MCwrmhDiV6KSenLp1Y8lBEAVFhmlupoBYINSlo5PnCKrUQlSLX+G7vRMJKlk88qoQIOJmb/
 C2KYTSKALL17OfOwDChUYrdoyVYnqjEJb30OG5hzIxuyjuXKtl7N7Kc0+aJnnAKuIuus+3P92vVp+esoUlL6N6a4jQaOQJFGgd1+/kUc5IKAZWbxfJ6I8dQa
 oG9TQpGxYXk8uWeRMQOkZLdPjy7FkC+XUF4PR/3uyvo=
Subject: [Buildroot] [PATCH 15/16] package/libzenoh-pico: fix debug build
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

With BR2_ENABLE_RUNTIME_DEBUG, zenoh-pico is built as a CMake Debug
build, which uses -Werror on Unix. Since patch 0001 drops the -O0
upstream forces for such builds, GCC then reports a false positive,
turned into an error:

  src/collections/string.c:208:5: error: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Werror=stringop-truncation]

Add a patch that drops -Werror.

Fixes:
https://autobuild.buildroot.org/results/8aa8ed3ffc547ced61f662709c4bdf2c14a6b0e7

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...0003-CMakeLists.txt-don-t-use-Werror.patch | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 package/libzenoh-pico/0003-CMakeLists.txt-don-t-use-Werror.patch

diff --git a/package/libzenoh-pico/0003-CMakeLists.txt-don-t-use-Werror.patch b/package/libzenoh-pico/0003-CMakeLists.txt-don-t-use-Werror.patch
new file mode 100644
index 0000000000..d46954fd5a
--- /dev/null
+++ b/package/libzenoh-pico/0003-CMakeLists.txt-don-t-use-Werror.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 00:40:05 +0100
+Subject: [PATCH] CMakeLists.txt: don't use -Werror
+
+Debug builds on Unix use -Werror, which turns any new warning from a
+newer compiler, or from a different optimization level, into a build
+failure. For example, building with optimization (see the previous
+patch) makes GCC report a false positive:
+
+  src/collections/string.c:208:5: error: 'strncpy' output truncated before terminating nul copying as many bytes from a string as its length [-Werror=stringop-truncation]
+
+Drop -Werror, so that warnings remain warnings.
+
+Upstream: N/A, Buildroot specific, upstream builds debug at -O0
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 81cffe8..3aa1ace 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -94,7 +94,7 @@ else()
+   if(CMAKE_SYSTEM_NAME MATCHES "PICO")
+     add_compile_options(-c -Wall -Wextra -Wno-unused -Wno-strict-prototypes -pipe -g)
+   elseif(UNIX)
+-    add_compile_options(-c -Wall -Wextra -Werror -Wshadow -Wunused -Wstrict-prototypes -pipe -g)
++    add_compile_options(-c -Wall -Wextra -Wshadow -Wunused -Wstrict-prototypes -pipe -g)
+     # C99 pedantic doesn't like struct anonymous in unix header
+     if (NOT CMAKE_C_STANDARD STREQUAL "99")
+       add_compile_options(-Wpedantic)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
