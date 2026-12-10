Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B895606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EcBNoLy2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IaPA4nAE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 316AD82038;
	Thu, 10 Dec 2026 14:09:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xKyGwMqXhE8l; Thu, 10 Dec 2026 14:09:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B1AE18202B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911756;
	b=sMIm4ZFEAyOZ71q9+wjhDd/L4zQwO/LDG7zotxcBwRHHxZ+k8RG/VMgCfyr8bqC1Ni/s
	 Tr6bXzWFyrhF3RD8h9msdQOGGz86TUiaD2ClD2tqWJXuPucv027nAb1dsBik7OnBPYA4F
	 fX61SIcs6NeG1XKa49NVOSD6qC2kVSMXgsHDG3Xq8OIcZxqCgqqHGW5zegLXo87AmHyvX
	 gzqCmtrZCJqvxrS+QbGdeVJClM8jWbMWaYsgv0RzlvJ/mLa2IPjiYExlB7/ZIRngtOKKo
	 iCgAtrP3MB/Eu/11pFGuP1ByrM6JaewDJWpEZkJhtkFo3SkzR36RUKHOtTL4cyCPwAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CmqRPiSygZu6+e4LEq91XEKZzoy3NBDz6/RN76TvYNw=;
	b=eBfaVx6/56SbkaCX72zWN8euuYpcJXCkPlr8IBrwm9GwXNVHmxnLhBhgFhIZncTYjM4e
	 nxhUMe4xh9n0JCn5mGKsiklbfxvmkdb31JDY839GaiLBi8WFzPyQCj/xCjIKWxGskZ4aE
	 ZofdNG0SXeXI88SpnJPnUvFHve6z/WiCdFle41ndljXWeuX/37GZPkN5rNNRrQ9EP4LHd
	 qorXaAGHwmXVJDjw0fyXvxrin01iEms3owtzW8fUDczTzpQEYaDU15QFFX5eQFKD2HpTj
	 JhYc83Y7sc8bBRSEwCMNq9lSX4LMYw0FqoFgZ3kaBaqyk1EiU8R3/QbHko9VJnEfB9g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911756;
	bh=CmqRPiSygZu6+e4LEq91XEKZzoy3NBDz6/RN76TvYNw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EcBNoLy2R8qXx7ogW33TT64IqiLKspqY+0ENEKZznXysq3ZEOYSG7olh1mPqFA6hh
	 5vI2XroEkWaAwxssUJMAff5wvsRI6Ten7dNj72oElFLOCawyHOR9x0Xg/wyqMFLRdr
	 DN4scGhYDrGX0Rm+RHrZE/9yxz5j71wSbEo65FObVdtEDZ1ih8NLzWu/eKxAnhat9b
	 t52zx7+64m0sT6i96FOH4TC2YX9TWL1/LXtUVl2H2Sm0QYkbIJmGtehqOF+rmPVq3o
	 dJEwafNVv4zf0Cj5Db9cq98apPQidQqkFiG7jPNiXcRjOlRCSpEIGvGNDXTGIr58wz
	 aUpPm5QoWnPLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B1AE18202B;
	Thu, 10 Dec 2026 14:09:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1703C2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F1847400FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IBxROOa6-0FA for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:09:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5D88740119
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IaPA4nAE
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5D88740119
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepWxcooW6VShbepWxX6tG; Thu, 10 Dec 2026 15:09:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911746; bh=FLgtOt+fSmF4uFNHUPdz8IRRGLxmHawzrTWUqSgXcAI=;
 h=From:To:Subject:Date:MIME-Version;
 b=IaPA4nAEna1koVYdjd/cGP0YzT9dY0a/+FHBIPFZCeZjhQVx0yobDV/EzHSnisOtK
 AxpNiimsYwQpkvyu8vAsqpagGGCvJ1UXAPz4KDEQiLY+Gn97jVT0po554m3Wb6xGH4
 IEPXC3xvpEwoxF/zFbBwfPZYd3Il8qHbJL8Meiwd8rGNaLERULVWjESAb+3MHaG81Y
 GDAjZ53xOC2eD8PR/Kk5nTkYOrasU6ZDhl7qVDWeF7NYo3LYQQmt9LCnZj2JM9c1ZH
 zNYe3ok5DSPL6xaRfsOPLtmcCrMxq5RyWul0GcvedOuyy8oqGv0XUuv/wjonabX34Z
 dV/AiiQosI9iw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: james.hilliard1@gmail.com,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:09:06 +0100
