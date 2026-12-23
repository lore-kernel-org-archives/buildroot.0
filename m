Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5B1606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lzu9hyoK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mSzItWhg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B01980FBC;
	Wed, 23 Dec 2026 23:19:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WkRdxHIXdJvO; Wed, 23 Dec 2026 23:19:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4FFE281061
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798067947;
	b=s7trkZIiQW1isMolDMNfGr6geqVNNkMV/aa3l8pHs08TAVwBz0avy6Q8tDe8XATECLp+
	 mSa1clXd2i1lpl2m3Hg2uQw0O9Qpewt7Fu8AXMfOn+rHf6drGkc/u2RQoY3Tr1WtkjqdO
	 V2h8NSQ0jubqAua5xYDe//5VF3i+9QxdVHL7HCdsC1IwpQcVzaf0N8KNEXktN9Vnu+sl9
	 A4m78sEh0DaTuOLNkOP643rHVJG4vrioUHAZ77riIcgGJN5YrWEFYCHe+vHEWfD0TCDnQ
	 LyxOaOTSb4edoyOQYm5gsz5WfwGceRWE1UFlrhbop2Y3povjeNTg7miRmBI6O6DQgmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798067947;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+8Iwyp6jx5/mXQFNTnBwaC/dNhXKCHa09K/LAFDIEAY=;
	b=e0uqBebMxsu9x93u12jIA7Gnj0vX9s+jRiMvnPoLChiGidvMyk36SfuOl5A/5j4v68a/
	 GpiG6HOGW+X/1LDEz6VXG5HLkx1zlXoL7fPRAWTcDq3Ztisl7UMNif7BX5lumAe+FBleP
	 QJ6eKAp1VpaaJOUVKdy3PTuuPBthS2TZyzjwmHunKjp0bsdjqVtjBfhXy5JXo+NmLqj2d
	 dWLjyjrT9222wPndAGjNl3xYeV6hlWurW5mhXN4myGgn4z3ih0glvds//H4HlyHM48R3p
	 mln/0YEQLUSKaPt7Ec82Ar77s/7se1f9e7AdsyzkqhpUN+yyd2SgHyzEAGv2u5tNQ5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mSzItWhg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798067947;
	bh=+8Iwyp6jx5/mXQFNTnBwaC/dNhXKCHa09K/LAFDIEAY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lzu9hyoKQ43tT4sGt77r5ijC3w/HTv40ZwRmEK6V8/IohtQlAIte+8QQxjAObhlV+
	 YBUCavvjQOqW4oA0RcODf7AqkKKdRE9Ck7TfDnrmCnotQlrPqCPBcOL8EU57Q0TC24
	 Gfqp+ElLNHSjOsQLzkDhjYt9pfqTAtfvkgSVzJ92XD8KqO5j9TxRPlijyGGvq8bKEh
	 +OGVkO+QGlgoosT1X/AcjRjswq7ZwYuafpwMAdzhzfQ3cHOjQKY/2rrZMdRylxsnhA
	 nQyJoZOpF+GO7q/p/NyL/VfpBErsD89ztyUOjmDZi7MJmAu3Mt3+/b6AyUNq0v8nLi
	 Td7DgaHY0Fo3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FFE281061;
	Wed, 23 Dec 2026 23:19:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 227AC3C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 729DF80FBC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pc9BsoubnGFI for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84C3980C47
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=mSzItWhg
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 84C3980C47
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:18:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVbjxpzvpkTaPgVbjxQrEA; Thu, 24 Dec 2026 00:18:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798067936; bh=p6VjNua4IJMHzrjLISzVY1YLm2GEHHugZ2EYjPQgmxU=;
 h=From:To:Subject:Date:MIME-Version;
 b=mSzItWhgt6+5i3l96Qi978CbpQbV6keWL264U30eaQP6ONMMwL3ssB461w+6xASuO
 O+5fzL+dk3uw4Cb6+xmL9vvcGioS7uDA5vIEoo0dGq8bYZlJSSt/oUyv4/x8bgffmY
 Pr8vry1rdXUBxwFyxfHory3IYhWzpgdZrUDj6JFOypBa0OBVsHST+qRNO6IISrsGl9
 ze4PDj3LJkYdlqtzUZn+M+XOMECJYAHGjlBj4EOu97IWn4JDhOhQipNRCDwlHi3wI+
 SNNgm0p8/2/cRlFyWuybmxolFQsf6qSIesDN6z52m0kmE9zrsrE/1ve+NVPvoGvJ0o
 c0hG6Y+1MpXPw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 00:18:55 +0100
Message-ID: <20261223231855.1816411-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
References: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDSS04NLU3+10hYTjjYQ1aFtHN377GwMcdfK/CpmRVPs4zQHgCf5Y00NQDP0YyEQ7OyebLPLE3itXomJ4WsV6OFWc/tB+YkAYSjCot1AOO5411Xuaczm
 24YZ6dGgv00nscaPuZ2IcjKSeaNZFmqjKha6RdOvNRGAOTgKwOaggu+gtTVih+TIWBu/N7Z8gVJFdS6IyenChAOiX33b5K+QyIDJq7ytbtQXlltXH49xv2ff
