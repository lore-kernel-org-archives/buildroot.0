Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1AE606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 18:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iAIaKCZ+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Jg08VOxn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7C49406A2;
	Mon, 14 Dec 2026 18:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5WdiyyZluUX8; Mon, 14 Dec 2026 18:50:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 61C08405A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797274223;
	b=GxdWO07C5KzOnMcphl81NungPFPOq0hNSU8iuWHDi6z3tomVPnjx2G1tWpg55k3WbnkW
	 2D0IS4Mv7tZNM9KEun5ISBWYEz8oLLKm7Rv1ltUxjPS9AQI469g6yDEeFbMx4FW3G5p0E
	 DkRHrTlyoxMOIXgWh4sy1RAxiL2WESg57Y+dYVK5X33jFPfyIRZhBV7UQxBwzaHVrGsO8
	 DjQobIsFd9w9DEDRdcFpgVg6W7u7CfmGVCbhytAmSxfdCfjcs7xmeWQ7ax2ltsLSrxvGo
	 CN48NhxGer66kKuFkHq2b2YFQWaRRx/PtSWSwqYbCyTFYNMsVC7/4jNkP8fhQchB7og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797274223;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=+QVZRzulmIU1E2xEiPZot38/Sr1KsS0v+Kz1Fs4TYSQ=;
	b=KL/s/ScV/yXDVPoEXO0KvWW7iBIcTlSQc1jPlCav09EPW9KY4WA0LinQoiKdbHr2Wnas
	 iMQvJk7lecD6XlDDhNUa+zeD3PQmgiyHMrK/gFD6D09e3ODTMNEukY/XtU1wS/ksEKB13
	 EDChE4OfYW115PycEAmbizPiLMZcAANX3jJpKAHtONbRoQGOaJ+d+ngiJevegSYQKo+hR
	 6oWpx02FPkRyTYGp7PJ7aSZHGjZf/o/OLXuAOaxSc11CfZW/7icb/pr+Xqhd7zbtWOXcQ
	 C5EZP9CmhioxAHaP2pAzD8timJOSZY8d3wYg/RTui9+JoeYgVO/3/mQpQwaLrmZHiAg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797274223;
	bh=+QVZRzulmIU1E2xEiPZot38/Sr1KsS0v+Kz1Fs4TYSQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iAIaKCZ+Gb+BU4IUnX2O7zBU7CDXbrn6qNxxaze2L+SaXGH8LMCjJN+lIpS22TKGP
	 6JmxZyZCPfB7vcVljRL+IB1c/hajjfrAiMZFPMxe67OBfCPtcFwJ54qwTPSW87GjXA
	 qbUajyRpUnJiNw59mX01ewgh944t5x4RY4sjONDq01f7+SGgS9N2A3Df0EyHq4UlEI
	 2c5W46xDYabULG38O00ucQMMH1dUUUc9aWg5PGQ6KrK/DUBL4szUC9p0xgxeqDbFKn
	 SMKpi2gX1iroK0cNuQMRXOApzu1MK+kmOHV12QMUENq4I2hXaLa1bSDSvwyI30ZU/P
	 XRD1UXreHyTjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61C08405A5;
	Mon, 14 Dec 2026 18:50:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 630F9372
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:50:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 54D3D80C3B
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BDYZ1sJVtpqx for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 18:50:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D58BF80C36
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=Jg08VOxn
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D58BF80C36
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797274215;
 bh=9sV0sLT+9ug0YvFfftZrOnOHCzL7cOLposr7k0EeFtI=;
 h=From:To:Subject:Date:From;
 b=Jg08VOxnhR3+u4KMVBrnxnwaD/svYzoBgLRnaO4W1I6dCHiv1/LxldKt8yNBa1LS+
 DTMul02xSHA3YI3yp5M6kyOP/NisCjGWoP1LbeEGqikbI7mJS3OyTo7rKG+TakYZKK
 zEvqOC7OVNYPLmSekBUWbtd8dFUoYorjGCs2R/LCfWDkHIX+SAMeIk9+Fj+YJ3FwAE
 sRLRnO+9Ur1Nux7U21o88LacJifHEWmBkOA/UKdJndTjTW2ukj+MXc+br/tQlDKJEB
 PKh9dNRFVVdkcKMmPkkvNbTLJBLa7xeuhurPBhFie+6iG8CiLy7kOcMlaJD9YLq9p/
 EuFXkUZNPD+XQ==
