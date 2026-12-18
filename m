Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55283606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ktiyuPb3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CAF360FB4;
	Fri, 18 Dec 2026 11:25:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gSZUxZNuwf0a; Fri, 18 Dec 2026 11:25:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 92D0E61020
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593104;
	b=Oai5tCJZidjW4zfa30c1iIy37iNL2eNIv4LpyUkkV9p1mf76pIpa8Z3NifaG79TRjnLP
	 +e0uA/UH11esSp8JoCoIe0xRCGyV7WB4CGhMoXaucoLwsaALCVzBLPKRVDIwlSsfaeMj2
	 GrT+1gTl/FATbB6teaWDebFr2kh20ug+7U6olSX/YLk5yrWVaAFm4zYXe/0HXTgTI6afr
	 fdC38ibCutOHjQ73Zsedrlf5uO12/m5K+FcgzJm+AN05dB5HaMqddi89YBmPoktTS6txw
	 5xCclhVI1109ZQERe1sHiSK0DsoF4enjI3cmAPspyre6sjDRbUZN7YAwbgw8ffJtbKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FGHCAP1X97FsqllNxk/FjrkKy9028dt2MQVHIXxBnXw=;
	b=kCrGnvg2zukvTkjobhe1aeSipH2H+1yohpjrBL5gIj3cNseRnNqOgYo6vYz2VKXxyNxV
	 yNJ4WUb3eAZXJ8oAJiIcu6TBE68LhlzVWItGLVOJujFY17KtILfZpu4CfAVu9AE4aRtcR
	 dBPL18sueOvGcUJ/lhNoxvA3qREjycISh2LExFXGYBeNkwhfLm4utSUPuSdTmrzDM3M40
	 dc5utvVTVHuNzZyZq1indJ8LoUfAYb9ibqHvTKY48t1peegqtlc23jbD8aaJ0Zd2bnQox
	 JSxssPU7hG/H6scR+yYQrIBQ7uEb0g+RbQrVbDfUbv8MEtTo9uO2RAmZ/hHHEh6GJYw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797593104;
	bh=FGHCAP1X97FsqllNxk/FjrkKy9028dt2MQVHIXxBnXw=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=ktiyuPb3wcJlIVJp/OqbP2Gr6DFaMRjGAdnM7f/s1c3gGFZwtSNWAQGdn2J+Qy4ik
	 3I+EwSweJeleK28O31zlGc/B3kLjx596ZGuTJ6Q2vrP/WAX7pB1Er0P6VZkNoEhJgk
	 ygoMriXgxmUkX8aJFcehQF6PDl9RRMMhRyYgcL4+Shloi9gIebTohG+Uultp0jzh90
	 C53GNixBpx9EUZ73akePs8Vn9d/AyGRlwnog8rmF0iprdnTz6hpGPlweMpnddFGGor
	 Hb+WaGgUJcPJmGpiyzPb02fKPfx4MYIB9bwyqjTljLlKUBp3QwYzM1za0aoQ6jXtQC
	 V0VnuJ8kpRupA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92D0E61020;
	Fri, 18 Dec 2026 11:25:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BD488D7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ACD91410DC
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OiYLzXRmBLw9 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:24:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A306410CB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0A306410CB
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:24:57 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so10874615e9.1
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:24:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593096; x=1798197896;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HlrtMfWjt3oIlSd3Gj6gBGGfItQ323hUYtPx9ryqxTw=;
 b=uo90x4QhNYsjo6Y+76FNtzFmOAJ0gFevkg5KoCnPObYUlB9DY4/VUS2A4I/t3T6j9i
 IUeRFuFJt+df8RTbfBJJId/ngtWjUzPLW12jTm+kpWhJi0L+80dBplZ7/73olAIoScGN
 4jQr/WHx/ertT6ZdeTZr5VeyVMEPNwwp4P5sevwvtXs2lxNpf2+3lVQsKqSq6iAFr8X2
 Fbe0tH3OlP+nbv6aaOqHXNF4TwVLhrHRf1Rp21/vJAGZmNrDnS9Oo6JgrjWAtKcsZCa6
 cl9K0fPA74cU6KwOGR8GqU4+ZMdyhweIFtKrGJndUfCX0xFMM9e1g5opUDVm941Twq3j
 yNEQ==
X-Gm-Message-State: AB4q+uEBs1dg72QRGYXLfEjsz01kp4SXXvgCvmRS0I/HMIub7QAXbOPw
 W2ut4qtygPkVV/zEzMZ+83wyWHe9B8MQ9buLgEiWX32LFHIibeI1G16QW0W+hKaBPthavR6T8Li
 mYk4Fr3U=
