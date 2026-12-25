Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3D1606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 10:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RBJ+oWFP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mNcqDX0Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B72B740ACF;
	Fri, 25 Dec 2026 10:21:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V8CMlDsUQm7w; Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B450540AA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798194081;
	b=innMwdXnHlPUd6qczH7WcwL4J3JbD+O6L7nKFOAN1p694Vd3P1kQDQPeDg6EWToHJgSu
	 uwFYDuYGTLcFv7npvcvsgQeXkvvw3A7yRaA+58RyQ1nydUlsrEYBqlkUywRmC6llWOCcn
	 GU1XcQC3U473Qy266fnmn7QZapRYiA2cbf3xfLnRLybJi1t4aWJwBv8Fhbt4sOqJtiWIR
	 dkC2jMRC2i2lCCseEvmzvCJa0nz1q1xvllgExTbdPs2yj0xD77ODhRjIssFADl77dKUmN
	 DJw+MlOyI/Jz5gwxCXYtDxpaIsWFJWq46+UF755D2BmB1w5nUu3sF9JLystVpflYKKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798194081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=H6h6WqFMZvu6Xy3aAtefqin345Cx8vMBfKX87cG0ITI=;
	b=kTMkdVQiD2eTR6RcrjKmKRwJzzZguGqvlZdpXDauJJAzFWsy/PMTf9hFZXz37xFGR2SE
	 JcZiwadShZAonBuTIcgfDBxZIMHxO0WIKYwLWKfeHRTGgoVyxhsTwASCOqXyLJF5i/bpQ
	 9FWuLrDe4dvyP1p6GYtEQIS+HMxZ+HOgUG2pHHHOtomzIH0tvCaF2IDg8QRiXthCTLDgG
	 bP3w+eyyTy9/TXCy7TdWlrMUtoRwrDzJfB2N1Trkt9V9sP0IRNwfHbXy1MFDTeVuc8m1v
	 MbnXFIdsH0vtkXDHnHKkxyRaRHUkbRRdKHaCtClZY4ysJknMCwo3SvXe4JnSj4Qb51g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798194081;
	bh=H6h6WqFMZvu6Xy3aAtefqin345Cx8vMBfKX87cG0ITI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RBJ+oWFPX/FgpkiDiykDOxWQNKPT7BIOY9weZR2WgUFBNJvdpCIX6P/itP0L7FL5R
	 ThnoFIqo7QT28cTGIBsy/Ai9UPVoNxGFFIThdBrSsvJEh1BYW+mPRFFR3/Sf2lXR9H
	 VeAbDzURMAN72Lk3qZh+aYxexJgGAiFH1NosYSIYwP7AvinIV0ySpPmWKWbMmZ7Oj/
	 fJmbgzS+tjwVNMdDRuzCNG+sZEv/i0D/YbnkTW54H23WUIOU4ByxjvordRN79vF5tc
	 N0Oytdx69j1NjLT9D4Wv4lB78OtEQv3fQ+9l6XsGNufpswv5eOj5ny8cdl6ddamaAb
	 EyK0/ZI0qLXdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B450540AA9;
	Fri, 25 Dec 2026 10:21:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 73EB5BEC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 53B9F400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D5ZteXZAZBgv for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 10:21:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 138354005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=mNcqDX0Q
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 138354005F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 10:21:12 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h2QAxvmm7ct6mh2QAxEiYe; Fri, 25 Dec 2026 11:21:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798194070; bh=kSmXfGHDlO5Gn0hOJ8h9e6JfXD6ElS93SVCAeAO6JuU=;
 h=From:To:Subject:Date:MIME-Version;
 b=mNcqDX0Qr6/9prwd2z5QtyLd23bDGuAA85f+L62JCSF0LdhnP9smQcgeBhIfpPFBJ
 8/IX5x0RzxQVgDm6wTcOAUZanmA4qfLpZk5/HyNVg5nRH+sinluw3XH3Oa6m6gz9Ux
 pPjm2Z/7RTiF9P99S/8xXlbrpZuUQudppI3bts0IsZbQjkAn1BNgAH93Yys2w+JGK2
 dSAeGdGVKWcxq7bIBoTMQCJIICnqy1AEnZk18aeOrh4uwMSMgMUWJLeVgO4cKCYERs
 VLmdh0og9r6MSsSq1YbA7Q7KB77OsVtVVUE14fMKBluSZef0XD3plyiSlWw3uRL/58
 I9GC9dd/ELM9w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Gary Bisson <bisson.gary@gmail.com>