X-KAS-Sym: v3:f51bdf72230551df:mHuDTcTkayEefJQbV3oqXEfxULJHiPCSFwxERYahpwOP9
 D3Ee37cFiwcscoY0XfNOKhHcjGD2+ISZ00zbE/VeGaT8E9JDq8IM240RXK5cWupgMko3Ew4dl17
 HHVsa+4h4NabcmJCyQf9J1nkP96tKukMqc5XHXcGtk9LWxk7OcYH1XPe6281540dxKTRDuw3Gjk
 He/6D1NHtS3FXwb5HcI7QBYmU6CIwg2IkyLqlvYOKp2wAvIWik4H8wcBTx69EDbxbM2E4HpgETn
 RIfk1QeKrpUuGPFSVgyLlrYwVpbxqBtvbyIJjAZHM2NCJq37VP87avLj47UUhDIh3OWash/Q==:
 5/ZT2GhfLqvsgtsFmWOSU+p1iLU+AZebhjjqZ+euknGpehg7buPWo846NTYJnvAMzlY5qjUUlu9
 pLxo/A0Ds0D+7O8LypKdBf5r8MyD65EGPtJu0SB6PQJMZrNG6bkNLJmc0gn5L8gk8QxiXXMB511
 aZbnEyaMjZBGb+lxHsyUX8SAwB2xjJY4bOHulhb4SzQdQLVne+fxucVkXy+IRn577gLty1ho9vJ
 7FnJ5Z3iuSzsmoIGUAmjovuFVW008mQCb5uA9zHF5fxLo2mx8xdB5Z6ynBKIvtvn2uGby6gqKfa
 /YoekIuJNGvMkBS+VXIayXne0DPNZ6MPussUgSiUL1o2K4OBPXe6/2xifj95Hur4veL+zUiDd+d
 Zdp7NBiMR2D9O1hJixlCr5a5bSJ6/Q3sH0jKcR9P/u8ICneVNzgwZwOUkoRmyZk2HKGFnamETRF
 +cD6mlX+RFtROVlToqjNp0a08JES+Wz67iLDLvQ4+PF4TC4vqTMhWyAsF8kLR0e2xh2P04aYCsI
 Ye0/Cubmj+AVKomZ9jb/2DAnZig40jqNnagEOy0mXhGh7WBzVT8cJ0PyEgGISP6LA4wf9UNJSoK
 5dgyIQ==
Received: from fli4l.lan.fli4l (p54a1baeb.dip0.t-ipconnect.de [84.161.186.235])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 0D74FA4C3C76
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 19:50:15 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:45852)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xdB7m-000000003Df-0E3n
 for buildroot@buildroot.org; Mon, 14 Dec 2026 19:50:14 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 19:50:14 +0100
