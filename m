Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B08606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 20:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SuGZJC1Z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LIyWwfFl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9EE8980BD2;
	Thu, 31 Dec 2026 20:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eMEVlwVHa36s; Thu, 31 Dec 2026 20:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B1D4A80BB8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798750767;
	b=AnXWEvXC4adKWd98xnzsAnwXWA2p8ddO0eZcW2jWIYjMwq+BRDjRL2BZ1/aXwSNn6ZJ+
	 lXV0Av/QEj6OwV5GQ1lSMy3LJZ3uBqFIMfKgjKx1bxikWgV0VJ+y7ufKiq85CyBExSh9h
	 sxRUvJZQoPOOCzTVKE95Al3RGAVqdcwL0PwF4WvG5FED0FD26yLQNisgYk2XEF0k/+Qqj
	 R6NWu8R+5UgA8oCiHhLObJQFNwKTcTr2p5AKZ+Ikx3G8NQSdlNEs3j/a5RJhcUT21LREW
	 uVUiBbMGzH0SXjCnhLdQCG/El+Do8yG6TjjKvE3FHUYkudnbSeB2k4xToxClAI52MgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798750767;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=azU5I3Hyi42cXFvkCC8/bapr+ARRBkXpdtfrW/B9eKY=;
	b=L/FGsbVIyKp7DP8C99t3HW8RK0c0cpmJY8mUf8g+wBohId/35gMzX5uIbF76TsrHrcY9
	 iTUeg9n2gjwhV63W5sluy9CYZIW1PU4o/1q4nNwxPI1Lx9emQQqF19n3vhi7d/gp7O8pP
	 zgnMv7bR98cSJCEZW2Qa+RXJLNUTF0SL2wM0Zo7LMB3W5I08RG60uYYjc0THSpliYKBjj
	 4zHtoonRiLtmtuKjJ+KnD9qUTspgYrpjqe3el688v9lfmY7AscWI4GS6WPS1tnF6Mjtnx
	 R6AOhA83S6ba1I/x9tX7nq0hfVmMwtvXmPJX898qi/p4W1aKyd8OdfX4H/SqS/oKXwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798750767;
	bh=azU5I3Hyi42cXFvkCC8/bapr+ARRBkXpdtfrW/B9eKY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SuGZJC1ZXXTmw/LHJPYDXzyMEjo2lK9LauyMwzC+J7spSe3O61qkqjOT64BGzv0b1
	 nuliRzs3ut1wtsUqrs7iS0ZCxk00hEtbUHjS90BcFK5tpUiPFfm9ntly9BUyvKXR1t
	 ZTo8q1ouAEUQp9YuY2BRgLy4KOqrwOncxIIi1CQIRcGN3SpBYILomXwTWJuMMLlkXX
	 YOOnsefEouEV72CqrF5uyNF6TQenpQAKXNEMOsHf/LQhEwdT5bh0HdW/XCXVqp35bZ
	 CPikzdVsjKgR3Ixuyk0GC0+I91RKHYc3n62GDoLTts9IM3w72MAmY01jRo/GA3HYM9
	 njwPzxhAu3vFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B1D4A80BB8;
	Thu, 31 Dec 2026 20:59:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A2B9D448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 20:59:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 941E6400B7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 20:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T1sfr8VeROZM for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 20:59:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F38EC40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LIyWwfFl
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F38EC40082
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 20:59:22 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jNF1xeoKoFSE1jNF2xzsPQ; Thu, 31 Dec 2026 21:59:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798750760; bh=IRRuYM8aTtdmH0ymkXiylnLh9LV/skDD4GORQYXwWDY=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=LIyWwfFlJICMxp5FieiL5nnnDJMG6vb8QSeHZgv2VejzflFY0XqEfrSB1jOH3kW91
 iOmWz+A0+68Jm/t+mPC3uRVjaSw3aXhzjtVPgCyxufsO5Dwcu+FXg7fhaTGBfxW6ca
 k4ql8M8qmV94JytL7kdI/Dv6j7ePFe0zHay2K+h0LxhtVASWV9NzbSXmwXVVpCOEcR
 GPRJ5FR2xeP0tv4UFYa2krO5I6TZazvPPTh1SrBbWHifxEmeL8MZEGsKb3XVXCIDDC
 q4Sbfz0itSBBSYQxQH9AifxBvzOjI57xpKhim9gN3duR1VXczwFH9I+gvugy3FoL9P
 C7NtIAU9CqVpA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: =?utf-8?b?SsOpcsO0bWUgUG91aWxsZXI=?= <jezz@sysmic.org>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 21:59:19 +0100
