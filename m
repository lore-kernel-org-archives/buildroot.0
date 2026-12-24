Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDB0606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rx7cvDIE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L2Re2MI+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC11A80A96;
	Thu, 24 Dec 2026 18:01:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QVSm9PJw2gsN; Thu, 24 Dec 2026 18:01:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B8EFB80B33
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135308;
	b=sCZJik3q05bR31+t5Mx2pZMgo54B2HLXYO5No03yYZeRLx7DHBEppRA+yWUGnrohhX7H
	 qOWwIqOFwm6Cspa8kh5egW/ddkeVX9imLo5vc5R5TnEel70XtjIu2sYoSjlo2WONnDsq1
	 eafXJtbcvNoGnICA4lBLTRfnzar1t2yfjhuq7qpUQc3H9CSLM5KtmuGfT41weNPflPA/e
	 0b35EItgGTHdfh2likTExlckB0CYbw/Y0p5fHMkSvQVQYEcm2ohPftBJMlGKwsQ430p3C
	 aaU8EeftX9xYsqE5QtSD7PuhWNfoULRsAcv04PHkrfYMlrYF+7XxjFgLZrbMwqGAROA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=sEskRj/so74mTiwO/kVJEaMW0ApGunxEHhUtxN/vRbU=;
	b=CEgmUXvAtIrNmCxiE0O7ed683GcJe7KTdRzFPnhw4KfxKKPitLatsBvNhqWn62SZ8EWX
	 qvcMm6WIBNVGkf/bKY3fWvRfHyON53/f6Mx1/0q2GifkF7sK87vqp1iYURbqjjAzOV9H3
	 oeHuurbjRzVX0DG1zuHslfrRl/hOVO3inUUHbIoM3vEPesZ1VY+6JNynrjtLnejjlaDiE
	 eAWZYD/4ZX9OiyFAzHK8LA67Xvfki15j5GwBXKOg9tbr1TvUuFKwF45w7dxl4sJ8dGGVB
	 qRebz2NHK+kF3uo8i9k6tBd5/OOXhN0c6Yw//BRdhZu3FD05H0IZ0dRWcopewHvZIww==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=L2Re2MI+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135308;
	bh=sEskRj/so74mTiwO/kVJEaMW0ApGunxEHhUtxN/vRbU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rx7cvDIEh0hx6Cf+fRU4IOi9F7efygE/iezS5okqdvPBc5gyPiiV7BFqS9kmCLTAf
	 PilpiQ2Vk6Up2NkFwsXbwiRSp2JQmw/0OdIdIERhSMJ/x7MPb2g6G9xFAtURHU+CcI
	 uJ6aIGWAXVXtR4+K0jRhvhx2/6ATSSNdkp7BreJT3noKNsd4tnk/pdmOmTtK3rmV1r
	 +4EauCnj0Q/F9Bui/liIkK8CtE3LuGntZuI1SnDWagQgfNEZC+/wdyHKHpMWHDWItU
	 P3yUpRP8SipyUtaEBqoc0T3L1qlvEaNt6G1bqtvTeKeYdTMkhokngu3HXts60T15Da
	 zdWKgqe1eiRog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8EFB80B33;
	Thu, 24 Dec 2026 18:01:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0FB1775
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0230A80A96
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YU-TKEJFkWrj for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B11DC80E27
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=L2Re2MI+
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B11DC80E27
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8IxRf1JFTWRgn8IxBSVs; Thu, 24 Dec 2026 19:01:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135302; bh=t8HCEkIjDRAHnt/Cck0NeXBy7gGgu3yYW1kL6BaD+pY=;
 h=From:To:Subject:Date:MIME-Version;
 b=L2Re2MI+dWZgc+68jMGZ2QfEDrv6TE0F5Kxp0W2z39UJyn3J01SpcEXLRQ0Dgl5Fa
 7p9q21Bz+KluXvNFUcPBmKQyOzpaM+7wkMDG8yuw9/BkAps/WUTqrX4lwsYBa/1vds
 bJ+27S5kRZTD3bUKah4szXckwa4pYRPN1tRROw6LXw34o44uMqeHftD/CA7zvMpDhQ
 u+Rh47WLutFDD8+h2Q8+W1pTAC5jL6a9fArBozhsLye9li4K81dGfiHS3MahCArgb3
 SgdaC7+ggXfjCzTCpaT5MZ3yNKAB0JCDO2+LyvU0sQqX3HpQWQgMgyteBPyHcZJfVt
 0pGQQBUWNz5iQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 19:00:51 +0100
Message-ID: <c326e179924acbb22ae3573e82ea4beb79db57fd.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMLNxidW9fmA59ngGgm69asMlLM71XFNSNLQNfWf6iCd0QvKM5t1uvZJcKbHcd5n3RWi+Wstu5XaH8NlPZjLy8PwSgexV6B0epUMDT0tE7Qmu6FwhMGl
 VlIvn1FIAj1unaHhaAKpWQUnmxv8pFAO/nLmmJlhdiOCJkp9ZOk4TNXMnwhrmyFc4XSUpBnOLerKkaaVj4aItfW9tJSiDvjcR8bMhJtQqHoHVfR0mUzp2HPo
 IBqxPJE879ViVpOcokqH0Q==
Subject: [Buildroot] [PATCH 03/11] package/pistache: fix build with musl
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

Since the update to 0.4.26, Pistache expects GNU strerror_r on Linux and
uses backtrace unconditionally. Select its existing XSI strerror_r
wrapper on musl and check for backtrace before building the stack trace
logger.

Fixes:
https://autobuild.buildroot.org/results/e757f7ef61a6856b8b22cdd220b050994fd3a8e2