Message-ID: <20261214185014.3703967-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 7.3.x, 6.18.x,
 6.12.x, 6.6.x, 6.1.x series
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the latest kernel releases to:
 - 7.3.8 -> 7.3.9
 - 6.18.67 -> 6.18.68
 - 6.12.121 -> 6.12.122
 - 6.6.164 -> 6.6.165
 - 6.1.194 -> 6.1.195

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/{6.1.194 => 6.1.195}                   |  0
 linux/{6.12.121 => 6.12.122}                 |  0
 linux/{6.18.67 => 6.18.68}                   |  0
 linux/{6.6.164 => 6.6.165}                   |  0
 linux/{7.3.8 => 7.3.9}                       |  0
 linux/Config.in                              | 10 +++++-----
 linux/before-6.17/linux.hash                 |  6 +++---
 linux/from-6.17/linux.hash                   |  4 ++--
 package/linux-headers/{6.1.194 => 6.1.195}   |  0
 package/linux-headers/{6.12.121 => 6.12.122} |  0
 package/linux-headers/{6.18.67 => 6.18.68}   |  0
 package/linux-headers/{6.6.164 => 6.6.165}   |  0
 package/linux-headers/{7.3.8 => 7.3.9}       |  0
 package/linux-headers/Config.in.host         | 10 +++++-----
 14 files changed, 15 insertions(+), 15 deletions(-)
 rename linux/{6.1.194 => 6.1.195} (100%)
 rename linux/{6.12.121 => 6.12.122} (100%)
 rename linux/{6.18.67 => 6.18.68} (100%)
 rename linux/{6.6.164 => 6.6.165} (100%)
 rename linux/{7.3.8 => 7.3.9} (100%)
 rename package/linux-headers/{6.1.194 => 6.1.195} (100%)
 rename package/linux-headers/{6.12.121 => 6.12.122} (100%)
 rename package/linux-headers/{6.18.67 => 6.18.68} (100%)
 rename package/linux-headers/{6.6.164 => 6.6.165} (100%)
 rename package/linux-headers/{7.3.8 => 7.3.9} (100%)

diff --git a/linux/6.1.194 b/linux/6.1.195
similarity index 100%
rename from linux/6.1.194
rename to linux/6.1.195
diff --git a/linux/6.12.121 b/linux/6.12.122
similarity index 100%
rename from linux/6.12.121
rename to linux/6.12.122
diff --git a/linux/6.18.67 b/linux/6.18.68
similarity index 100%
rename from linux/6.18.67
rename to linux/6.18.68
diff --git a/linux/6.6.164 b/linux/6.6.165
similarity index 100%
rename from linux/6.6.164
rename to linux/6.6.165
diff --git a/linux/7.3.8 b/linux/7.3.9
similarity index 100%
rename from linux/7.3.8
rename to linux/7.3.9
diff --git a/linux/Config.in b/linux/Config.in
index f97dd3c7ea..8e3d5ea5e1 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -169,11 +169,11 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 
 config BR2_LINUX_KERNEL_VERSION
 	string
-	default "7.3.8" if BR2_LINUX_KERNEL_LATEST_VERSION
-	default "6.18.67" if BR2_LINUX_KERNEL_LATEST_6_18
-	default "6.12.121" if BR2_LINUX_KERNEL_LATEST_6_12
-	default "6.6.164" if BR2_LINUX_KERNEL_LATEST_6_6
-	default "6.1.194" if BR2_LINUX_KERNEL_LATEST_6_1
+	default "7.3.9" if BR2_LINUX_KERNEL_LATEST_VERSION
+	default "6.18.68" if BR2_LINUX_KERNEL_LATEST_6_18
+	default "6.12.122" if BR2_LINUX_KERNEL_LATEST_6_12
+	default "6.6.165" if BR2_LINUX_KERNEL_LATEST_6_6
+	default "6.1.195" if BR2_LINUX_KERNEL_LATEST_6_1
 	default "5.15.227" if BR2_LINUX_KERNEL_LATEST_5_15
 	default "5.10.276" if BR2_LINUX_KERNEL_LATEST_5_10
 	default "6.12.114-cip34" if BR2_LINUX_KERNEL_LATEST_CIP_VERSION
diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
index 9b98c36b59..429e083ab7 100644
--- a/linux/before-6.17/linux.hash
+++ b/linux/before-6.17/linux.hash
@@ -1,7 +1,7 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  7b2d2012e6ec4014dd5c4762100e110bc48ee03852ca687afde8a21e85d62608  linux-6.12.121.tar.xz
-sha256  ec336ffa3bea57563b6ef880f7b2c4fa34b1ecb3e99a0fa5c70e2f5091111aa9  linux-6.6.164.tar.xz
-sha256  d89a1bde5bb55bd15cb2a25403b71b16f34df137108280469c69323ba3ab155b  linux-6.1.194.tar.xz
+sha256  9996dbb27157f37ead16b49d64fef540a5a49e87165aeb129dd088d1dfc18f3a  linux-6.12.122.tar.xz
+sha256  d843e7bf83dda952fd3630f3eca90130898c96727af8801eaf12b5b27d6b4d08  linux-6.6.165.tar.xz
+sha256  b0199736e06457d8d255956ddf57a7585cc875ec4d44745c6665a2ab9ab61a86  linux-6.1.195.tar.xz
 # Locally computed
 sha256  c4c21ee6722dd5d6a199099e5e68e2f0ef002c34e6e23ac0aa7ce92ba7710a8d  linux-cip-6.12.114-cip34.tar.gz
 
diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
index 739f512381..93fa30facd 100644
--- a/linux/from-6.17/linux.hash
+++ b/linux/from-6.17/linux.hash
@@ -1,8 +1,8 @@
 # From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
-sha256  92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec  linux-7.3.8.tar.xz
+sha256  0b4e36affa68dcfe85fee4575e1760060fbf5d47b1794d63f9509c1a5dcc34ae  linux-7.3.9.tar.xz
 
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  5101aecb9198c8153f6915b5f5186333b8e5f01b7f19ae465f39c14dc3a0a54c  linux-6.18.67.tar.xz
+sha256  9d7f704852de64d324b3583de3c639762895dfb4a00ef788a7109ac6591e340b  linux-6.18.68.tar.xz
 
 # Licenses hashes
 sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
diff --git a/package/linux-headers/6.1.194 b/package/linux-headers/6.1.195
similarity index 100%
rename from package/linux-headers/6.1.194
rename to package/linux-headers/6.1.195
diff --git a/package/linux-headers/6.12.121 b/package/linux-headers/6.12.122
similarity index 100%
rename from package/linux-headers/6.12.121
rename to package/linux-headers/6.12.122
diff --git a/package/linux-headers/6.18.67 b/package/linux-headers/6.18.68
similarity index 100%
rename from package/linux-headers/6.18.67
rename to package/linux-headers/6.18.68
diff --git a/package/linux-headers/6.6.164 b/package/linux-headers/6.6.165
similarity index 100%
rename from package/linux-headers/6.6.164
rename to package/linux-headers/6.6.165
diff --git a/package/linux-headers/7.3.8 b/package/linux-headers/7.3.9
similarity index 100%
rename from package/linux-headers/7.3.8
rename to package/linux-headers/7.3.9
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index 25356d1a3b..0b57ddda4a 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -466,11 +466,11 @@ endchoice
 
 config BR2_DEFAULT_KERNEL_HEADERS
 	string
-	default "6.1.194"	if BR2_KERNEL_HEADERS_6_1
-	default "6.6.164"	if BR2_KERNEL_HEADERS_6_6
-	default "6.12.121"	if BR2_KERNEL_HEADERS_6_12
-	default "6.18.67"	if BR2_KERNEL_HEADERS_6_18
-	default "7.3.8"		if BR2_KERNEL_HEADERS_7_3
+	default "6.1.195"	if BR2_KERNEL_HEADERS_6_1
+	default "6.6.165"	if BR2_KERNEL_HEADERS_6_6
+	default "6.12.122"	if BR2_KERNEL_HEADERS_6_12
+	default "6.18.68"	if BR2_KERNEL_HEADERS_6_18
+	default "7.3.9"		if BR2_KERNEL_HEADERS_7_3
 	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
 	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
 	default BR2_KERNEL_HEADERS_CUSTOM_REPO_VERSION \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
