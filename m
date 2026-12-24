Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0650D606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ybf54jGj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeqd1j7r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D912A60B1A;
	Thu, 24 Dec 2026 00:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gC-FbzxILqFz; Thu, 24 Dec 2026 00:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D3E6360B59
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070701;
	b=mK6e/lvgxiSuWVTGemxCRQrf62DiUKrRTGWbYJr4cutYOC7XNwEbfvs9x7nZ28YL+9VL
	 Vj4OYZiUte0zO54IS9+wfR9UpIz1KlNanRTaXjQm6/FiQ5y7d/iSaPwWZmHOsx6WM1nwn
	 4A0KN0gugVVtAZDnn8RSUsjtb0YqprdixymYZSl+LgMUAKlaBbFsY9efAoxfBkc6E3XPJ
	 nJrOPVg/v8V35jlOTqiGOSmgwg1yE41M9W6nsGJBwSomof8EHcs1+TMM5waG2/up/9Jh/
	 86/G5ZR9cbyc5AxGbJvioAe+vq96/ruOgHL3gFWEtMOeAWpg2P2rbr9RTFPfCqt3l0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070701;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=IjXamt8rxwFgcgFvgWABVIYDJj7ijPW+iA8oXxHUZLk=;
	b=QNmhweJkb6bE4G2yukw981FEUqfS4/1zOefjNZbpbqtWY7I3wMoNXVQR5y9LnGmiNOY9
	 dB3AkS42SWxq7Gae20BIOMLU3OC2Jgfxk4GNwPmFm6NT63xqhLwqDInJzPwJkPS8+R5Q/
	 qFE2a/AQWAwLMb8EjLramBJmtMLIpBV/fcTR/PUs25Cs1VuF6j1OtHpxWxYH6G5uqfp8D
	 Ldr/kfP+RlJQYufkSX/ypcigXlvTEtg1iuNWjaVUswNxhF++CcsTjfRVH2sI4HxuZ134H
	 0hCf4pFBorVmqA/o9AevL9n2fun98j3Ajsdv1e7FQHXbvsVIZzN6HslQL1mtibvM+lw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070701;
	bh=IjXamt8rxwFgcgFvgWABVIYDJj7ijPW+iA8oXxHUZLk=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ybf54jGjkph6IqnbhsNCf08FvaA2Pi+NFF8RrELNJV+oGSmZHN9MKrvC4d/HTERHj
	 hdRNwYyhpVx+XorekxQ+zY/rQgQa/DLjm7JXUJTzgi7/XwgKdMc4REI1uu7BgH/BQ5
	 YB3FEZ7JyqLNxJyAm8RX4LuDPxGErR4+MN6WfvQf8D7lT49UX8F2JBUA8aYY9hCDpz
	 wxwPm06KiX/v0vAajQ2fZEO0PyaKUcJBJJpRe2/1nq5fqJMtF8rP/5mCOldrtQjXRp
	 XWpwxFYmviKvQgDf6WycvxWi5OVjetVSjX5/TAv5B4lvin5Kh5vRbQcH86YyFrZx6u
	 s5lWt+oo18ZKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3E6360B59;
	Thu, 24 Dec 2026 00:05:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A05EC2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8600780FB3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QkpOsJKKkV3c for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E351E80FB2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jeqd1j7r
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com
 [IPv6:2607:f8b0:4864:20::62a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E351E80FB2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:59 +0000 (UTC)
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f71bcc2762so13157995ad.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798070699; x=1798675499; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IyZa3XzXW6RvhpQiD+RrFRUyV+L94TCC+DwvuzommCA=;
 b=jeqd1j7rW1jUDmhe31if6kEMhmY2sxYysbQ/PS1JJhRHLmUZTie0wdlQVqa8AF6POt
 OKEmPHM9TjUz8Q7rWP98Z8f4ruzOyKpshEMq2NeBFV/ElhEQsgtZkiCGUb8Bs4zIxcNB
 Fzl/BMAZl6Jc1/xZDzPr7kAwhz0u1wQDTaTPbT4HXaVDL9L+2o9CpC2NHF2hu5f7le2N
 L1NFt25A7ZpYKe7PLv3B06hTF4iSFq9f+YIuGv/ob2rLJ5pwX5ra08734BahJUiulweW
 tVa5We9O9Yhdn4VHhhLjaHYMvwRHbIupiIfohtz6PGUSer0VYgPHOA7y2SyQshEH0ekC
 bCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798070699; x=1798675499;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IyZa3XzXW6RvhpQiD+RrFRUyV+L94TCC+DwvuzommCA=;
 b=IpPs4SjILmriAV431/pvIyXyeGMi7KdxGY2mhR2IsC93frYPhpGf4B0+hD45NK4XUU
 N4xGWoyVJ+47MaKntqno13QEDBjLiJly1MwBsRxJTBvavX9WaVwobKzP86NaR1cyD9Rv
 7dhY4tCmiEoOvs0nMB8lDnUAOXqnyeIWScUSIweVweZ4Nu4dvEmO89nHSRDj8ou0lGKg
 BovSk4Q/XUysvMP1uWvsocj78B2dSYZm5aTmRoFREQ5O+5PW7v2uNo2n9t+b4zba3yaH
 ufJQgecF+i9Y0xz7hZ+BTvK5jT0tNJ8Ct5wiM6iaPdj6ZGl+gZCoeWnkjRd8ygqt/ajD
 NYmA==
X-Gm-Message-State: AB4q+uFH9JenWfhMgxzhfOlyUM7Joom7jkVHzdiQ0IksxG9j3DPZIZgO
 1vW6x80lP6Bye/VSMrKvwdk01LQQi5OTXXQnUjcMYPoIdjkbHdeDzB3UDNl2clWPvCY=
X-Gm-Gg: AZFdTZcWYfWIvUqP/xp0eLS3PoWTOfzSIZSpB5YwT2KM+JK2fATUxFCwDRRTlJ3DktW
 sNLqwReCFsB2DT64lPsU/UPDXRnPtdiujRy95qW9orESWOSgQ0eWuuVxf4b1/9zyt5+Xo2ziH29
 xZnUMbSZ5rjxhLAG0ErQA3yu8/ywBhIQBhaw6w7U5/hiUGg6r9GDWVe2zr58dIximwFHJhQqwLP
 FiNAa61vRrwUr4cNeJRrtuISkt5SykPAHvihQghwaEgLWTuaYP/wFgA+J/28CSQ2J68yBtPqegl
 ZDunD7EViwBqgRHOaIBtYY1QKB1DDi5gY3XsgQQ7mp4BoohyRmkoR/XNCLIFldhnthvTEyWcekN
 s2vWBmVFib//TPiiO+4bnfU+Ubc5RbA+0CpNTwjiFePcKyLeKgBL7d0PFgfr8IMPywOY6mSBiaz
 OAGotrkUJs9lNwWKapvklMdO76URs0ZdhVU4HBCdt/eD/zO5H9zYDWUm2CXeAppcsjbJy8Hx2Hb
 iVNoDpT/0vrTsMtSUSboGX2eN0IRT5A3NTDWRfKKvLY4FD+x6sCs8TmjzsuXpWahshWE9gH/Dx/
 eV4kCdm/HgM2Qlm8vlZtCq+ssNmg2+2iu68zEMmQusA76YZ9PM4=
X-Received: by 2002:a17:90a:6c82:b0:3bb:bd87:9e8f with SMTP id
 98e67ed59e1d1-3bbbd879efdmr4227791a91.61.1798070698763; 
 Wed, 23 Dec 2026 16:04:58 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba839b713sm8227303a91.4.2026.12.23.16.04.57
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 16:04:58 -0800 (PST)
Date: Thu, 24 Dec 2026 08:04:54 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Message-ID: <ayxhpqfN68n5IXRe@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] package/linux-tools: perf: strip host build
 paths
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tools/perf/Build (since Linux 4.6, commit 84cfac7f05e1) passes
-DDOCDIR="BUILD_STR($(srcdir_SQ)/Documentation)" when compiling
builtin-report.o, and tools/perf/tests/Build (up to Linux 7.3) passes
-DPYTHONPATH="BUILD_STR($(OUTPUT)python)" when compiling python-use.o.

