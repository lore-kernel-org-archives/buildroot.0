Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA1A606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gaAi/qt6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB4C060726;
	Thu, 31 Dec 2026 15:00:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oeLRAuqmd3-K; Thu, 31 Dec 2026 15:00:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 377C160707
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798729236;
	b=m7VKaeE6QBjKKEoXKZ8NRNxPYH8uuguDBF9gf/jRF5YoSBCjuQIaOdQwcMFv9nagY3aF
	 2EKbzyxKHIuVsGQjJDXwQ6Q8OESC3FiWA7x4lhLAQqLmHRG6ToHavUd0SyuUvn5SYV2TH
	 QDIgwm1TVtbGdtMpRX+ouZaPaGFzS0fs6CzR1QJTakmmFlWXgKZy4BdOcZ+yWdCot0EYG
	 llh+6c0O2W6yCGQvymcTyW62hI1YOLDA+3Qv/+mRJykwCfqV/163esLu6lLaadz0mnOKC
	 Y/HbZKhB5UTaNASJZUXUWAbKERJTrBgC+zHnvbS2eQyjQ7PwLdH75sbzDNS1Z0mEaqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798729236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BbPjPm0A4FFM14YL36UM1D/WKgp7jlZvhVu2J4LL0F4=;
	b=YVZ4f+eZfFa7f1cS6UI/RqwD/Q35EczKWpaENbOL6vjXrn2E8cHaPH9Fv3qDibT2ZoPC
	 cpAB6n0Td2EzJUx5p3yXe0Yk3lIT7E/P5uqwoJF0QZKCAv+ZsW7B0u8+v7dH9pAdNi9jJ
	 hlPQSSgf1o2o9deIsFABdBQx1vSLCZSMwU2ilfwHjVSlJqJoheeeoxpRrIaQv4bonvP/o
	 llApAvvYXlPUKAkOVXR1KSeSJriGdRCvC+dUY+7EDpx8kdR6bKQxNIn4eFMBj9ws6AkWP
	 ei2PgDR6KVEQCCCFvSZprHVcFMGCXyj0WUnr3CeE3g7xBKZk1TryA+RXbeytOuGmWtg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798729236;
	bh=BbPjPm0A4FFM14YL36UM1D/WKgp7jlZvhVu2J4LL0F4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gaAi/qt6b/52Uuei7dOvNjrSHziA5rKaJ5tceeXCfVz0iwqzzl8KAJyRDcqJswn32
	 in75yQqjZBUwYjXumIlM1ozlJPDMQFdJgQYqUbKy4zcHvZyevIkmmTI5Cqagh8YDWG
	 ZwmxAYbeIfsmVvLSYu6Rn7b8ano6ievJvohMLYyU6nb7nu/Sx5DVSmqDSK1g/ttjLw
	 MS/vnTogi9LWqq/TMp+efBOqHoToHR3lAOS8EhmlUUmQsCtIV0n8z0T8377nwhdT9e
	 jiMmLU3H4qhTRLn6qK1rXQOKEjfj8/UinqyIWjiY+Vo+J+rynAj67bD2Ae89xVpkec
	 EPaGlztsVF10Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 377C160707;
	Thu, 31 Dec 2026 15:00:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B14D2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8CD1C80B9C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SgsO6iloihsn for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:00:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ABD8D80863
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ABD8D80863
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3D6C94E40388
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0C3A860343
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8184A1155006C; Thu, 31 Dec 2026 16:00:28 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 16:00:22 +0100
Message-ID: <20261231150025.383082-2-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231150025.383082-1-thomas.petazzoni@bootlin.com>
References: <20261231150025.383082-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2/3] package/odb: fix build with host GCC 15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

host-odb 2.4.0 fails to build with GCC 15:

- The plugin API changed: source_location and location_t must now come
  from <line-map.h>, and the lookup_template_class() signature changed.
  Backport upstream commit 41c8ccaf ("Preliminary adjustments for GCC 15
  plugin API changes").

- The diagnostic_context::printer member used in validator.cxx is gone.
  Backport upstream commit 430d1036 ("Reimplement has_lt_operator check
  without full instantiation"), which disables this code path and
  reimplements the check using SFINAE.

Assisted-by: DeepSeek Flash Latest
Fixes: https://autobuild.buildroot.net/results/317b6a3e3090f951322e32f288f5c3162df57d04/
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...stments-for-GCC-15-plugin-API-change.patch | 68 +++++++++++++++
 ...lt_operator-check-without-full-insta.patch | 86 +++++++++++++++++++
 2 files changed, 154 insertions(+)
 create mode 100644 package/odb/0015-Preliminary-adjustments-for-GCC-15-plugin-API-change.patch
 create mode 100644 package/odb/0016-Reimplement-has_lt_operator-check-without-full-insta.patch

diff --git a/package/odb/0015-Preliminary-adjustments-for-GCC-15-plugin-API-change.patch b/package/odb/0015-Preliminary-adjustments-for-GCC-15-plugin-API-change.patch
new file mode 100644
index 0000000000..7e325bde7b
--- /dev/null
+++ b/package/odb/0015-Preliminary-adjustments-for-GCC-15-plugin-API-change.patch
@@ -0,0 +1,68 @@
+From e10c6555884b1df85ace36380803aee46d87aa02 Mon Sep 17 00:00:00 2001
+From: Boris Kolpackov <boris@codesynthesis.com>
+Date: Mon, 6 Jan 2025 14:44:56 +0200
+Subject: [PATCH] Preliminary adjustments for GCC 15 plugin API changes
+
+Based on the GCC 2024-12-31 snapshot as packaged by Debian.
+
+Upstream: https://git.codesynthesis.com/cgit/odb/odb/commit/?id=41c8ccaffd14f4a17f5dcb0f1f5b136d2fd76b65
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ odb/gcc-fwd.hxx   | 4 ++++
+ odb/gcc.hxx       | 2 +-
+ odb/processor.cxx | 9 ++++++++-
+ 3 files changed, 13 insertions(+), 2 deletions(-)
+
+diff --git a/odb/gcc-fwd.hxx b/odb/gcc-fwd.hxx
+index 618b106b..39c7e111 100644
+--- a/odb/gcc-fwd.hxx
++++ b/odb/gcc-fwd.hxx
+@@ -20,8 +20,12 @@
+ #  undef SAFE_CTYPE_H
+ #  include <coretypes.h>
+ 
++#if BUILDING_GCC_MAJOR >= 15
++#  include <line-map.h> // location_t (included anyway by above headers)
++#else
+ typedef unsigned int source_location; // <line-map.h>
+ typedef source_location location_t;   // <input.h>
++#endif
+ 
+ #else // GCC < 6
+ 
+diff --git a/odb/gcc.hxx b/odb/gcc.hxx
+index d8ad590f..40b9ec8d 100644
+--- a/odb/gcc.hxx
++++ b/odb/gcc.hxx
+@@ -177,7 +177,7 @@ INCLUDED_FROM (line_maps* set, const line_map_ordinary* map)
+   return linemap_included_from_linemap (set, map);
+ }
+ 
+-inline source_location
++inline location_t
+ LAST_SOURCE_LINE_LOCATION (const line_map_ordinary* map)
+ {
+   return (((map[1].start_location - 1
+diff --git a/odb/processor.cxx b/odb/processor.cxx
+index 8f273545..1edc8545 100644
+--- a/odb/processor.cxx
++++ b/odb/processor.cxx
+@@ -1935,7 +1935,14 @@ namespace
+       // specialization for this type.
+       //
+       tree inst (
+-        lookup_template_class (t, args, 0, 0, 0, tf_warning_or_error));
++        lookup_template_class (t,
++                               args,
++                               0,
++                               0,
++#if BUILDING_GCC_MAJOR < 15
++                               0 /* entering_scope */,
++#endif
++                               tf_warning_or_error));
+ 
+       if (inst == error_mark_node)
+       {
+-- 
+2.98.0
+
diff --git a/package/odb/0016-Reimplement-has_lt_operator-check-without-full-insta.patch b/package/odb/0016-Reimplement-has_lt_operator-check-without-full-insta.patch
new file mode 100644
index 0000000000..0b54df4302
--- /dev/null
+++ b/package/odb/0016-Reimplement-has_lt_operator-check-without-full-insta.patch
@@ -0,0 +1,86 @@
+From 672b576e6fd0aee6188e2f3abf92a85b117bcbb7 Mon Sep 17 00:00:00 2001
+From: Boris Kolpackov <boris@codesynthesis.com>
+Date: Wed, 24 Apr 2024 07:30:51 +0200
+Subject: [PATCH] Reimplement has_lt_operator check without full instantiation
+
+The full instantiation caused a segfault in certain cases with GCC 11.4.0
+from Ubuntu 22.04 (but not from Debian).
+
+Upstream: https://git.codesynthesis.com/cgit/odb/odb/commit/?id=430d1036e57ac7ce502079e245a01e3969c9e300
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ odb/odb.cxx       | 33 +++++++++++++++++++++++++++------
+ odb/validator.cxx |  5 +++++
+ 2 files changed, 32 insertions(+), 6 deletions(-)
+
+diff --git a/odb/odb.cxx b/odb/odb.cxx
+index af602996..c5d96865 100644
+--- a/odb/odb.cxx
++++ b/odb/odb.cxx
+@@ -880,13 +880,34 @@ main (int argc, char* argv[])
+ 
+             // operator< test, used in validator.
+             //
++            // Note that typeof() cannot be used in the function signature
++            // directly so we have to go though lt_operator_type. This means
++            // we get diagnostics from the compiler (followed by ours) but
++            // it's doesn't look bad plus C++98 support is on its way out.
++            //
+             os << "template <typename T>" << endl
+-               << "bool" << endl
+-               << "has_lt_operator (const T& x, const T& y)" << endl
+-               << "{"  << endl
+-               << "bool r (x < y);"  << endl
+-               << "return r;"  << endl
+-               << "}" << endl;
++               << "const T&" << endl
++               << "instance ();" << endl
++               << endl;
++
++            if (ops.std () == cxx_version::cxx98)
++            {
++              os << "template <typename T>" << endl
++                 << "struct lt_operator_type" << endl
++                 << "{" << endl
++                 << "typedef __typeof__ (instance<T> () < instance<T> ()) R;" << endl
++                 << "};" << endl
++                 << endl
++                 << "template <typename T>" << endl
++                 << "typename lt_operator_type<T>::R" << endl
++                 << "has_lt_operator ();" << endl;
++            }
++            else
++            {
++              os << "template <typename T>" << endl
++                 << "decltype (instance<T> () < instance<T> ())" << endl
++                 << "has_lt_operator ();" << endl;
++            }
+ 
+             os << "}" << endl
+                << "}" << endl;
+diff --git a/odb/validator.cxx b/odb/validator.cxx
+index f0edaaf2..a0ed9827 100644
+--- a/odb/validator.cxx
++++ b/odb/validator.cxx
+@@ -1364,6 +1364,10 @@ namespace
+ 
+           bool v (inst != error_mark_node);
+ 
++          // Old version of has_lt_operator() relied on full instantiation
++          // while the new one is based on SFINAE.
++          //
++#if 0
+           if (v &&
+               DECL_TEMPLATE_INSTANTIATION (inst) &&
+               !DECL_TEMPLATE_INSTANTIATED (inst))
+@@ -1384,6 +1388,7 @@ namespace
+             global_dc->printer->buffer->stream = s;
+             v = (ec == errorcount);
+           }
++#endif
+ 
+           if (!v)
+           {
+-- 
+2.98.0
+
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
