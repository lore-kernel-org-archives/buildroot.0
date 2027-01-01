Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56F1606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 15:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H1nfNIKc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B6C3E8085F;
	Fri,  1 Jan 2027 15:27:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QkpCuaJ6NG1W; Fri,  1 Jan 2027 15:27:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C5A8380827
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798817244;
	b=g02qcqEECty14gddc8oIXGU/Rk3AOOvMSXn/12Dl7XzTp6EnkrbemVnb9I+n8MeylGUp
	 di21YgwGbSCnv/EM+81hO+AbAThz9xAg7hyWs11u7KdNeQ9s5nhQlq02qVjg+yyg9xTlZ
	 +Rp9vmtTY5/3jKJiW6e5gb1qhBK7OC99t8km8WglObsswse6oAA1vhV/FOQIgkmZQfcR0
	 n2Uf+YHJUI/JcghTxChY89sfFZhllGK5HnJzfAbzVZETQaRZTBJJxAgMe6zWg3kun3j1K
	 K9tfgSxit+ecpSQVgwxgQbLl/K85kv/BfnZPx8yzAQ1/IbEVt7fPqQxVvtVzs+NFvRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798817244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=3jzRSTtS2lWJ+6kpqa69AJdI8qIvm72kQ2m74ofhSjQ=;
	b=AaukZFqo6XHlWIl0r6b9NNSQB+t3y9g1WYoRg9dOhsqpFkFqx283RBY6wOmyLZg92c5S
	 nM2o4PqbD6ohQzMjaPkoLcI+peTAP11OFME9HUkSaj7+gQkcCostAEt6sst/NDLblqm4V
	 pKfFQ+Ixa0llMkCGwXq24LVA/6J7cYb/L63VXS2rkj8v1b6ggOU03P6FwsX+sIJagO/gU
	 yjtDFcH4+bEQP8K6hQPiP62cd7RQf04xNWL3VCelYL7lgsisQzomSaz34BsVVcGwZVVaH
	 3+A7Lo4erkdX8YyLhQbOr+rXONNP5gmCVPedIRbr81zHofN6KKzBn+2UyTCAVd1FQDg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798817244;
	bh=3jzRSTtS2lWJ+6kpqa69AJdI8qIvm72kQ2m74ofhSjQ=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=H1nfNIKcTAN7ApnAdh3Ewc+bxarpNq1w4EDExl8zLynhPaM8w81bnjXd6L2qYr/Aw
	 CAVYDcc8WsMY/TEOUb1/zptSiWvyKvD8E0QcTv6X9goKxH5USaWNB1XXUNWqxswCa6
	 exO7xNE7rtr6yU2qs9Ik8T1gz5DSo9G1IDZ56D4BQhwVXwt0jacKCmKaVCJfDeqBIC
	 F5a4N1t9s2Kzv/Bs0W/T+LUvQyJKKzRDttnGhEjHLzYK7e/3xIK0DkiagYB1Ie5ml8
	 FLnedxfxvW3dh5eOgyF5lQ+NtcVgqn1rw5Bus/JBQMPY2yLQL7O1wzaxnQBGMXIt8O
	 zksyiwdb2HNjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C5A8380827;
	Fri,  1 Jan 2027 15:27:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D585FD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C7679409D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vhkhgeZSoL8A for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 15:27:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7D218408E3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D218408E3
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 83932C63440;
 Fri,  1 Jan 2027 15:27:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 36464608D0;
 Fri,  1 Jan 2027 15:27:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ED1EA11550051; Fri, 01 Jan 2027 16:27:15 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Daniel Price <daniel.price@gmail.com>, Martin Bark <martin@barkynet.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Fri,  1 Jan 2027 16:27:07 +0100
Message-ID: <20270101152711.1163767-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 1/3] package/nodejs: fix build with external
 libabseil-cpp headers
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When Node.js is built with shared external libraries, configure.py adds
their include directories to the global include_dirs list. This causes
these directories to be searched before the bundled copies of libraries
such as abseil-cpp.