Because GCC -ffile-prefix-map / -fmacro-prefix-map only remaps
predefined macros such as __FILE__ and not command-line -D string
literals, both host build directory paths ($(LINUX_DIR)/...) end up
embedded in .rodata of the target /usr/bin/perf binary, leaking build
host paths and breaking binary reproducibility across different build
directories even when BR2_REPRODUCIBLE=y.

DOCDIR is only an uninstalled build-tree fallback after TIPDIR in
builtin-report.c, so point it to $(tipdir_SQ) instead. Although
Buildroot passes NO_LIBPYTHON=1 and does not build or install the perf
Python C extension, python-use.o is still compiled into perf on kernels
that carry tests/python-use.c, so clear PYTHONPATH to BUILD_STR().

Guard both substitutions with [ -f ... ] && grep -qF rather than
asserting post-sed matches so older kernels (pre-3.17 without Build
files, or 3.17..4.5 before DOCDIR), newer kernels (7.4+ after
python-use.c was replaced by python-use.sh), and incremental rebuilds
stay no-ops without failing or touching file timestamps.

Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
---
 package/linux-tools/linux-tool-perf.mk.in | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/package/linux-tools/linux-tool-perf.mk.in b/package/linux-tools/linux-tool-perf.mk.in
index 45bb2bd7..aec300fe 100644
--- a/package/linux-tools/linux-tool-perf.mk.in
+++ b/package/linux-tools/linux-tool-perf.mk.in
@@ -154,6 +154,28 @@ define PERF_DISABLE_DOCUMENTATION
 endef
 LINUX_TOOLS_PRE_CONFIGURE_HOOKS += PERF_DISABLE_DOCUMENTATION
 