Message-ID: <179875075989.3522761.1014226129160875357@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPsruCI0GPEzz6XJvAkXNHK5Y7NEB//dcyuMHGDqFr+VmXtfkTcHsble/NYExG6bBKqCENk5aC9AwyZXWS4YtMzaGJvfoQPYPPy1zk4HRfu32SuZgwQS
 rQuEddfAkO5HTMnO6SiQjZhdGY7AhXFEdQrIUGCoGDXa9kegGozh86BubLfyXko/XXN2oEOXuTSYTZQ/w8gmFD+UPhSfm96bfayGEODRoZ+ahyL7dHRIZgT6
 3XvDlQ5FBymeG3Sfsh0IlKnnXsodU0/hcBSnWnF6ydh6moVXWRjolffmB1PzKnlWxYxmY64nBuyw5KgapKHw7w==
Subject: [Buildroot] [RFC PATCH] package/apitrace: limit to the major
 architectures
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

apitrace uses std::atomic<uint64_t> since version 12.0. On 32-bit
architectures without 64-bit atomic instructions it fails to link:

  undefined reference to `__atomic_load_8'
  undefined reference to `__atomic_store_8'

Linking with libatomic fixes it, but upstream refused that change [1]:
such architectures are out of scope, the code relies on atomics being
fast, and there are known endianness issues. They asked to package
apitrace only for the major CPUs.

So allow only x86, x86-64, little-endian ARM and AArch64, without the
older x86 and ARM CPUs that lack 64-bit atomic instructions.

2025.02.x has version 10.0 and is not affected.

[1] https://github.com/apitrace/apitrace/pull/1012

Fixes:
https://autobuild.buildroot.org/results/0030173259ae1145ed13e8378c8aa80285aeb403
https://autobuild.buildroot.org/results/e07ecf63f8265ed9fe793850a8cf42d5a4387bd8
https://autobuild.buildroot.org/results/b7d85729f0ed76b756ec7577c7a8ee5ebb5a36ea
https://autobuild.buildroot.org/results/517aee068488147198d058f9e7a7dbb624abdfd2

Fixes: aec2f2ddc44d ("package/apitrace: bump to version 13")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Do we agree with upstream on dropping all these architectures?

The link failure only affects 32-bit CPUs without 64-bit atomic
instructions, and linking with libatomic fixes it: with that change it
builds for MicroBlaze, MIPS32 and OpenRISC (built only, not run).
Upstream doesn't want to support them though, so we would have to carry
that patch ourselves.

This patch follows upstream's request instead. It also drops
architectures that don't have this link failure: 64-bit RISC-V,
LoongArch, 64-bit PowerPC and MIPS, and big-endian AArch64.

The alternatives I see are:
- exclude only the CPUs without 64-bit atomic instructions
- keep all of them and carry the libatomic patch, which I have ready

Tested with this patch: ARMv7, ARMv6 (ARM1176) and i686 build, glretrace
included.

 package/apitrace/Config.in | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/package/apitrace/Config.in b/package/apitrace/Config.in
index 44bd696431..aba69faf01 100644
--- a/package/apitrace/Config.in
+++ b/package/apitrace/Config.in
@@ -1,4 +1,14 @@
+config BR2_PACKAGE_APITRACE_ARCH_SUPPORTS
+	bool
+	# Upstream only wants to support the major CPUs, and the code
+	# needs 64-bit atomic instructions
+	default y if BR2_aarch64 || BR2_x86_64
+	default y if BR2_arm && !BR2_ARM_CPU_ARMV4 && !BR2_ARM_CPU_ARMV5 && \
+		!BR2_arm1136j_s && !BR2_arm1136jf_s
+	default y if BR2_TOOLCHAIN_X86_HAS_SYNC_8
+
 comment "apitrace needs a toolchain w/ C++, wchar, dynamic library, threads, gcc >= 7"
+	depends on BR2_PACKAGE_APITRACE_ARCH_SUPPORTS
 	depends on BR2_USE_MMU
 	depends on !BR2_INSTALL_LIBSTDCPP || !BR2_USE_WCHAR || \
 		BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS || \
@@ -6,6 +16,7 @@ comment "apitrace needs a toolchain w/ C++, wchar, dynamic library, threads, gcc
 
 config BR2_PACKAGE_APITRACE
 	bool "apitrace"
+	depends on BR2_PACKAGE_APITRACE_ARCH_SUPPORTS
 	depends on BR2_USE_MMU # fork()
 	depends on BR2_USE_WCHAR
 	depends on BR2_INSTALL_LIBSTDCPP
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