Date: Fri, 25 Dec 2026 11:20:39 +0100
Message-ID: <20261225102048.829656-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIQ6aAdEW+NtZswSmCpmvR+hZaXwRkV6gxTxFbMgbJoCbFayVdJGNNd862zziSNuhsKHsEJsd1+plksAvgCnNwiJ2O8QBNn2kcB8cdP/vOPGKp2AVSqK
 3aIas568oPTwkAufZpZYxxWToO1gOXDqIXjEDKqEW0SmDEfzV6+yy5oP7b8//xKLZpKbOfsjFVoOiskzrzhcKbApGFh+y0RZoqm6dXT7ypACDuEnIOPi/PNl
 sBjkXGy49lvBi0CauB2BhUEVLxLU14l1Y9e56drY/ls=
Subject: [Buildroot] [PATCH 05/10] package/libimxvpuapi: fix configure with
 Python 3.14 or newer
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

Waf passes two optparse-style %default placeholders to argparse. Since
Python 3.14, argparse checks the help strings when registering the
options and aborts with "badly formed help string".

Drop the redundant defaults from the option help. Upstream removed these
options in version 2.0.0.

Fixes:
https://autobuild.buildroot.org/results/c48262ff4945e4031878a51e1bcf3d6ee4647e57

Fixes: a0a6abc8b193 ("package/python3: bump version to 3.14.2")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...1-wscript-drop-optparse-placeholders.patch | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 package/libimxvpuapi/0001-wscript-drop-optparse-placeholders.patch

diff --git a/package/libimxvpuapi/0001-wscript-drop-optparse-placeholders.patch b/package/libimxvpuapi/0001-wscript-drop-optparse-placeholders.patch
new file mode 100644
index 0000000000..a388b09701
--- /dev/null
+++ b/package/libimxvpuapi/0001-wscript-drop-optparse-placeholders.patch
@@ -0,0 +1,26 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] wscript: drop optparse placeholders in option help
+
+Waf uses argparse, which treats %default as a %d conversion. Python
+3.14 validates the format string as soon as the option is registered
+and raises ValueError. Drop the placeholders for these two opt-in
+flags.
+
+Upstream: N/A, these options were removed in https://github.com/Freescale/libimxvpuapi/commit/1e9a5ed380f1db90b8e0bd5fe8bff8c737ea2370
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/wscript b/wscript
+--- a/wscript
++++ b/wscript
+@@ -47,9 +47,9 @@
+ 
+ 
+ def options(opt):
+-	opt.add_option('--enable-debug', action = 'store_true', default = False, help = 'enable debug build [default: %default]')
++	opt.add_option('--enable-debug', action = 'store_true', default = False, help = 'enable debug build')
+ 	opt.add_option('--enable-static', action = 'store_true', default = False, help = 'build static library [default: build shared library]')
+-	opt.add_option('--use-fslwrapper-backend', action = 'store_true', default = False, help = 'use the Freescale VPU wrapper (= libfslvpuwrap) backend instead of the vpulib (= imx-vpu) one [default: %default]')
++	opt.add_option('--use-fslwrapper-backend', action = 'store_true', default = False, help = 'use the Freescale VPU wrapper (= libfslvpuwrap) backend instead of the vpulib (= imx-vpu) one')
+ 	opt.load('compiler_c')
+ 	opt.load('gnu_dirs')
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
