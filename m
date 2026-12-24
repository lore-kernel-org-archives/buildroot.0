Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7ED606A320
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 17:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QcgSmvoh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OL/GjPOH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A33160718;
	Thu, 24 Dec 2026 17:58:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ytDLHNM5rTuD; Thu, 24 Dec 2026 17:58:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 74DCD606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135135;
	b=CvncCNIQnFpm6jIzpW8cRJJ+rPyzIVdVspAXDdnqEE+h4HdZtyXF9qV6TGpLu2q0Mc6J
	 09Ynp7iU7mDRyloL2VwOiB0sweBFYhL4UKQDJuDMoFArMdRPa9DKRBpgsjB8qn23/UZc8
	 uwjqiO8ozPQiYFqMa1tZWeZQgn56ITT6PX5fM5TKxYFhTC2cZAtCD9QzDZLBw6bRLh5A4
	 UPmxWzYOBKnbbCJQmSN93tGBhGbn76uUyoh4v8PQvFPQuf2tqq55P5zf1f7x5YArjbp/V
	 gZGPjznRcFlVnBHHXi9IJVWePKcDfVsZIv6GNYAW6BAezYcvrtHV+YaaplfC1bQt9jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Wge4YAQFk5l09qMfa5Lo1cdJUG/QSkbBt/Wh9gH5bdg=;
	b=je8E3a3XW1Q7VWL6jJROyAO2sctJ/myfegHqmPdOYMUFwiuR3U9JekNHYp2JidvpFv+/
	 uGhJd61klNkwcS+htelOWdqhRk5b+dRcFH+No7P8zQjUz8yi5Y4Jd7VI1itU4mjvoyNcq
	 jAlbPoKyEw8Vmmyja7BAEWOBrC1NHBJli8IzgycheUkvs9RhpimnWuyYE1aF7MDE9Ut1c
	 Xx5VZXT2v79RpNJivEh+vgnpEBfC+uGtXcwrltFRWu9qaLp6yz0ijJaANf+zwHnEQUCsv
	 dCZs1SFivDPTW6ldeHO5H4l8SW3jtt8lIJtB1p0LW1YPILR9GjmEqOOMDvrSEdrGTXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="OL/GjPOH";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135135;
	bh=Wge4YAQFk5l09qMfa5Lo1cdJUG/QSkbBt/Wh9gH5bdg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QcgSmvohf25iVBQlv5nBHiU6h9Sik27Y0lrVh1dSdqNTYvYnDd/Lkbx9iBHCmd5Z1
	 uUUb0IU9znzkheuxfUAgIhLyWMiNofHXBBzHxYdlX5oqxyCkQCy97Zwln5s/fPnWr3
	 /DGDk4xOTl6JK6p7UfH55L3YwQ1UUoVZXfkQ8O+A+dwaxhsEIQ3JrQ+Y7KTTuZmJqc
	 vyG19OosP4tdfq2vNYlSA6nMzxWNl0oCKIBVHjsVPaIKGHDX2ONb27uASi9IPP0i5l
	 qrDecPzKxq6U66TkdmW4WVd2pV3gHGdet3WJznFBuijXncdN1ujGqd2FRdob7FNzf9
	 HkwlRi4zR0msA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74DCD606EB;
	Thu, 24 Dec 2026 17:58:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 63E702F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:58:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 55E95606CE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eLMR-vEFvMHT for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 17:58:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 74460606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=OL/GjPOH
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74460606EB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 17:58:50 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn5TxRv3oiOfWgn5TxBygF; Thu, 24 Dec 2026 18:58:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135127; bh=7SpvfQ/1PaQG9RHRIUinxSpyq5/h9auoucJvlfcEU90=;
 h=From:To:Subject:Date:MIME-Version;
 b=OL/GjPOHWYNeL5FFP4ULV4kvEromI5yDyxlHS7MDi3fQ0Oia/gHtAAXAqDc3ETCqD
 c980ASs/ilfGxZ7g3fxDgDD8F2wAA15hthpIx6GYmYYEhsbiuXATf6ZXZFlw8dNDQ6
 cljL33uc41tZUB6zNlehD+8yEIoKV33NarJQvGNv9WFXLQuAtV5xcxQ9KdqYdQfLht
 2AfPH3U7fyu+Q0+h+6gb9BfNlbWXlgPQtmTCqHiLhgejeeQaGOY4VR9Jwv898qzsX7
 nWFsH4L0Mx2B0aQ6TStiU3sNvm0qluZ299QDgyk844aEl03qzq1qqqu99epCYUSDC7
 xuNfTVhUxGrqg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 18:58:47 +0100
