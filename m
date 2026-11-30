Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9942D606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 11:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fbAeSw1k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D30C606C1;
	Mon, 30 Nov 2026 11:39:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A1YqrD3Uh0mA; Mon, 30 Nov 2026 11:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33CEC606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796038751;
	b=UNOyrtmsMw3Uk+2Fl3L4zFfgKcoiqt5BTXSJktnsh3OYgP/UQLpv68Hn+JvgcSnaHcvF
	 l+cHGJZC/f5zZWDI5kWIiLqS8wVYyWPsy/SybwJjeXb+4QRBq6lgzxFp1+1H84YEFJVbc
	 fEb8og1WXu1jbx1r891aaAe5Y21BpAG8chRDE3IBq/ubiElyG3Iz7WfuvG+0F6HCPgAR7
	 TGEDKhgZs4R7IIRInCBuZxKrvNkYfuuKBRcVCZcfEKru6vxk1LWLbLJEqm9ZYMU6AGx5w
	 M+94regedXdflj1a+CietHjRU2Fzoe3QsOSBZYdNiQCQjV1pczFu9u86nge8h+YJ4yA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796038751;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Hhi/mmyZD4XJU8apGB7cu6sV5NTZNYEyjhCm3lhuP7c=;
	b=oOEYt7ps5bfbqFNojIBTYQGtBjYxHkOY52XGbvVZs5qje/7r2BkYwc/D26CMQ1soNzxl
	 zwDf6f6YRVKiduUSiwFwfEWT1/Ja7vzQGkcW+Wpet5s3Jh5BIR2F+RJHYpmswC1j+eOUB
	 lFy4yazom1E/iAHFpi8iLwP+qXp8puSLuSgefyb0z1VZI/imnsYQ1BFMxRSzeV/IM2d37
	 7bwRYsQg94DnfnCwJ6eb7TCCtOHl88whRsIB/JrkTsLBzSozUBfiwQy9PrmmFJK+BoGei
	 /WTrwvvq635HuAR4QuSquyv/fwSTy132b8fnnbXCCoLxcZLAMEOXgc/TcBmYjWa/nJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796038751;
	bh=Hhi/mmyZD4XJU8apGB7cu6sV5NTZNYEyjhCm3lhuP7c=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=fbAeSw1kks+f35gJD78SgpwiJf2xb3XSXwkSzpL4D8Sq9PvbUBa3YsTfxSpMYm6WX
	 i2kVLOqO4uzGNMiv6blOfkZbldoy2Cr5rB3Dpmu7u58XDMNIvnQmfYLTjfzUqdS5XD
	 DWg4b892ZC2oJ3pQUiMiSnQs0rzipT5Hc4sHqzK2CoqQhvStG/puaTX9YjJo2MvXY6
	 WYhdQwGz1Hdq0kbEonIbk4qE5mYBrDOiIh0fTruWkSpViY0w9c1F1SCOlM+MtH6P/P
	 hSHVDbJTGt1Z7qmgn7q4Z3+TTWsSGLPR5ykrZJ7NqMVka2M3kS/0r0/5YA4eUgZC00
	 /67WUeinbU/Eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33CEC606CB;
	Mon, 30 Nov 2026 11:39:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A1CD373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:39:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1BC694061A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P5aFHw4DChaN for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 11:39:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 774C140645
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 774C140645
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:39:07 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6b596afb4c5so12113244a12.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 03:39:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038746; x=1796643546;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+MeB6ehzHHcFhGs2GD+rPesfqRQDak3o+z9jyd/hdHc=;
 b=GNKM+nCXMcCa4Qv2OPZYJG9EBnLIxe2SK8ZSmUOGFr9UXoIqWvurcZvmxSA89jjm5O
 GQs0d8ZmFgY//0OqsR5Y1yuHRPmEdqMql2KwHNoyJySiJUVO8DttAC6Z0vwltIt+FA7e
 Qls/ldAcpGkKnJgolnnZky5X8buDT5gQXr4xWPcooijk0lZ1/cZX9AYVsSK6WhlHyycv
 KnihI0N/kMe5OjNG1rnndI2lcvBWxl7qIhGj6YAzyTOG8V29trDgef2ih/ng+6X+Ln7C
 IhxBd53fsbfxlQHvFhpqKwTHaDl74i56alQhMx3ox2foKJbLyEOxEwthYYhnqkEmJ099
 P8Tw==
X-Gm-Message-State: APuU4Z9VOKZzZCBActOAv9L2fjQs+5hPP1+7K8iezv+I5SrgFtfANylQ
 UMlRonFDNiGT08pKqPmOQtbyqxQbQDwBdPecWer389XQjk2ONPo8rHv0fv3Isw==
