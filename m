Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6884606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VVAYEats
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C3B460F92;
	Fri, 18 Dec 2026 11:24:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7jxbPC1JTLA4; Fri, 18 Dec 2026 11:24:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0CD460FAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593095;
	b=nxQuUbg4AOeybbRXh/EZJ5ejQ5rPUOSWaZeNFI3sMp08aw6iYKF5XI95Y/e0KXpXduZj
	 Nnf1gWDt+HuDx47U999tvBLizFCUyH+avrkvF+Kzb+SRFnzS8sVs774Nah6DCBQqkQp7M
	 D2XJbCbRxNfG/7GEkQ7Bjbb+wFyrLQqjMWWJ9Unia3uNcvlGnEtDVYeWJf6DKbeL8uZYF
	 pDOI4BzgTTsQpQclB/NWsCdFMfgZJQnw0Hk36JyS2sEgouwlqgp+VR2vYHSQUDbgmJ3aG
	 M1V+2hhhBu4Z5E05ASUsCr1xcgC3y3w9bXdGSxwd4u6u8gz9eshFJYNwYxvLR0iOEyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593095;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QmRo4FuuAkr1l02dR8neWjHZhNzabwqmB9SQO20uguA=;
	b=Cs7v/tKcphfP4I03i+5/g9oCNcX9bEU4wXS2lCTl7jYL8aDmBfCPdPl7z870fJ+N2ed8
	 buPPWnMx5sK0Rp/ShUtYVbGuWofl8rg5HDDsh5099N55JCeLQ021IUdOvVPhvaphaW6vQ
	 kusmKv1nQRGdEFCVqFa3dS+0UfSQm8hyby5klPZiFULR4DbUmhDKLAFFDHTOgBl9FDHvP
	 0YTN9oI5uSpZ7roxfFkBZ2Dwlxp/lDAMnA5USQCjPezupdHgFfV9vZuaoW0hIRRRTEXsB
	 KPUzyK2xXcoBNq96M43lbY1ZTbdYbgM+AVbOZpTaOrVkGQdvjOqBvaNmDrgRid4Fp5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797593094;
	bh=QmRo4FuuAkr1l02dR8neWjHZhNzabwqmB9SQO20uguA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VVAYEatsESTkcPDSKqPN+onEyRQ3LnkUB8qtelwvYKVuGvHHM39pE/SzY8C7ojCYO
	 IC5FVXwAg+KHlBs/twkoLo1gxrI5SGbarLPdrvaWsvVFQkJx7G4qhaK+dNKmAECWxr
	 RWGidFKPolkUOMv0MX126P89HYXpik/XmLIg7a1TBLujsbLrlPabRbej1ipDzW0Zzy
	 QBxCggjzeupwGl5vDsbXrHkP/lGl84lBG+nfyvk6qax1+gmMAY1ACcy9xsf/IRD7qS
	 XctZTZqiyyfEPK02Ca5+FHZgZ8pc7qaRYVBuck/NFjVZg/niyRAHUPp4jEFgFl/7a8
	 9IDGPkAMSmP/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0CD460FAD;
	Fri, 18 Dec 2026 11:24:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B490475
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 01A34822BB
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AvVUt8ojPIOC for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:24:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7ED7F822E9
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7ED7F822E9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:49 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso13717295e9.1
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:24:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593087; x=1798197887;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9a4l7asn2QdI58fRLJeOQX3I4WZfUJJ1pIxC8IP18tM=;
 b=t2f0XdiFxMk+d91MMrp1sF/31gNw7G2syzzLOBVAyhJYU9nPm1wD7oHXbQTM5bfd//
 KhCsXVdnPuLxaRasn/Gn4WCBhSokYaur6xq038i1fPFZJC2FastpcAl7N4DBwnROxTDJ
 mF5yKPXJIv63KB/59ENBWlW6MXrd2/hlRsxLLw0OrbLdnnuNnw2XJRLtZX4vJOb8/iWu
 Zq81knZnb3v4yHGOWpRlUiIbEoq4Og0MLrt5XDh3X1XnjD+6h30Aw6WIruHoomr7cJ8s
 sYZXgey8t98Adz3N0eBtHnsQ86ymLFPPoIc3CUXeP7v05gywaUFUEkkTu2GFismNygTu
 OExg==