Message-ID: <20261224175847.2705677-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ZsbXKHaE9TKpZjJz@waldemar-brodkorb.de>
References: <ZsbXKHaE9TKpZjJz@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN4Mi1P7/C1v5aO2/uD9I4YJ9f5qsjilUWlrpxMNJTgDt+XHc8nuv5qL1uXvA9dHRw6Ms3/oYPE6rEdvswzECzFArMCBYgHO8Iws5UXYoAOCWtbwJvfn
 ll0UOIl2RMjH8N9zIm3MTVM6WMWNmVdRLw4GQhsLGVVi1ORNd2zxCkdBwSxtqCx3KR810JKagQqAW9R7BBd3O6eLD7HWlVmHJ741q26KH+kGJQs3CM//qcUL
 QCFkAFuBWrgyfeYoiJoAcTadByHxcAm2rhP60CJFsrQ=
Subject: [Buildroot] [PATCH v3] package/libsepol: fix reallocarray detection
 on Xtensa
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

From: Waldemar Brodkorb <wbx@openadk.org>

GNU ld for Xtensa reads back part of the file it writes, so linking to
/dev/null fails with:
ld: final link failed: file truncated

libsepol links its reallocarray check to /dev/null. The check fails, so
libsepol declares its own version, which conflicts with stdlib.h:

private.h:98:21: error: static declaration of 'reallocarray' follows
non-static declaration

Link the check to a temporary file instead.

This is a workaround. The long-term fix belongs in binutils, which
already fixed the same problem for hppa:
https://sourceware.org/bugzilla/show_bug.cgi?id=19526

Fixes:
https://autobuild.buildroot.org/results/906b204e87e496dbe2b1481c312a404cfbac1f99

Fixes: 5e960f272b24 ("package/libsepol: bump to version 3.5")
Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
[Giulio: rebase on 3.10, link to a temporary file instead of a.out,
name the binutils bug]
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v2 -> v3:
- rebase on libsepol 3.10
- link to a temporary file and remove it, so that no a.out is left behind
- explain the binutils bug in the commit log

Tested with uClibc-ng and the Bootlin stable toolchains, building libsepol
and libselinux:
- Xtensa lx60: master fails, with this patch it builds
- x86-64: still builds, reallocarray still detected
Build only, nothing was run on a target.

I used an LLM (Claude) to investigate the linker bug and to prepare and
test this version.

 ...k-the-reallocarray-check-to-dev-null.patch | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch

diff --git a/package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch b/package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch
new file mode 100644
index 0000000000..789febb811
--- /dev/null
+++ b/package/libsepol/0001-libsepol-src-do-not-link-the-reallocarray-check-to-dev-null.patch
@@ -0,0 +1,36 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Waldemar Brodkorb <wbx@openadk.org>
+Date: Sat, 17 Aug 2024 19:05:42 +0200
+Subject: [PATCH] libsepol/src: do not link the reallocarray check to /dev/null
+
+GNU ld for Xtensa reads back part of the file it writes, so linking to
+/dev/null fails with:
+ld: final link failed: file truncated
+
+The check then wrongly reports that reallocarray is missing. Link to a
+temporary file instead and remove it afterwards.
+
+Upstream: https://github.com/SELinuxProject/selinux/pull/439 (closed, the bug is in GNU ld for Xtensa)
+Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
+[Giulio: rebase on 3.10, use a temporary file instead of a.out]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/Makefile b/src/Makefile
+index bb2b7f5..03af0a0 100644
+--- a/src/Makefile
++++ b/src/Makefile
+@@ -31,7 +31,7 @@ endif
+ 
+ # check for reallocarray(3) availability
+ H := \#
+-ifeq (yes,$(shell printf '${H}include <stdlib.h>\nint main(void){return reallocarray(NULL,0,0)==NULL;}' | $(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -Werror=implicit-function-declaration -x c -o /dev/null - >/dev/null 2>&1 && echo yes))
++ifeq (yes,$(shell tmp=$$(mktemp ./conftest.XXXXXX) || exit 1; trap 'rm -f "$$tmp"' EXIT; printf '${H}include <stdlib.h>\nint main(void){return reallocarray(NULL,0,0)==NULL;}' | $(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -Werror=implicit-function-declaration -x c -o "$$tmp" - >/dev/null 2>&1 && echo yes))
+ override CFLAGS += -DHAVE_REALLOCARRAY
+ endif
+ 
+-- 
+2.47.3
+

base-commit: c031ec3cbb7646c6296195b0b61f4ac6d293cd4d
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