X-Gm-Gg: AZFdTZfMIDTHlz9APRUHIbXGzV5dEgxDuRrYzMFV4YGnoeqI2hz2QjZod+KUhmW6WAv
 VOcgby2G6UCFiBTBU3XqHpz/v01UdfGLjATjK15R+VkfMNZFEb8yHfXA87lfDTpFOU8pbbEInqc
 w3rXDvZ9uLYhxO3xtrcyJUOVQDXWxrTtpXbVfJOyMmyWlyy4Wu/EchEPyF40vY4i+coaTX4moF/
 aFHpAXDYcUT9znVYZileGwmi+uEOWR29CxpYXMqs796r0RbWd51TtXeFmwhVy3YZactC3U406Rc
 3DGF2wwgsafZWidXSSwNCl/uLfAHkym9+qsPZyd3Z2X+3JltI8eDDH8pA+4AMpYBgJpXZ6w+s+E
 3O9H9gDPmugvAhR1F0VScyWWumBplgBDI5lw2Nwhzm6cBR7582whNwNvWW1CNqyb1nLPd6psY7v
 twOW9+ZjCnmxfb5/VhyJP/g1Yzxa2EIF269NBPy8121ggxL4K1EyT+Ogr86SmVPIeOOK5Hx14z8
 oPrQ6fEp31RNRnclzvaZOruj1v6kk971+rA/N3kLJJyv2H/050DmxfJe0k5KGnIVusjmnvc7WzX
 /otnERuJhhZCGixJCQd5sUdV7VV70aO4ieAeB9dRXnuSf+J5PZUi+efQYv9X97E5JHlww5em1XW
 7jlwewNXxQYc5xuAY4SLI65Q2Li7L7w==
X-Received: by 2002:aa7:c690:0:b0:6b6:efc4:9ebf with SMTP id
 4fb4d7f45d1cf-6bb79bc4e1emr5930768a12.0.1796038746102; 
 Mon, 30 Nov 2026 03:39:06 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ba370fa8basm14602712a12.20.2026.11.30.03.39.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:39:05 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 12:39:05 +0100
Message-Id: <20261130113905.2362703-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/mtd: fix mkfs.ubifs/fsck.ubifs build
 with gcc < 7
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Brandon Maier <brandon.maier@collins.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtd-utils 2.3.x uses __LONG_WIDTH__ to define BITS_PER_LONG in the UBIFS
utils. GCC only predefines it since version 7, so the build fails with
older compilers:

  ubifs-utils/common/bitops.h:10:25: error: '__LONG_WIDTH__' undeclared (first use in this function)

Add a patch, sent upstream, that uses __SIZEOF_LONG__ instead.

This issue has been present since commit 1124bc4b836a ("package/mtd:
bump to version 2.3.1"), as 2.2.1 did not use __LONG_WIDTH__. It
therefore affects 2026.05 and later, and the 2026.05.x and 2026.08.x
branches.

Fixes: 1124bc4b836a0f16ce46088f0dd7e595a4d1b2ab ("package/mtd: bump to version 2.3.1")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
This applies on top of the two other pending mtd patches:
- "package/mtd: fix mkfs.ubifs/fsck.ubifs build with uClibc-ng" [1]
- "package/mtd: fix mkfs.ubifs/fsck.ubifs build on noMMU" [2]

[1] https://patchwork.buildroot.org/project/buildroot/patch/20261130093020.1798951-1-yegorslists@googlemail.com/
[2] https://patchwork.buildroot.org/project/buildroot/patch/20261130095920.2077210-1-yegorslists@googlemail.com/

 ...s-utils-don-t-rely-on-__LONG_WIDTH__.patch | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch

diff --git a/package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch b/package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch
new file mode 100644
index 0000000000..749ec3ff55
--- /dev/null
+++ b/package/mtd/0004-ubifs-utils-don-t-rely-on-__LONG_WIDTH__.patch
@@ -0,0 +1,40 @@
+From f704b5039a6704478cb7893dee165a6f465dd18e Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Mon, 30 Nov 2026 11:47:28 +0100
+Subject: [PATCH] ubifs-utils: don't rely on __LONG_WIDTH__
+
+__LONG_WIDTH__ is only predefined since GCC 7, so with older compilers
+the build of mkfs.ubifs and fsck.ubifs fails:
+
+  ubifs-utils/common/bitops.h:10:25: error: '__LONG_WIDTH__' undeclared (first use in this function)
+
+Worse, in "#if BITS_PER_LONG == 64" the undefined macro silently
+evaluates to 0, so __ffs() ignores the upper 32 bits on 64-bit targets.
+
+Use __SIZEOF_LONG__ instead, which GCC has had since 4.3 and which clang
+supports as well.
+
+Fixes: 12b706023468 ("ubifs-utils: Add bit operations implementations")
+Upstream: https://lists.infradead.org/pipermail/linux-mtd/2026-November/117824.html
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ ubifs-utils/common/bitops.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/ubifs-utils/common/bitops.h b/ubifs-utils/common/bitops.h
+index 3a2d3f8..243b361 100644
+--- a/ubifs-utils/common/bitops.h
++++ b/ubifs-utils/common/bitops.h
+@@ -7,7 +7,7 @@
+ 
+ #include <stdbool.h>
+ 
+-#define BITS_PER_LONG			__LONG_WIDTH__
++#define BITS_PER_LONG			(__SIZEOF_LONG__ * 8)
+ #define DIV_ROUND_UP(n, d)		(((n) + (d) - 1) / (d))
+ #define BITS_TO_LONGS(nr)		DIV_ROUND_UP(nr, BITS_PER_LONG)
+ 
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