X-Gm-Gg: AZFdTZd5cvvj9p2yCgeqhys1cTXmPmTkfaGASxpugXLjSsA9HOrg3ndNdZOcx8wOpVD
 t2oFSd3IJgfoR7NXrMVYffBLT737stbghT68th1qBfgkBclQyP+vlwQ+bzf9Af9Zc4UA0I7Vgyz
 DZVCezMBjQhcN62/n/4ReC+seorknFZd4+3U0uliWbCVqNxYOiOMG4++aPTerifFSeNXGZU1/5R
 78US73IneFlkqBHT7BmPfXdOqlJ2J7ILCBOfBci3CyY1mwI9DW1mpWJinF7d4Ri8dj+iKP9f38s
 5UM6nYETWinQxIOSLiLVpxBX3szleeWWkUnQvp4HqHC9nVBLX7kLsLfeXT6qFlppY+K88VZnUVR
 8ql74sEBiVuNj2M86AtWvDwt9/l2JNCxy4QetlTAGX7yXbL4sYoZUZFSRWlzdW/3BA3m5VJc6O0
 gWJ/SnIs5mXI4T26w9mW2QlniUahPJjTN1GeKQ3+Scq+bQcdr9yWKGr4zTEfO4v1d96dVlFuriF
 yumjNltfrlIt6nyRzLeMn1qvjMQ0rcEfwCql1CU9HG9nqwQVsr8QAWNhZnaZyHAPc06Agu55Oih
 OVFrkH76SmqaE1qIa6V7WvgOKijkdImnAcxTMX88F5gZy2aJ05i3B71+BquqpvPM25SCh1Efjox
 pz6n0bIHihYM90X99vIgzw7IUGmgzmxl6bWQeIdg=
X-Received: by 2002:a05:600c:3b8f:b0:4bd:93ee:fd9e with SMTP id
 5b1f17b1804b1-4bd9e0ce0e6mr75983985e9.21.1797593095594; 
 Fri, 18 Dec 2026 03:24:55 -0800 (PST)
Received: from debian-hp-1 (ip-94-140-185-241.reverse.destiny.be.
 [94.140.185.241]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b5d08sm279746575e9.14.2026.12.18.03.24.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:24:55 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 12:24:18 +0100
Message-ID: <20261218112427.2019985-7-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218112427.2019985-1-raphael.melotte@mind.be>
References: <20261218112427.2019985-1-raphael.melotte@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2025.02.x 6/6] package/libffi: fix linking with
 glibc < 2.34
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
Cc: titouan.christophe@mind.be, thomas.perale@mind.be,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Yegor Yefremov <yegorslists@googlemail.com>

Since libffi 3.8.3, closures.c calls pthread_atfork(). Before glibc
2.34, this function is only provided by libpthread_nonshared.a, which
is pulled in by -lpthread. libffi isn't linked with it, so libffi.so
ends up with an undefined reference, and every program linking
against it fails, e.g. libglib2:

  [...]/sysroot/usr/lib64/libffi.so.8: undefined reference to `pthread_atfork'
  collect2: error: ld returned 1 exit status

Add a patch, submitted upstream, that searches for pthread_atfork()
in configure and adds -lpthread when libc doesn't provide it.
LIBFFI_AUTORECONF is already set.

This issue has been present since commit 07c0bc3755d7 ("package/libffi:
security bump version to 3.8.3"), which brought in the upstream
pthread_atfork() change. It only affects master, but should be
backported along with that commit.

Fixes: 07c0bc3755d7468380262401c2602ab65579355b ("package/libffi: security bump version to 3.8.3")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...ith-lpthread-when-needed-for-pthread.patch | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch

diff --git a/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch b/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
new file mode 100644
index 0000000000..0f04843593
--- /dev/null
+++ b/package/libffi/0002-configure-link-with-lpthread-when-needed-for-pthread.patch
@@ -0,0 +1,41 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Wed, 9 Dec 2026 19:16:55 +0100
+Subject: [PATCH] configure: link with -lpthread when needed for
+ pthread_atfork()
+
+Since aa9acfb6 ("closures: give a forked child a private copy of the
+dual-mapped heap"), closures.c calls pthread_atfork(). Before glibc
+2.34, it is only provided by libpthread_nonshared.a, which comes with
+-lpthread. libffi isn't linked with it, so libffi.so has an undefined
+reference, and programs linking against it fail:
+
+  libffi.so.8: undefined reference to `pthread_atfork'
+
+Search for pthread_atfork() and add -lpthread if libc doesn't have
+it. With glibc 2.34 and later, musl and uClibc-ng nothing changes.
+
+Upstream: https://github.com/libffi/libffi/pull/1204
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+Assisted-by: Claude:claude-opus-5-5
+---
+ configure.ac | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/configure.ac b/configure.ac
+index 5a2a16a4..9ed2d35a 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -86,6 +86,9 @@ AM_MAINTAINER_MODE
+ AC_CHECK_HEADERS(sys/memfd.h)
+ AC_CHECK_FUNCS([memfd_create mkostemp])
+ 
++dnl Before glibc 2.34, pthread_atfork() is only available with -lpthread.
++AC_SEARCH_LIBS([pthread_atfork], [pthread])
++
+ dnl The -no-testsuite modules omit the test subdir.
+ AM_CONDITIONAL(TESTSUBDIR, test -d $srcdir/testsuite)
+ 
+-- 
+2.34.1
+
-- 
2.54.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