Message-ID: <20261210140906.1422267-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIqYadfXiy+kl0GdwY1hDJjjjp8nftN7+CN/s6MWJ7omvk/zM1UnaiXMDdA4ratj40hm6ducg/RPXVyFTsrCrMowJvL8ekjBa1Htr8FsGi0MIc8B9cmx
 cyOXB2sFg3dvqWNfVPSuMGFO/RNkqyEz0VRCqVsAXmviygM0NuQeTtHr+6U2v0gzx0LtUZqbWsrgE4BKejyb7kFOtJqKRTin7N0CyqAHwkrKU8CbpkKC31f0
 Oop6YqN2lgQeg/OnoRLW1Z2mNRVGQltd9KLlw0JseXTQMSQomyqvTiQ3Tkq20xMjye/Kw/y3DkrRNFWnZ+hQPQ==
Subject: [Buildroot] [PATCH v2] package/bpftool: fix build on arm64 with
 kernel headers >= 7.3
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

Linux 7.3 changed the arm64 asm/sigcontext.h to use the __u128 type
from linux/types.h. bpftool and its libbpf submodule bundle their own
linux/types.h, lacking __u128, which shadows the kernel one, so the
build fails with:

asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?

Backport the upstream commits adding __u128 to both headers.

They are part of bpftool v7.8.1, but bumping to it would require
handling its new libcrypto dependency.

Fixes: b216661a73f7 ("{toolchain, linux-headers}: add support for 7.3 headers")
Fixes:
https://autobuild.buildroot.org/results/5c4/5c4b05dd0b73ce3960588aba704d46c6864b9406

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue
---
 ...8-bit-integer-types-to-linux-types.h.patch | 39 +++++++++++++++++++
 ...002-mirror-add-u128-to-linux-types.h.patch | 33 ++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch
 create mode 100644 package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch

diff --git a/package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch b/package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch
new file mode 100644
index 0000000000..47a85f4a9a
--- /dev/null
+++ b/package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch
@@ -0,0 +1,39 @@
+From f618ab29c9b382b93735185082d28619d631a481 Mon Sep 17 00:00:00 2001
+From: Daniel Golle <daniel@makrotopia.org>
+Date: Mon, 7 Sep 2026 16:54:26 +0100
+Subject: [PATCH] include: add 128-bit integer types to linux/types.h
+
+Linux 7.3 declares the fpsimd registers in the arm64 sigcontext as
+__u128 instead of __uint128_t, see kernel commit d4bf9e08d412 ("arm64:
+uapi: Use __u128 instead of __uint128_t in UAPI headers"). The private
+linux/types.h in include/ shadows the kernel's linux/types.h while
+building libbpf, so with glibc, whose signal.h pulls in
+asm/sigcontext.h, the build fails with an unknown type name __u128.
+Add the __s128 and __u128 typedefs as the kernel's uapi and tools
+headers define them.
+
+Signed-off-by: Daniel Golle <daniel@makrotopia.org>
+
+Upstream: https://github.com/libbpf/libbpf/commit/f90a9c487d7542d91fa584b83b6a624a4fbeb341
+[Giulio: apply to the libbpf submodule]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libbpf/include/linux/types.h | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/libbpf/include/linux/types.h b/libbpf/include/linux/types.h
+index b15252a..17dd757 100644
+--- a/libbpf/include/linux/types.h
++++ b/libbpf/include/linux/types.h
+@@ -12,6 +12,11 @@
+ #include <asm/types.h>
+ #include <asm/posix_types.h>
+ 
++#ifdef __SIZEOF_INT128__
++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++#endif
++
+ #define __bitwise__
+ #define __bitwise __bitwise__
+ 
diff --git a/package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch b/package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch
new file mode 100644
index 0000000000..4e26b9718e
--- /dev/null
+++ b/package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch
@@ -0,0 +1,33 @@
+From 29dc1d4d8902d13dfdf27b072b5f6f8527a6f689 Mon Sep 17 00:00:00 2001
+From: Yaakov Selkowitz <yselkowi@redhat.com>
+Date: Wed, 14 Oct 2026 11:10:27 -0400
+Subject: [PATCH] mirror: add u128 to linux/types.h
+
+This corresponds to kernel commit 224d80c584d3016cb8d83d1c33914fdd3508aa8c
+and libbpf commit f90a9c487d7542d91fa584b83b6a624a4fbeb341,
+and is necessary for building on aarch64 with latest kernel UAPI headers.
+
+Signed-off-by: Yaakov Selkowitz <yselkowi@redhat.com>
+
+Upstream: https://github.com/libbpf/bpftool/commit/3e1a35a9357b1790ee69f545bf6732e1ba68f1f3
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ include/linux/types.h | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/include/linux/types.h b/include/linux/types.h
+index d2df5ed..f5ee0ed 100644
+--- a/include/linux/types.h
++++ b/include/linux/types.h
+@@ -10,6 +10,11 @@
+ #include <asm/types.h>
+ #include <asm/posix_types.h>
+ 
++#ifdef __SIZEOF_INT128__
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++typedef __u128 u128;
++#endif
++
+ typedef uint64_t u64;
+ typedef __u32 u32;
+ typedef __u16 u16;
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
