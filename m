Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4151606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=q2aWE0wL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jLSSEg/Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98DEB60AE1;
	Wed, 23 Dec 2026 23:19:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 583XUJWyetMP; Wed, 23 Dec 2026 23:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0969F60708
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798067946;
	b=I0Rd9fXLgeHWXFADp41fiy9scDZ5NXOMdL7NW3HZ72ZaccCa0Id7ig2Jxwl4AJOeIDEV
	 75GyF+492Gd6wdjDznxVfYB4lsqKtlmW/PPDzaZqhtHgPzyVqARyiT8qTRaC5LN7cGgP5
	 RN2txwneoxFV6Oe/y3PF0ueJYuYCVcne8qgNiAArf8C74j9P438miHX3KgJI2BhhxzF4p
	 ibUpLDB+Ue0cIHVhbLEdMoHTlHaxJxvnTGezeaSdEPDcfho5e6f/ngAw3c3VGq61OLAm4
	 fbI/VdZ1OAGIjDTT9bJZ8SY8YMLcdRsNNoOa9ekxYkUxX6W/7iTay6YOFUJfBkrgH8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798067946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4hQg/0q1h5H7epQehZ3Q5SIc28Is4TOiJfdhndifEs8=;
	b=iAELPQWaW8zhlj8r+196GojlNyx1rmHI9N/O7DgW1MNK+ghdfHdOrJprXQd0SMjKdfGA
	 jc58l1b8Gz9P7xAq2HSw6uZlYk5EWIOGcBEv7e8Y/90kyJ8X1pxBI9V49kMPGztYjteeh
	 yHlkTnb7PsedVn4iCAKml+X6RuxVCNK5x/kGqBaGi0i2gneEY+N8APnM5qt63Hb0RDsEH
	 qofSmenqPQoOSa5oQaHwg1NpBJSVloT9jQWSXHa9jj/mQb9SEnODPsFC+Z8an0ELnJY4g
	 +TAvGK4aTMW258IC5xrljIovdMFoRR7GN2nYcnyT0hBCwpUZ/5yzG0mWDO7aUhxSMsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798067946;
	bh=4hQg/0q1h5H7epQehZ3Q5SIc28Is4TOiJfdhndifEs8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q2aWE0wLGkRt7xK7PK4R4PskOrVyyt4uMGq8YLbftdrm2VAEDIz8FBllnrQSFCv9/
	 5NPn9wOPdh+n+Ig0h49Pimo+jQvEhfRFgv0Ynnvvj/xdfkssekeLfGEHTOFA7H4FvC
	 inyuJPWfhZpK9UDltf1YvBDbSjKGKGTw5mHRanU/SuuGJEsV9gvIkQZ+DcUszQRiLG
	 ieUAycRadwpZA2HRL7CRPbcgBSt+OBPOHOtU1mHIaYbSOEpafJ0VU72AQWwfGvB+nl
	 N6z7/buHPCi03UP2eBFRDiY8FPTdk69IJFLOuRvY+6yZ9gtopCcwFwRhSp+vC0LRuy
	 YGFspbNk/AukA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0969F60708;
	Wed, 23 Dec 2026 23:19:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CB50222D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD3654008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hkA8F03VPBPA for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 84E88400FF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=jLSSEg/Z
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 84E88400FF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:18:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVbjxpzvpkTaPgVbjxQrE7; Thu, 24 Dec 2026 00:18:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798067935; bh=f8doZCff1NLUgcbbOrNb33e7y1AmzMGUn/22sE4JybE=;
 h=From:To:Subject:Date:MIME-Version;
 b=jLSSEg/Zo7zf02GqbqszhQpAMzI2Qkqpyzory5BgHB6qGpoJ1prl+1CJh6Voz3A6v
 XALFBN/bA/6ygLBl00rLhV5xjO0KAfOl7P8kay3TGbgt6XXfH7lm+DoqmJcNSh/BuF
 iylvnFSrOUEfIGSKZ8NwFDaVj67eOQSBaWunmmI1oGerlBm5q+NKmL+zHgDa5MfTpq
 wXtKfWwQF7uXFQGrn96QNyysWuhZtuKv+iGOMB+HShjaROjYAyqKxrBxRBs8tMEn50
 4VMjzev3MWRshJGWS23Wofu4T7WD08ke7PggAGm+n6cjjj3ajljpENKLN/OSheLrYv
 xqlMBWjZ808tw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 00:18:53 +0100