X-Gm-Message-State: AB4q+uG1QZ8yyDHyu7hfkaQkUj94WrtpGUkIeRg8Gvy/t1g+ge9WP+yk
 UfpsLHg1pjXWPf57kW+vR9ys9rQidA6ehdNKoy9EvtEp4i1XZ0RlSn9XWnxrmJaM5MxvKIchkiD
 TkTaGmYU=
X-Gm-Gg: AZFdTZdDZmaEECjeGTKbKLg8lur/hKqfaJhgyAt+LSCQ5smqvWpSjFwN0VWLwxgOZkc
 eSHqiSFEv0d0g8hPmpqG9bmkKs0izEmBx9Q9uxePwDMqiG8zYXaPwqTZHqWYp4xkXjKzpXSTGlK
 YFlg7waT2fFUKTxck0eDIHTKKfhWetmYQcn0d5arkPwDV1fmTIKoBNNV1ZAW4DiceNoKG4AWKYF
 g8wwYiL5KdopQUqgdp0ecrYJcW6cw+Km10KM03BfH4kJ5bY4niGkbPgM1B+tt/xCJvTA+6OiwJ0
 xHQKGYpD4ldJjSahfcLIhRbDbD9N1fLtLlnKwBH7EL93O8FUxVmI+yunIFmYP103gAtrutIyXhG
 uCgRaC/tEwLEU5ystXf0PpYUo1mtHfMGqrp/eWNUFyyozJmdKqGlsLpT6Vm98i/Jm6oRQMln34V
 ZzcjDjSSL0ka8g6RanWyfQtuVzoS805g4YF6soPpDg3w0cufJasB1bUXHlwj+HIQ4SJvKiZ3GLr
 3ArXg92cp5J4GNZ0Q/yR3TbyWtQPkGCjKWqgnZZ+OXlsQ9eso2RvDsbdxFRPYSPx66kLqHv5nxB
 Rh31KANTWDJwT1f3v4gwxZxvKLN+RrbtngUbjS30rgN4qlLsCsyA/wuDLm3MPwQY+ILiZm6LPi9
 /ws/XnufmN8fs2jMOkQ==
X-Received: by 2002:a05:600c:c16d:b0:4bd:7f96:5f0d with SMTP id
 5b1f17b1804b1-4bd9e116877mr73571525e9.24.1797593087229; 
 Fri, 18 Dec 2026 03:24:47 -0800 (PST)
Received: from debian-hp-1 (ip-94-140-185-241.reverse.destiny.be.
 [94.140.185.241]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm279746575e9.14.2026.12.18.03.24.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:24:46 -0800 (PST)
To: buildroot@buildroot.org
Cc: thomas.perale@mind.be, titouan.christophe@mind.be,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Julien Olivain <ju.o@free.fr>
Date: Fri, 18 Dec 2026 12:24:13 +0100
Message-ID: <20261218112427.2019985-2-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218112427.2019985-1-raphael.melotte@mind.be>
References: <20261218112427.2019985-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 1/6] package/libffi: bump to version
 3.4.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>

Patches 0002-arc-Fix-warnings.patch and
0003-arc-Do-not-use-mov_s-and-movl_s-instructions.patch are upstream
as part of commit 30e887f84e70c16df5c421983f074d07a93b4e58 (yes they
have been squashed into a single commit upstream).

Patches 0004-src-or1k-ffi.c-fix-prototype-of-ffi_call_SYSV.patch and
0005-src-or1k-ffi.c-fix-incompatible-pointer-type.patch are upstream
as part of commit 8a0d029244d9b0393db19898e603f24febfb53ee (here as
well, they have been squashed into a single commit upstream).

Changes 3.4.6..3.4.7:

    Add static trampoline support for Linux on s390x.
    Fix BTI support for ARM64.
    Support pointer authentication for ARM64.
    Fix ASAN compatibility.
    Fix x86-64 calls with 6 GP registers and some SSE registers.
    Miscellaneous fixes for ARC and Darwin ARM64.
    Fix OpenRISC or1k and Solaris 10 builds.
    Remove nios2 port.