When host-libabseil-cpp has been built before host-nodejs-src, its
headers are installed in $(HOST_DIR)/include/absl. Since the host Node.js
configure command passes --shared-openssl-includes=$(HOST_DIR)/include,
this directory is added before deps/v8/third_party/abseil-cpp. The
bundled abseil-cpp sources are then compiled against the external
headers, which provide a different API, causing failures such as:

  error: redefinition of 'absl::lts_20250127::base_internal::SpinLock::SpinLock(absl::lts_20250127::base_internal::SchedulingMode)'

or mismatches in raw_hash_set and CommonFields.

Node.js bundles a copy of abseil-cpp matching upstream 20240722, which
was compatible with the libabseil-cpp version previously packaged in
Buildroot. Commit 267a6fe44f2dc9d1565566976d530e9d01756be1 bumped
libabseil-cpp to 20250127.0, whose headers changed incompatibly with the
bundled V8 copy (for example, UnscaledCycleClock::Now became inline on
aarch64), which introduced the header/source mismatch when V8's bundled
abseil-cpp sources are compiled.

Use -idirafter instead of include_dirs for external library include paths
so that bundled headers take precedence. Keep the previous behaviour on
Windows, where -idirafter is not supported.

Fixes: https://autobuild.buildroot.org/results/36ffda8f9f4c2fd49f566e2dc91b557ddd749985/
Fixes: 267a6fe44f2dc9d1565566976d530e9d01756be1 ("package/libabseil-cpp: bump to version 20250127.0")
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...external-library-includes-after-bund.patch | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 package/nodejs/nodejs-src/0005-configure-search-external-library-includes-after-bund.patch

diff --git a/package/nodejs/nodejs-src/0005-configure-search-external-library-includes-after-bund.patch b/package/nodejs/nodejs-src/0005-configure-search-external-library-includes-after-bund.patch
new file mode 100644
index 0000000000..d3f925b809
--- /dev/null
+++ b/package/nodejs/nodejs-src/0005-configure-search-external-library-includes-after-bund.patch
@@ -0,0 +1,54 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Fri, 1 Jan 2027 12:00:00 +0100
+Subject: [PATCH] configure: search external library includes after bundled
+ headers
+
+When building Node.js with shared external libraries, configure.py adds
+their include directories to the global include_dirs list. This causes
+these directories to be searched before the bundled copies of libraries
+such as abseil-cpp. If the external include prefix also contains a
+different version of abseil-cpp (for example, when passing
+--shared-openssl-includes=/usr/local/include and /usr/local/include
+contains abseil-cpp headers), the compilation fails with redefinition or
+mismatched declaration errors between the bundled abseil-cpp sources and
+the external headers.
+
+Use -idirafter for external include directories so they are searched
+after the regular include directories, including those of bundled
+third-party libraries. Keep using include_dirs on Windows, where
+-idirafter is not supported.
+
+Upstream: https://github.com/nodejs/node/pull/68762
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ configure.py | 16 +++++++++++++---
+ 1 file changed, 13 insertions(+), 3 deletions(-)
+
+diff --git a/configure.py b/configure.py
+--- a/configure.py
++++ b/configure.py
+@@ -1680,10 +1680,19 @@ def configure_library(lib, output, pkgname=None):
+     (pkg_libs, pkg_cflags, pkg_libpath, _) = pkg_config(pkgname or lib)
+ 
+     if options.__dict__[shared_lib + '_includes']:
+-      output['include_dirs'] += [options.__dict__[shared_lib + '_includes']]
++      if flavor == 'win':
++        output['include_dirs'] += [options.__dict__[shared_lib + '_includes']]
++      else:
++        output['cflags'] += [
++            '-idirafter', options.__dict__[shared_lib + '_includes']]
+     elif pkg_cflags:
+       stripped_flags = [flag.strip() for flag in pkg_cflags.split('-I')]
+-      output['include_dirs'] += [flag for flag in stripped_flags if flag]
++      if flavor == 'win':
++        output['include_dirs'] += [flag for flag in stripped_flags if flag]
++      else:
++        for flag in stripped_flags:
++          if flag:
++            output['cflags'] += ['-idirafter', flag]
+ 
+     # libpath needs to be provided ahead libraries
+     if options.__dict__[shared_lib + '_libpath']:
+-- 
+2.43.0
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