Message-ID: <20261223231855.1816411-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
References: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD6GoibOo2TYW5ycZXkJoK8wK6dFJ72XOc27WVGkkC/dZ6bNMjIbA4Ku23X7YsT7mbx287HKf0IWN9lu2cTWV5xNo19UCdoyUyvqXS2hGpgRR5w9b5Ba
 YqVI7ct9Og3K0qnekfl1oX26/D5SmtWz+2WyXd6ZVW+Ph/13Gg8/LfPBH8Yl9kg1TwdAu7F2LRuJOet6WJh0Gbk1HzqEwBpDcVOprps5fV84z9Fo0C1l6jPT
Subject: [Buildroot] [PATCH 1/3] package/libtraceevent: update BTF build fix
 to v5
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

Replace the patch that fixes the build with kernel headers older than 6.0
with the v5 sent upstream, after the review of v4.

The current patch disables BTF entirely when BTF_KIND_ENUM64 is missing.
With v5, kernel headers 5.17 to 5.19 keep BTF support, only without the
ENUM64 kind. Older headers still build without BTF.

It also fixes tep_btf_print_args() when BTF is disabled: the current patch
calls tep_warning() with format specifiers but without the arguments for
them, which is undefined behavior. It now prints the arguments as raw
numbers.

Fixes: c91a70c6520f ("package/libtraceevent: bump to version 1.9.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...uild-failure-due-to-btf-on-Linux-6.0.patch | 222 ----------------
 ...x-build-failure-due-to-btf-on-Linux-.patch | 251 ++++++++++++++++++
 2 files changed, 251 insertions(+), 222 deletions(-)
 delete mode 100644 package/libtraceevent/0001-Fix-build-failure-due-to-btf-on-Linux-6.0.patch
 create mode 100644 package/libtraceevent/0001-libtraceevent-Fix-build-failure-due-to-btf-on-Linux-.patch

diff --git a/package/libtraceevent/0001-Fix-build-failure-due-to-btf-on-Linux-6.0.patch b/package/libtraceevent/0001-Fix-build-failure-due-to-btf-on-Linux-6.0.patch
deleted file mode 100644
index c5d3428c0e..0000000000
--- a/package/libtraceevent/0001-Fix-build-failure-due-to-btf-on-Linux-6.0.patch
+++ /dev/null
@@ -1,222 +0,0 @@
-From ae96c2317cc4b3eb84d1d1717bfff2e370bea31e Mon Sep 17 00:00:00 2001
-From: Giulio Benetti <giulio.benetti@benettiengineering.com>
-Date: Tue, 10 Feb 2026 17:57:52 +0100
-Subject: [PATCH] Fix build failure due to btf on Linux < 6.0
-
-With commit:
-https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=6089fb325cf737eeb2c4d236c94697112ca860da
-enum BTF_KIND_ENUM64 has been firstly introduced and this is the latest
-BTF_KIND_* enumaration to be added to libtraceevent. So let's check
-in runtime, both in Makefile and meson, if BTF_KIND_ENUM64 does exist.
-If it's not there let's disable btf support.
-
-Upstream: https://lore.kernel.org/linux-trace-devel/20261026162417.646303-1-giulio.benetti@benettiengineering.com/
-
-Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
-Co-authored-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- Makefile        | 28 +++++++++++++++++++++-------
- src/meson.build | 12 ++++++++++++
- src/trace-btf.c | 31 +++++++++++++++++++++++++++++--
- 3 files changed, 62 insertions(+), 9 deletions(-)
-
-diff --git a/Makefile b/Makefile
-index e1a10a0..bd88a98 100644
---- a/Makefile
-+++ b/Makefile
-@@ -27,6 +27,13 @@ $(call allow-override,PKG_CONFIG,pkg-config)
- $(call allow-override,LD_SO_CONF_PATH,/etc/ld.so.conf.d/)
- $(call allow-override,LDCONFIG,ldconfig)
- 
-+# Set compile option CFLAGS
-+ifdef EXTRA_CFLAGS
-+  CFLAGS ?= $(EXTRA_CFLAGS)
-+else
-+  CFLAGS ?= -g -Wall
-+endif
-+
- EXT = -std=gnu99
- INSTALL = install
- 
-@@ -37,6 +44,20 @@ INSTALL = install
- DESTDIR ?=
- DESTDIR_SQ = '$(subst ','\'',$(DESTDIR))'
- 
-+test-build = $(if $(shell sh -c 'echo "$(1)" | tee /tmp/t.c| \
-+	$(CC) -o /dev/null -x c - > /dev/null 2>&1 && echo y'), $2)
-+
-+define BTF_LATEST_SOURCE
-+#include <linux/btf.h>
-+int main(void) { return BTF_KIND_ENUM64; }
-+endef
-+
-+BTF_OK := $(call test-build,$(BTF_LATEST_SOURCE),y)
-+
-+ifneq ($(strip $(BTF_OK)), y)
-+CFLAGS += -DNO_BTF
-+endif
-+
- LP64 := $(shell echo __LP64__ | ${CC} ${CFLAGS} -E -x c - | tail -n 1)
- ifeq ($(LP64), 1)
-   libdir_relative_temp = lib64
-@@ -123,13 +144,6 @@ INCLUDES = -I. -I $(srctree)/include -I $(EP_HEADERS_DIR) $(CONFIG_INCLUDES)
- 
- export LIBTRACEEVENT_STATIC LIBTRACEEVENT_SHARED EP_HEADERS_DIR
- 
--# Set compile option CFLAGS
--ifdef EXTRA_CFLAGS
--  CFLAGS := $(EXTRA_CFLAGS)
--else
--  CFLAGS := -g -Wall
--endif
--
- LIBS ?= -ldl
- export LIBS
- 
-diff --git a/src/meson.build b/src/meson.build
-index 3a7a082..2432dd8 100644
---- a/src/meson.build
-+++ b/src/meson.build
-@@ -17,6 +17,18 @@ sources= [
- cc = meson.get_compiler('c')
- dl_dep = cc.find_library('dl')
- 
-+btf_enum64_test_code = '''
-+#include <linux/btf.h>
-+int main(void) {
-+    int x = BTF_KIND_ENUM64;
-+    return 0;
-+}
-+'''
-+
-+if not cc.compiles(btf_enum64_test_code, name : 'BTF_KIND_ENUM64 check')
-+    add_project_arguments('-DNO_BTF', language : 'c')
-+endif
-+
- libtraceevent = library(
-     'traceevent',
-     sources,
-diff --git a/src/trace-btf.c b/src/trace-btf.c
-index 859b086..52e933c 100644
---- a/src/trace-btf.c
-+++ b/src/trace-btf.c
-@@ -8,12 +8,13 @@
- #include <stdlib.h>
- #include <stdbool.h>
- 
--#include <linux/btf.h>
--
- #include "event-parse.h"
- #include "event-utils.h"
- #include "event-parse-local.h"
- 
-+#ifndef NO_BTF
-+#include <linux/btf.h>
-+
- struct btf_header;
- struct btf_type;
- 
-@@ -210,17 +211,24 @@ static int load_types(struct tep_btf *btf)
- 	qsort_r(btf->funcs, btf->nr_funcs, sizeof(btf->funcs[0]), cmp_funcs, btf);
- 	return 0;
- }
-+#endif
- 
- __hidden void btf_free(struct tep_btf *btf)
- {
-+#ifdef NO_BTF
-+	tep_warning("BTF not supported.\n");
-+	return;
-+#else
- 	if (!btf)
- 		return;
- 
- 	free(btf->types);
- 	free(btf->funcs);
- 	free(btf->raw_data);
-+#endif
- }
- 
-+#ifndef NO_BTF
- static struct tep_btf *btf_init(void *raw_data, size_t data_size)
- {
- 	struct tep_btf *btf;
-@@ -271,6 +279,7 @@ static struct tep_btf *btf_init(void *raw_data, size_t data_size)
- 	btf_free(btf);
- 	return NULL;
- }
-+#endif
- 
- /**
-  * tep_load_btf - Load BTF information into a tep handle
-@@ -285,6 +294,10 @@ static struct tep_btf *btf_init(void *raw_data, size_t data_size)
-  */
- int tep_load_btf(struct tep_handle *tep, void *raw_data, size_t data_size)
- {
-+#ifdef NO_BTF
-+	tep_warning("BTF not supported.\n");
-+	return -1;
-+#else
- 	/* If btf was already loaded, free it */
- 	btf_free(tep->btf);
- 
-@@ -292,8 +305,10 @@ int tep_load_btf(struct tep_handle *tep, void *raw_data, size_t data_size)
- 	if (!tep->btf)
- 		return -1;
- 	return 0;
-+#endif
- }
- 
-+#ifndef NO_BTF
- static struct btf_type *btf_get_type(struct tep_btf *btf, int id)
- {
- 	if (!id || id > btf->nr_types)
-@@ -457,6 +472,7 @@ static int init_btf_func(struct tep_btf *btf, struct trace_seq *s,
- 
- 	return 0;
- }
-+#endif
- 
- /**
-  * tep_btf_list_args - List the arguments (type and name) for a function
-@@ -471,6 +487,10 @@ static int init_btf_func(struct tep_btf *btf, struct trace_seq *s,
-  */
- int tep_btf_list_args(struct tep_handle *tep, struct trace_seq *s, const char *func)
- {
-+#ifdef NO_BTF
-+	tep_warning("BTF not supported.\n");
-+	return -1;
-+#else
- 	struct tep_btf *btf = tep->btf;
- 	struct btf_type *type = tep_btf_find_func(btf, func);
- 	struct btf_param *param;
-@@ -520,6 +540,7 @@ int tep_btf_list_args(struct tep_handle *tep, struct trace_seq *s, const char *f
- 			trace_seq_printf(s, "%s", param_name);
- 	}
- 	return p;
-+#endif
- }
- 
- /**
-@@ -543,6 +564,11 @@ int tep_btf_list_args(struct tep_handle *tep, struct trace_seq *s, const char *f
- int tep_btf_print_args(struct tep_handle *tep, struct trace_seq *s, void *args,
- 		       int nmem, int size, const char *func)
- {
-+#ifdef NO_BTF
-+	tep_warning("BTF not supported. Args:\n"
-+		    "args: %08x, nmem: %d, size: %d, func: %08x\n");
-+	return -1;
-+#else
- 	struct tep_btf *btf = tep->btf;
- 	struct btf_type *type = tep_btf_find_func(btf, func);
- 	struct btf_param *param;
-@@ -646,4 +672,5 @@ int tep_btf_print_args(struct tep_handle *tep, struct trace_seq *s, void *args,
- 		}
- 	}
- 	return 0;
-+#endif
- }
--- 
-2.47.3
-
diff --git a/package/libtraceevent/0001-libtraceevent-Fix-build-failure-due-to-btf-on-Linux-.patch b/package/libtraceevent/0001-libtraceevent-Fix-build-failure-due-to-btf-on-Linux-.patch
new file mode 100644
index 0000000000..dd20f74416
--- /dev/null
+++ b/package/libtraceevent/0001-libtraceevent-Fix-build-failure-due-to-btf-on-Linux-.patch
@@ -0,0 +1,251 @@
+From e822c7ed621bdf8eff12ba063cca29be5345c071 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:22:18 +0100
+Subject: [PATCH] libtraceevent: Fix build failure due to btf on Linux < 6.0
+
+The enum BTF_KIND_ENUM64 was first introduced by the Linux kernel commit
+6089fb325cf7 ("bpf: Add btf enum64 support") in Linux 6.0, so building
+trace-btf.c against older kernel headers fails with:
+
+  trace-btf.c:83:10: error: 'BTF_KIND_ENUM64' undeclared here (not in a function)
+  trace-btf.c:139:38: error: invalid application of 'sizeof' to incomplete type 'struct btf_enum64'
+
+Check at build time, both in the Makefile and in meson, what linux/btf.h
+provides:
+
+- If BTF_KIND_ENUM64 or struct btf_enum64 is missing, define NO_BTF_ENUM64.
+  BTF is still supported, except for the ENUM64 kind.
+
+- If linux/btf.h is missing, or is older than Linux 5.17 and so lacks other
+  kinds that trace-btf.c needs (BTF_KIND_TYPE_TAG, BTF_KIND_DECL_TAG), define
+  NO_BTF. The BTF functions are still part of the library, but
+  tep_load_btf() and tep_btf_list_args() return -1, and
+  tep_btf_print_args() prints the arguments as raw numbers, as it already
+  does when no BTF is loaded.
+
+Move the printing of raw arguments to print_raw_args() to share it between
+the two cases, and skip the BTF unit test when built with NO_BTF.
+
+This is based on code by Steven Rostedt.
+
+Link: https://lore.kernel.org/all/20260208172234.3a181553@robin/
+Fixes: 87f30d98e3cd ("libtraceevent: Add loading of BTF to the tep handle")
+
+Upstream: https://lore.kernel.org/linux-trace-devel/20261223230235.1323490-1-giulio.benetti@benettiengineering.com/
+
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ Makefile                 | 10 ++++++
+ src/meson.build          | 18 ++++++++++
+ src/trace-btf.c          | 77 +++++++++++++++++++++++++++++++---------
+ utest/traceevent-utest.c |  5 +++
+ 4 files changed, 94 insertions(+), 16 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 8a7a1dd..fe3c8cd 100644
+--- a/Makefile
++++ b/Makefile
+@@ -130,6 +130,15 @@ else
+   CFLAGS := -g -Wall
+ endif
+ 
++# BTF needs a <linux/btf.h> that has at least BTF_KIND_TYPE_TAG (Linux 5.17).
++# BTF_KIND_ENUM64 is newer (Linux 6.0) and is optional.
++BTF_CHECK_FLAGS = $(CPPFLAGS) $(CFLAGS) -c -include linux/btf.h
++ifneq ($(call try-cc,int x = sizeof(struct btf_decl_tag) + BTF_KIND_TYPE_TAG;,$(BTF_CHECK_FLAGS)),y)
++  BTF_FLAGS := -DNO_BTF
++else ifneq ($(call try-cc,int x = sizeof(struct btf_enum64) + BTF_KIND_ENUM64;,$(BTF_CHECK_FLAGS)),y)
++  BTF_FLAGS := -DNO_BTF_ENUM64
++endif
++
+ LIBS ?= -ldl
+ export LIBS
+ 
+@@ -163,6 +172,7 @@ endif
+ override CFLAGS += -fPIC
+ override CFLAGS += $(CONFIG_FLAGS) $(INCLUDES) $(PLUGIN_DIR_SQ)
+ override CFLAGS += $(udis86-flags) -D_GNU_SOURCE
++override CFLAGS += $(BTF_FLAGS)
+ 
+ # Make sure 32 bit stat() works on large file systems
+ override CFLAGS += -D_FILE_OFFSET_BITS=64
+diff --git a/src/meson.build b/src/meson.build
+index 3a7a082..c66ef89 100644
+--- a/src/meson.build
++++ b/src/meson.build
+@@ -17,6 +17,24 @@ sources= [
+ cc = meson.get_compiler('c')
+ dl_dep = cc.find_library('dl')
+ 
++# BTF needs a <linux/btf.h> that has at least BTF_KIND_TYPE_TAG (Linux 5.17).
++# BTF_KIND_ENUM64 is newer (Linux 6.0) and is optional.
++btf_test_code = '''
++#include <linux/btf.h>
++int x = sizeof(struct btf_decl_tag) + BTF_KIND_TYPE_TAG;
++'''
++
++btf_enum64_test_code = '''
++#include <linux/btf.h>
++int x = sizeof(struct btf_enum64) + BTF_KIND_ENUM64;
++'''
++
++if not cc.compiles(btf_test_code, name : 'BTF support')
++    add_project_arguments('-DNO_BTF', language : 'c')
++elif not cc.compiles(btf_enum64_test_code, name : 'BTF_KIND_ENUM64 support')
++    add_project_arguments('-DNO_BTF_ENUM64', language : 'c')
++endif
++
+ libtraceevent = library(
+     'traceevent',
+     sources,
+diff --git a/src/trace-btf.c b/src/trace-btf.c
+index 2d66e01..82ee785 100644
+--- a/src/trace-btf.c
++++ b/src/trace-btf.c
+@@ -8,12 +8,34 @@
+ #include <stdlib.h>
+ #include <stdbool.h>
+ 
+-#include <linux/btf.h>
+-
+ #include "event-parse.h"
+ #include "event-utils.h"
+ #include "event-parse-local.h"
+ 
++static void assign_arg(unsigned long long *arg, void *args, int size, int a)
++{
++	*arg = size == 4 ?
++		*(unsigned int *)(args + a * sizeof(int)) :
++		*(unsigned long long *)(args + a * sizeof(long long));
++}
++
++/* Print the arguments as raw numbers, for when there is no BTF info for them */
++static void print_raw_args(struct trace_seq *s, void *args, int nmem, int size)
++{
++	unsigned long long arg;
++
++	for (int i = 0; args && i < nmem; i++) {
++		assign_arg(&arg, args, size, i);
++		trace_seq_printf(s, "%llx", arg);
++		if (i + 1 < nmem)
++			trace_seq_puts(s, ", ");
++	}
++}
++
++#ifndef NO_BTF
++
++#include <linux/btf.h>
++
+ struct btf_header;
+ struct btf_type;
+ 
+@@ -70,7 +92,9 @@ static const char * const btf_kind_str[NR_BTF_KINDS] = {
+ 	[BTF_KIND_FLOAT]	= "FLOAT",
+ 	[BTF_KIND_DECL_TAG]	= "DECL_TAG",
+ 	[BTF_KIND_TYPE_TAG]	= "TYPE_TAG",
++#ifndef NO_BTF_ENUM64
+ 	[BTF_KIND_ENUM64]	= "ENUM64",
++#endif
+ };
+ 
+ static const char *btf_type_str(const struct btf_type *t)
+@@ -125,8 +149,10 @@ static int btf_type_size(struct btf_type *type)
+ 		return size + sizeof(struct btf_decl_tag);
+ 	case BTF_KIND_ENUM:
+ 		return size + sizeof(struct btf_enum) * BTF_INFO_VLEN(type->info);
++#ifndef NO_BTF_ENUM64
+ 	case BTF_KIND_ENUM64:
+ 		return size + sizeof(struct btf_enum64) * BTF_INFO_VLEN(type->info);
++#endif
+ 	case BTF_KIND_STRUCT:
+ 	case BTF_KIND_UNION:
+ 		return size + sizeof(struct btf_member) * BTF_INFO_VLEN(type->info);
+@@ -416,19 +442,11 @@ static void btf_add_type(struct tep_btf *btf, struct trace_seq *s, int id)
+ 	}
+ }
+ 
+-static void assign_arg(unsigned long long *arg, void *args, int size, int a)
+-{
+-	*arg = size == 4 ?
+-		*(unsigned int *)(args + a * sizeof(int)) :
+-		*(unsigned long long *)(args + a * sizeof(long long));
+-}
+-
+ static int init_btf_func(struct tep_btf *btf, struct trace_seq *s,
+ 			 void *args, int nmem, int size,
+ 			 const char *func, struct btf_type **p_type)
+ {
+ 	struct btf_type *type = tep_btf_find_func(btf, func);
+-	unsigned long long arg;
+ 	const char *fp;
+ 
+ 	if (args && (size != 4 && size != 8))
+@@ -446,12 +464,7 @@ static int init_btf_func(struct tep_btf *btf, struct trace_seq *s,
+ 	}
+ 
+ 	if (!type) {
+-		for (int i = 0; args && i < nmem; i++) {
+-			assign_arg(&arg, args, size, i);
+-			trace_seq_printf(s, "%llx", arg);
+-			if (i + 1 < nmem)
+-				trace_seq_puts(s, ", ");
+-		}
++		print_raw_args(s, args, nmem, size);
+ 		*p_type = NULL;
+ 		return 0;
+ 	}
+@@ -665,3 +678,35 @@ int tep_btf_print_args(struct tep_handle *tep, struct trace_seq *s, void *args,
+ 	}
+ 	return 0;
+ }
++
++#else /* NO_BTF */
++
++/* Built without a usable <linux/btf.h>: BTF can never be loaded */
++
++__hidden void btf_free(struct tep_btf *btf)
++{
++}
++
++int tep_load_btf(struct tep_handle *tep, void *raw_data, size_t data_size)
++{
++	tep_warning("libtraceevent was built without BTF support");
++	return -1;
++}
++
++int tep_btf_list_args(struct tep_handle *tep, struct trace_seq *s, const char *func)
++{
++	return -1;
++}
++
++int tep_btf_print_args(struct tep_handle *tep, struct trace_seq *s, void *args,
++		       int nmem, int size, const char *func)
++{
++	if (!func || (args && (size != 4 && size != 8)))
++		return -1;
++
++	/* Same as when there's no BTF loaded */
++	print_raw_args(s, args, nmem, size);
++	return 0;
++}
++
++#endif /* NO_BTF */
+diff --git a/utest/traceevent-utest.c b/utest/traceevent-utest.c
+index 25dceb5..b56941f 100644
+--- a/utest/traceevent-utest.c
++++ b/utest/traceevent-utest.c
+@@ -664,6 +664,11 @@ static void test_btf_read(void)
+ 	int fd, nr = 6;
+ 	bool malloced = false;
+ 
++#ifdef NO_BTF
++	printf("[BUILT WITHOUT BTF SUPPORT] ...");
++	return;
++#endif
++
+ 	fd = open("/sys/kernel/btf/vmlinux", O_RDONLY);
+ 	if (fd < 0) {
+ 		printf("[KERNEL DOES NOT HAVE BTF] ...");
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