Changes 3.4.7..3.4.8:

    aarch64: add PAC to GNU Notes by @billatarm in #882
    MIPS: Dont import asm/sgidefs.h on linux by @fossdd in #885
    Update the Simple Example from the Docs to fix a compile error by @Nikitf777 in #886
    Fix bugs in the x86-64 and x32 target (#887) by @mikulas-patocka in #889
    Add the "ABI_ATTR" attribute to called functions (#891) by @mikulas-patocka in #892
    powerpc: Add static trampoline support (#894) by @peter-bergner in #895
    testsuite: add two tests to Makefile.am by @thesamesam in #893

Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Signed-off-by: Julien Olivain <ju.o@free.fr>
(cherry picked from commit 2f1c46b6cb36867201134abe0a91502128fc428e)
---
 package/libffi/0002-arc-Fix-warnings.patch    | 56 -------------------
 ...ot-use-mov_s-and-movl_s-instructions.patch | 45 ---------------
 ...ffi.c-fix-prototype-of-ffi_call_SYSV.patch | 47 ----------------
 ...-ffi.c-fix-incompatible-pointer-type.patch | 50 -----------------
 package/libffi/libffi.hash                    |  2 +-
 package/libffi/libffi.mk                      |  2 +-
 6 files changed, 2 insertions(+), 200 deletions(-)
 delete mode 100644 package/libffi/0002-arc-Fix-warnings.patch
 delete mode 100644 package/libffi/0003-arc-Do-not-use-mov_s-and-movl_s-instructions.patch
 delete mode 100644 package/libffi/0004-src-or1k-ffi.c-fix-prototype-of-ffi_call_SYSV.patch
 delete mode 100644 package/libffi/0005-src-or1k-ffi.c-fix-incompatible-pointer-type.patch

diff --git a/package/libffi/0002-arc-Fix-warnings.patch b/package/libffi/0002-arc-Fix-warnings.patch
deleted file mode 100644
index 45a2c9dbd7..0000000000
--- a/package/libffi/0002-arc-Fix-warnings.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 4f25e5be1a8a429b6925527c1cb94b6acd05642b Mon Sep 17 00:00:00 2001
-From: Yuriy Kolerov <ykolerov@synopsys.com>
-Date: Wed, 17 Jul 2024 18:56:52 +0300
-Subject: [PATCH] arc: Fix warnings
-
-These warnings are fixed:
-
-1. A series of "unused variables".
-2. Implicit conversion from a pointer to uint32_t.
-
-Signed-off-by: Yuriy Kolerov <ykolerov@synopsys.com>
-Upstream: https://github.com/libffi/libffi/pull/844
-Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
----
- src/arc/ffi.c | 8 ++++++--
- 1 file changed, 6 insertions(+), 2 deletions(-)
-
-diff --git a/src/arc/ffi.c b/src/arc/ffi.c
-index d729274..0632319 100644
---- a/src/arc/ffi.c
-+++ b/src/arc/ffi.c
-@@ -192,9 +192,10 @@ static void unmarshal_atom(call_builder *cb, int type, void *data) {
- /* for arguments passed by reference returns the pointer, otherwise the arg is copied (up to MAXCOPYARG bytes) */
- static void *unmarshal(call_builder *cb, ffi_type *type, int var, void *data) {
-   size_t realign[2];
--  void *pointer;
- 
- #if defined(__ARC64_ARCH64__)
-+  void *pointer;
-+
-   if (type->size > 2 * __SIZEOF_POINTER__) {
-         /* pass by reference */
-         unmarshal_atom(cb, FFI_TYPE_POINTER, (char*)&pointer);
-@@ -348,7 +349,10 @@ ffi_prep_closure_loc (ffi_closure * closure, ffi_cif * cif,
- 		      void *user_data, void *codeloc)
- {
-   uint32_t *tramp = (uint32_t *) & (closure->tramp[0]);
-+
-+#if defined(__ARC64_ARCH64__)
-   size_t address_ffi_closure = (size_t) ffi_closure_asm;
-+#endif
- 
-   switch (cif->abi)
-     {
-@@ -367,7 +371,7 @@ ffi_prep_closure_loc (ffi_closure * closure, ffi_cif * cif,
-       FFI_ASSERT (tramp == codeloc);
-       tramp[0] = CODE_ENDIAN (0x200a1fc0);	/* mov r8, pcl  */
-       tramp[1] = CODE_ENDIAN (0x20200f80);	/* j [long imm] */
--      tramp[2] = CODE_ENDIAN (ffi_closure_asm);
-+      tramp[2] = CODE_ENDIAN ((uint32_t) ffi_closure_asm);
-       break;
- #endif
- 
--- 
-2.46.0
-
diff --git a/package/libffi/0003-arc-Do-not-use-mov_s-and-movl_s-instructions.patch b/package/libffi/0003-arc-Do-not-use-mov_s-and-movl_s-instructions.patch
deleted file mode 100644
index 3577ddf19d..0000000000
--- a/package/libffi/0003-arc-Do-not-use-mov_s-and-movl_s-instructions.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From 97c273519e41a7ef2841cb7531c6eda01fc69dc2 Mon Sep 17 00:00:00 2001
-From: Yuriy Kolerov <ykolerov@synopsys.com>
-Date: Wed, 17 Jul 2024 19:19:30 +0300
-Subject: [PATCH] arc: Do not use mov_s and movl_s instructions
-
-mov_s and movl_s instructions use a restricted set of registers.
-However, a list of available registers for such instructions for
-one ARC target may not match a list for another ARC targets. For
-example, it is applicable to ARC700 and ARC HS3x/4x - build
-fails because mov_s formats may be incompatible in some cases.
-
-The easiest and the most straightforward way to fix this issue
-is to use mov and movl instead of mov_s and movl_s.
-
-Signed-off-by: Yuriy Kolerov <ykolerov@synopsys.com>
-Upstream: https://github.com/libffi/libffi/pull/844
-Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
----
- src/arc/arcompact.S | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/arc/arcompact.S b/src/arc/arcompact.S
-index 1d7f1a1..e749341 100644
---- a/src/arc/arcompact.S
-+++ b/src/arc/arcompact.S
-@@ -39,14 +39,14 @@
- #define LARG ldl
- #define SARG stl
- #define ADDPTR addl
--#define MOVPTR movl_s
-+#define MOVPTR movl
- #else
- #define PTRS 4
- #define FLTS 4
- #define LARG ld
- #define SARG st
- #define ADDPTR add
--#define MOVPTR mov_s
-+#define MOVPTR mov
- #endif
- 
- #define FRAME_LEN (8 * PTRS + 16)
--- 
-2.46.0
-
diff --git a/package/libffi/0004-src-or1k-ffi.c-fix-prototype-of-ffi_call_SYSV.patch b/package/libffi/0004-src-or1k-ffi.c-fix-prototype-of-ffi_call_SYSV.patch
deleted file mode 100644
index f3a7b29e3b..0000000000
--- a/package/libffi/0004-src-or1k-ffi.c-fix-prototype-of-ffi_call_SYSV.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From 4506e943289ed1363f3921bc201d5da76f750229 Mon Sep 17 00:00:00 2001
-From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
-Date: Sat, 17 Aug 2024 12:56:22 +0200
-Subject: [PATCH] src/or1k/ffi.c: fix prototype of ffi_call_SYSV()
-
-The current code base of libffi on OpenRISC (or1k) fails to build with
-GCC 14.x with the following error:
-
-../src/or1k/ffi.c: In function 'ffi_call':
-../src/or1k/ffi.c:167:34: error: passing argument 3 of 'ffi_call_SYSV' from incompatible pointer type [-Wincompatible-pointer-types]
-  167 |       ffi_call_SYSV(size, &ecif, ffi_prep_args, rvalue, fn, cif->flags);
-      |                                  ^~~~~~~~~~~~~
-      |                                  |
-      |                                  void * (*)(char *, extended_cif *)
-../src/or1k/ffi.c:113:27: note: expected 'void * (*)(int *, extended_cif *)' but argument is of type 'void * (*)(char *, extended_cif *)'
-  113 |                           void *(*)(int *, extended_cif *),
-      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-
-This is due to the fact that ffi_prep_args() is in fact defined as:
-
-  void* ffi_prep_args(char *stack, extended_cif *ecif)
-
-so, let's fix the prototype of the function pointer, which anyway gets
-passed to assembly code, so the typing gets lost.
-
-Upstream: https://github.com/libffi/libffi/pull/854
-Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
----
- src/or1k/ffi.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/or1k/ffi.c b/src/or1k/ffi.c
-index 9451d4e..157388e 100644
---- a/src/or1k/ffi.c
-+++ b/src/or1k/ffi.c
-@@ -110,7 +110,7 @@ void* ffi_prep_args(char *stack, extended_cif *ecif)
- 
- extern void ffi_call_SYSV(unsigned,
-                           extended_cif *,
--                          void *(*)(int *, extended_cif *),
-+                          void *(*)(char *, extended_cif *),
-                           unsigned *,
-                           void (*fn)(void),
-                           unsigned);
--- 
-2.46.0
-
diff --git a/package/libffi/0005-src-or1k-ffi.c-fix-incompatible-pointer-type.patch b/package/libffi/0005-src-or1k-ffi.c-fix-incompatible-pointer-type.patch
deleted file mode 100644
index e1ff003500..0000000000
--- a/package/libffi/0005-src-or1k-ffi.c-fix-incompatible-pointer-type.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From ec39b03d891a77552ad7729ff79bf21bf3591842 Mon Sep 17 00:00:00 2001
-From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
-Date: Sat, 17 Aug 2024 13:52:45 +0200
-Subject: [PATCH] src/or1k/ffi.c: fix incompatible pointer type
-
-The current code base of libffi on OpenRISC (or1k) fails to build with
-GCC 14.x with the following error:
-
-../src/or1k/ffi.c: In function 'ffi_closure_SYSV':
-../src/or1k/ffi.c:183:22: error: initialization of 'char *' from incompatible pointer type 'int *' [-Wincompatible-pointer-types]
-  183 |   char *stack_args = sp;
-      |                      ^~
-
-Indeed:
-
-  register int *sp __asm__ ("r17");
-  [..]
-  char *stack_args = sp;
-
-Adopt the same logic used for:
-
-  char *ptr = (char *) register_args;
-
-which consists in casting to the desired pointer type. Indeed, later
-in the code stack_args is assigned to ptr (so they need to be the same
-pointer type), and some arithmetic is done on ptr, so changing its
-pointer type would change the behavior.
-
-Upstream: https://github.com/libffi/libffi/pull/854
-Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
----
- src/or1k/ffi.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/or1k/ffi.c b/src/or1k/ffi.c
-index 157388e..7a6d28c 100644
---- a/src/or1k/ffi.c
-+++ b/src/or1k/ffi.c
-@@ -180,7 +180,7 @@ void ffi_closure_SYSV(unsigned long r3, unsigned long r4, unsigned long r5,
-   register int *r13 __asm__ ("r13");
- 
-   ffi_closure* closure = (ffi_closure*) r13;
--  char *stack_args = sp;
-+  char *stack_args = (char*) sp;
- 
-   /* Lay the register arguments down in a continuous chunk of memory.  */
-   unsigned register_args[6] =
--- 
-2.46.0
-
diff --git a/package/libffi/libffi.hash b/package/libffi/libffi.hash
index c2ef588f6b..75be5bbcef 100644
--- a/package/libffi/libffi.hash
+++ b/package/libffi/libffi.hash
@@ -1,4 +1,4 @@
 # Locally calculated
-sha256  b0dea9df23c863a7a50e825440f3ebffabd65df1497108e5d437747843895a4e  libffi-3.4.6.tar.gz
+sha256  bc9842a18898bfacb0ed1252c4febcc7e78fa139fd27fdc7a3e30d9d9356119b  libffi-3.4.8.tar.gz
 # License files, locally calculated
 sha256  67894089811f93fca47a76f85e017da6f8582d4ba0905963c6e0f1ad6df7a195  LICENSE
diff --git a/package/libffi/libffi.mk b/package/libffi/libffi.mk
index 9c47cf3973..7ea61dac1e 100644
--- a/package/libffi/libffi.mk
+++ b/package/libffi/libffi.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBFFI_VERSION = 3.4.6
+LIBFFI_VERSION = 3.4.8
 LIBFFI_SITE = \
 	https://github.com/libffi/libffi/releases/download/v$(LIBFFI_VERSION)
 LIBFFI_LICENSE = MIT
-- 
2.54.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