+# Avoid embedding host build paths in the target perf binary via DOCDIR
+# (added in Linux 4.6) and PYTHONPATH (removed in Linux 7.4). Only patch
+# when the matching definitions are present so older and newer kernels
+# continue to build cleanly and rebuilds do not dirty file timestamps.
+define PERF_STRIP_HOST_PATHS
+	$(Q)if [ -f $(LINUX_DIR)/tools/perf/Build ] && \
+		grep -qF -- '-DDOCDIR="BUILD_STR($$(srcdir_SQ)/Documentation)"' \
+			$(LINUX_DIR)/tools/perf/Build; then \
+		$(SED) 's|-DDOCDIR="BUILD_STR([$$](srcdir_SQ)/Documentation)"|-DDOCDIR="BUILD_STR($$(tipdir_SQ))"|' \
+			$(LINUX_DIR)/tools/perf/Build; \
+	fi
+	$(Q)if [ -f $(LINUX_DIR)/tools/perf/tests/Build ] && \
+		grep -qF -- '-DPYTHONPATH="BUILD_STR($$(OUTPUT)python)"' \
+			$(LINUX_DIR)/tools/perf/tests/Build; then \
+		$(SED) 's|-DPYTHONPATH="BUILD_STR([$$](OUTPUT)python)"|-DPYTHONPATH="BUILD_STR()"|' \
+			$(LINUX_DIR)/tools/perf/tests/Build; \
+	fi
+endef
+ifeq ($(BR2_PACKAGE_LINUX_TOOLS_PERF),y)
+LINUX_TOOLS_PRE_CONFIGURE_HOOKS += PERF_STRIP_HOST_PATHS
+endif
+
 # O must be redefined here to overwrite the one used by Buildroot for
 # out of tree build. We build perf in $(LINUX_DIR)/tools/perf/ and not just
 # $(LINUX_DIR) so that it isn't built in the root directory of the kernel
-- 
2.39.5

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