Fixes: db72d16ca1d7 ("package/pistache: bump version to 0.4.26")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0001-use-strerror-wrapper-on-musl.patch   | 57 +++++++++++++++++++
 .../0002-meson-check-for-backtrace.patch      | 47 +++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 package/pistache/0001-use-strerror-wrapper-on-musl.patch
 create mode 100644 package/pistache/0002-meson-check-for-backtrace.patch

diff --git a/package/pistache/0001-use-strerror-wrapper-on-musl.patch b/package/pistache/0001-use-strerror-wrapper-on-musl.patch
new file mode 100644
index 0000000000..ec9be5bc60
--- /dev/null
+++ b/package/pistache/0001-use-strerror-wrapper-on-musl.patch
@@ -0,0 +1,57 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] Use the strerror_r wrapper on musl
+
+Linux alone does not imply the GNU strerror_r interface. On musl
+strerror_r returns an int, which cannot initialize the std::string
+in http.cc. Use the existing XSI wrapper and share the decision
+between the caller, declaration and implementation.
+
+Fixes: cbb826ab621e ("Fix: Updates in Response to @kiplingw Feedback")
+
+Upstream: https://github.com/pistacheio/pistache/pull/1368
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/include/pistache/winornix.h b/include/pistache/winornix.h
+--- a/include/pistache/winornix.h
++++ b/include/pistache/winornix.h
+@@ -181,11 +181,13 @@
+ // Use #include PST_STRERROR_R_HDR
+ // mingw gcc doesn't define strerror_r (Oct/2024)
+ // gcc on macOS does define strerror_r, but the XSI version not the POSIX one
+-#if defined(__linux__) || (defined(__GNUC__) && (!defined(__MINGW32__)) && \
++#if (defined(__linux__) && defined(__GLIBC__)) || \
++    (!defined(__linux__) && defined(__GNUC__) && (!defined(__MINGW32__)) && \
+       (!defined(__clang__)) && (!defined(__NetBSD__)) && (!defined(__APPLE__)))
+ #define PST_STRERROR_R_HDR "string.h"
+ #define PST_STRERROR_R strerror_r // returns char *
+ #else
++#define PST_USE_STRERROR_R_WRAPPER
+ #define PST_STRERROR_R_HDR "pistache/pist_strerror_r.h"
+ #define PST_STRERROR_R pist_strerror_r // returns char *
+ #endif
+diff --git a/include/pistache/pist_strerror_r.h b/include/pistache/pist_strerror_r.h
+--- a/include/pistache/pist_strerror_r.h
++++ b/include/pistache/pist_strerror_r.h
+@@ -15,8 +15,7 @@
+ 
+ /* ------------------------------------------------------------------------- */
+ 
+-#if !defined(__linux__) && ((!defined(__GNUC__)) || (defined(__MINGW32__)) \
+-      || (defined(__clang__)) || (defined(__NetBSD__)) || (defined(__APPLE__)))
++#if defined(PST_USE_STRERROR_R_WRAPPER)
+ 
+ /* ------------------------------------------------------------------------- */
+ // Note: We provide the GNU-specific/POSIX style (which returns char *), not
+diff --git a/src/common/pist_strerror_r.cc b/src/common/pist_strerror_r.cc
+--- a/src/common/pist_strerror_r.cc
++++ b/src/common/pist_strerror_r.cc
+@@ -260,8 +260,7 @@
+ 
+ /* ------------------------------------------------------------------------- */
+ 
+-#elif !defined(__linux__) && ((!defined(__GNUC__)) || (defined(__MINGW32__)) \
+-      || (defined(__clang__)) || (defined(__NetBSD__)) || (defined(__APPLE__)))
++#elif defined(PST_USE_STRERROR_R_WRAPPER)
+ 
+ #include <pistache/ps_strl.h>
+ 
diff --git a/package/pistache/0002-meson-check-for-backtrace.patch b/package/pistache/0002-meson-check-for-backtrace.patch
new file mode 100644
index 0000000000..1ec9ecaea5
--- /dev/null
+++ b/package/pistache/0002-meson-check-for-backtrace.patch
@@ -0,0 +1,47 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] meson: check for backtrace before using it
+
+The Linux build assumes execinfo.h and backtrace are provided by
+libc, which is not the case with musl. Check for the function and
+omit the stack trace when unavailable.
+
+Fixes: 1a30f89a20be ("Commit for macOS support.")
+
+Upstream: https://github.com/pistacheio/pistache/pull/1368
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/meson.build b/meson.build
+--- a/meson.build
++++ b/meson.build
+@@ -195,6 +195,10 @@
+         endif
+ endif
+ 
++if host_machine.system() == 'linux' and not compiler.has_function('backtrace', prefix: '#include <execinfo.h>')
++        add_project_arguments('-DPISTACHE_NO_BACKTRACE', language: 'cpp')
++endif
++
+ if host_machine.system().endswith('bsd')
+         # libexecinfo is included for the 'backtrace' function
+         libexecinfo_dep = compiler.find_library('execinfo')
+diff --git a/src/common/pist_check.cc b/src/common/pist_check.cc
+--- a/src/common/pist_check.cc
++++ b/src/common/pist_check.cc
+@@ -28,7 +28,7 @@
+ #include <windows.h> // required for dbghelp.h
+ #include <dbghelp.h>
+ // See pist_timelog.h for usage
+-#else
++#elif !defined(PISTACHE_NO_BACKTRACE)
+ #include <cxxabi.h> // for abi::__cxa_demangle
+ #include <execinfo.h>
+ #include <dlfcn.h> // Dl_info
+@@ -131,6 +131,8 @@
+     }
+ }
+ 
++#elif defined(PISTACHE_NO_BACKTRACE)
++static void logStackTrace(int) {}
+ #else
+ static void logStackTrace(int pri)
+ {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