Subject: [Buildroot] [PATCH 3/3] package/libtraceevent: fix loading of BTF
 from kernels before 7.1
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport an upstream fix: tep_load_btf() rejects BTF with a header smaller
than struct btf_header. When built with kernel headers 7.1 or newer, which
have a 32 bytes header, it can't load the BTF of older kernels, which have
a 24 bytes one:

  Header (24) smaller than expected header 32

Fixes: c91a70c6520f ("package/libtraceevent: bump to version 1.9.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...cept-BTF-headers-without-the-layout-.patch | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 package/libtraceevent/0003-libtraceevent-Accept-BTF-headers-without-the-layout-.patch

diff --git a/package/libtraceevent/0003-libtraceevent-Accept-BTF-headers-without-the-layout-.patch b/package/libtraceevent/0003-libtraceevent-Accept-BTF-headers-without-the-layout-.patch
new file mode 100644
index 0000000000..3f01b0434a
--- /dev/null
+++ b/package/libtraceevent/0003-libtraceevent-Accept-BTF-headers-without-the-layout-.patch
@@ -0,0 +1,88 @@
+From 932028716fdb90bb9064b66d073aa43e3aa36377 Mon Sep 17 00:00:00 2001
+From: Frank Heimes <frank.heimes@canonical.com>
+Date: Wed, 25 Nov 2026 06:41:51 +0000
+Subject: [PATCH] libtraceevent: Accept BTF headers without the layout section
+
+tep_load_btf() rejects BTF if the header length is smaller than
+sizeof(struct btf_header). But the size of that structure depends on the
+version of the kernel headers libtraceevent is built with: newer headers
+added the layout_off and layout_len fields (32 bytes in total), while the
+BTF of kernels without a layout section has the 24 bytes header.
+
+So if libtraceevent is built against newer kernel headers, it can not load
+the BTF of such kernels at all:
+
+  Header (24) smaller than expected header 32
+
+This also makes the "read BTF" unit test fail, for example on amd64 with
+linux-libc-dev 7.3 and a 6.17 kernel, or on ppc64el with a 7.3 kernel
+whose BTF has no layout section:
+
+  Test: read BTF ...FAILED
+    1. traceevent-utest.c:692  - tep_load_btf(test_tep, buf, st.st_size) == 0
+    2. traceevent-utest.c:715  - strcmp(s->buffer, expected) == 0
+
+The check is there since the BTF support was added (first released in
+1.9.0), but with 1.9.1 it also hits build environments where mmap() of the
+BTF file fails, like chroots: since 5b44859765fc ("libtraceevent utest: Read
+btf file in utest if mmap fails") the test no longer skips in that case, but
+loads the file. In Ubuntu this made the build of libtraceevent 1.9.1 fail on
+arm64, armhf, ppc64el and s390x, as the unit tests are run during the build.
+
+Only the fields up to str_len are used, so only require these, no matter
+how the kernel headers define struct btf_header.
+
+Cc: Benjamin Drung <benjamin.drung@canonical.com>
+Cc: Jamie Dolan <jldolan@us.ibm.com>
+Link: https://lore.kernel.org/20261125064151.2219-1-frank.heimes@canonical.com
+Fixes: 87f30d98e3cd ("libtraceevent: Add loading of BTF to the tep handle")
+Link: https://bugs.launchpad.net/bugs/2172071
+Signed-off-by: Frank Heimes <frank.heimes@canonical.com>
+Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
+
+Upstream: https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git/commit/?id=3df8e7e6bfb9b5b7670a6f34c30457d6f99a8c16
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/trace-btf.c | 14 ++++++++++++--
+ 1 file changed, 12 insertions(+), 2 deletions(-)
+
+diff --git a/src/trace-btf.c b/src/trace-btf.c
+index 82ee785..06eaba4 100644
+--- a/src/trace-btf.c
++++ b/src/trace-btf.c
+@@ -6,6 +6,7 @@
+  */
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <stddef.h>
+ #include <stdbool.h>
+ 
+ #include "event-parse.h"
+@@ -39,6 +40,15 @@ static void print_raw_args(struct trace_seq *s, void *args, int nmem, int size)
+ struct btf_header;
+ struct btf_type;
+ 
++/*
++ * Minimum length of a BTF header: all the fields that are used here.
++ * More fields can be added at the end of struct btf_header (the kernel
++ * added layout_off and layout_len), and the BTF of kernels that do not have
++ * them has a smaller header. Do not use sizeof(struct btf_header), as it
++ * depends on the version of the kernel headers this is built with.
++ */
++#define BTF_HDR_MIN_LEN	(offsetof(struct btf_header, str_len) + sizeof(__u32))
++
+ struct tep_btf {
+ 	struct btf_header	*hdr;
+ 	const char		*strings;
+@@ -283,9 +293,9 @@ static struct tep_btf *btf_init(void *raw_data, size_t data_size)
+ 		goto fail;
+ 	}
+ 
+-	if (btf->hdr->hdr_len < sizeof(*btf->hdr)) {
++	if (btf->hdr->hdr_len < BTF_HDR_MIN_LEN) {
+ 		tep_warning("Header (%d) smaller than expected header %zd",
+-			    btf->hdr->hdr_len, sizeof(*btf->hdr));
++			    btf->hdr->hdr_len, BTF_HDR_MIN_LEN);
+ 		goto fail;
+ 	}
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
