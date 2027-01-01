Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C9A606A683
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ggNKDIIm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=pihhzMlv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 174B56061F;
	Fri,  1 Jan 2027 23:05:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OItL44KPz4aH; Fri,  1 Jan 2027 23:05:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2B8CD60635
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844712;
	b=aSXPBxGeuHXKiMgJu6TL1CYiB99UzMMzrxZpjwPeNoscmm/KOsBB7tdqBmFMHEzQY/Wv
	 FXudJmp+aIDCFtKnGp2JB3m192NQniJyN3uYBnpR22AwqW0I5A0e+GCbpSm34L1mG6zPy
	 lfe0gbSsrjvNBkXKiNtKkhbSdsf03/XdL7+hd0tnEmZeiG2HsABlOz4C3Q4UOnesBfEeG
	 dnfgw4f1Xd72dmLdXj/EdcyuzMVLqhnX6LcvZr4rNPuNGrfjUPEHSEMwbochqlyuPG2L3
	 k51xBeaBd8Wnu1p3Avdgfkiutbzdxo4rll9ncqgO/h8OuQcLCulEDlDh3Tt7hVH+OYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844712;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1PeUvidg6s9AkXt9AO0nRWqRDPtQdidCoMlGQXeAjiU=;
	b=Eui5VpYS0X9x0VXOVgYmODlTYaUUCRo/0fbhfi1ZkKOvFzZle5L/PC0WGv4EBqu7auGb
	 0BzmRSf4iTj6n8u0w6Gl/zHgfCdWyn2Xe4bnyPfGSlF/WPL6Z+/h/h7Hy4FWSsk2UlDzJ
	 YVRoYzuiSd30eoG8djV9uf7tf3kuxLV/jbyV8/5LKhJsJ3tzGbogzmewX0waSWDC3QJ2M
	 pelL5US6HIFWC5JWkD/Zmr0apZ1YEHo3mj4YKYMdQP8kZYgOKztS6l6J3w8z4PVeTv1mn
	 KuO+mI3L/GnNBjZgBxgrerlr578mx7IDoMx/CbNclgigYqAG38Ykpy1xeD6ErAspSAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844712;
	bh=1PeUvidg6s9AkXt9AO0nRWqRDPtQdidCoMlGQXeAjiU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ggNKDIImIACQVaBusvp9kUPTiKhHGeZKk9dEpYePRsqhet4hZp7lptJYirrdvM7qd
	 pVSEp5i0h5SLmzymV8Ey7k0SDam6KdFCsd/YtW5h00ThY3V7J3IpDIKjgnxH3UyB7F
	 VsWqddn/bSv9Sy9obIDkufIIro8dnzDre/majW4hnpe78LVQYA6ZAV0kobgnPcWpKm
	 ExfuEA4egIIXv4zBom59IFyglfwzTaLIoBTo5PAnuXu5XcucnTew8z9QChQwb3Hk/e
	 EpyjJ9Z1yGKn6Mg2TKR1F8lDJoYhfDtbNO4pTSRKUyPO5mOv+OxIIWVNgrUOgxIrhz
	 ylGLvWC5vUQxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B8CD60635;
	Fri,  1 Jan 2027 23:05:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ED0FD2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:05:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 508DD80BAA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:05:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2y_6cM5BeX2v for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:05:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2A66180826
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::536"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pihhzMlv
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com
 [IPv6:2a00:1450:4864:20::536])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2A66180826
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:05:08 +0000 (UTC)
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6cf0c1da5adso9926200a12.3
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 15:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798844707; x=1799449507; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0iv45sOMWFmROP28PiABT3MItUwU/p2v+oWTI84FgEw=;
 b=pihhzMlvez8LEOkvI0NkvJD2FUzH3OxoyGEVfdBB5UMH7kTclauNKOiMr6thBLtoTz
 VeEg4WNa2n6iyQ3VkStLseCYsmCknTuY7iPpvMyJPJ3feoGDE1VluPNDs15CLWdZ/Std
 x2VsGVnMWfZEVobb1vYb0InKC6rWw3uv07Aswxqt2f0Bmx9N68h2KXM7OMTYmszyluQe
 +tdZP5ZT1NaiaDvwQsih8KE0Yonz3YJCMBdcl7OeeFLTuEIrkQvZYMU4W/uXNuaozBXD
 gVWJ5x43frq6ThTkkPsOWvjal2GRVk/brRKRqu2RmebpwMjlI8dmtxwbzzVVuzFTZMSv
 DzNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798844707; x=1799449507;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0iv45sOMWFmROP28PiABT3MItUwU/p2v+oWTI84FgEw=;
 b=lvFNyXMIIxIZONi/Dp5ChF0fd61EuOFLyshfPSLce1QW7WZK7+qPmTTj6ZEMd748/4
 lRKka0ACHrBy5O5fKtVw698M6nqgPaFSyQ7N/j3qF3DUaRqnBsE/e1XlDolHUWT5xjcu
 +s0sXE7eI8MpUptxYLgClnQmwSg0Wst4Pt88mL5EXgPV5DQ1tC6sdAj7PSvvpySfyEAS
 SFRnOyuPYcWdwgsWWWTnnQV2hCA/2dBwyfs/a1ILTT4XaRzqf8+E9DcCoCsFLqkoFJhS
 4+GyGYwDpRtIDegp2JIf8k3D456+sNuhAWiDUDI7N5rSW6V/I5T54QxJYcHn2sxiWLWS
 CFdg==
X-Gm-Message-State: AB4q+uFry1OAQozCsCDt9rWE0OoohAZZT04OTVi0OTezGHUVsAB3sbKp
 WgKfNPwXxMSTm9E+lfxKpt24nXJMOLy3APQBZnvaKJhUOl5bIosa5Sh35RaQ/A==
X-Gm-Gg: AZFdTZdGpdss/pLTsiGnlckuAizULH7CrcJmQRn+J9Wb2mBGwHaew9LKtj2ZDKORWZF
 uBaG+PdU2k2Vuq9Tq5dGTwCd2QMuF7gqqJEtJaru5E+uvn6IVPVMHj0QP/wt3pUPJImwo4WIfvo
 iIkEazFO1yQEjb8uIuQ6cXSGo7DRXplrLwoI8GhKKN9K4cZm9mQHBzfjSmtklERtxausb7Zv7Xo
 8V+AwWQ8YXA/2tjq4paVk9UKfrEZM9VAxfYnfuhlR302d/P9Reth1j3+6mGJ7fYsWOhz8jlSDSF
 DLJlKH90d8PH8QFE7RRh8o6VXCahfduCM/dNaLsEI+rf1rDY16ppTqDJP4mvV4QExpwZ7uOVd4k
 +DJVD28n0t4QOGNngoZRGK95IQ0yjMIgbucoun1Gn74rPhgQ0uxeqrh5kez7JoaFhOWssL3P62i
 eFrco4zFwNTwgYHQftUugiYKSUoJncZ1w5J8uFfOTPYIAYy5W9oshTvywEgQDSNGU5MrvLLgj1c
 ERXS8B4Vv11CzJAj8UB+boRIVhwaoPcB0NxbQ0znIhYOIGx4F/66m/RhlwX/KDYSIxqzW/75XP5
 ZN+4kGqTnjftewLmcmIOWeHVOe0weKhMoh1z8V5P2ZinFazaU+bHDryxWzGXnCmnpWz9ozUacWz
 EufbsS7NUffFSf/YD18ffVyx5xQdJ+A==
X-Received: by 2002:a05:6402:1f0b:b0:6d2:72f5:2ac3 with SMTP id
 4fb4d7f45d1cf-6d300275d9cmr15368779a12.34.1798844706843; 
 Fri, 01 Jan 2027 15:05:06 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d2ed85041bsm10225397a12.6.2027.01.01.15.05.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 15:05:06 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 00:05:06 +0100
Message-Id: <20270101230506.3017824-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/openntpd: update the libtls patch to
 the upstream commit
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The static libtls detection fix has been merged upstream unchanged, so
replace the patch with the merged commit.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...igure-fix-libtls-detection-with-static-libraries.patch | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch b/package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch
index 0c171e371b..55d7a67e03 100644
--- a/package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch
+++ b/package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch
@@ -1,4 +1,4 @@
-From 18308d6b893d4d845ab65108aa19fd67a8793f63 Mon Sep 17 00:00:00 2001
+From 8dc76664dc610ded3a9ffeca018cd4017793bd7c Mon Sep 17 00:00:00 2001
 From: Yegor Yefremov <yegorslists@googlemail.com>
 Date: Tue, 17 Nov 2026 09:24:31 +0100
 Subject: [PATCH] configure: fix libtls detection with static libraries
@@ -12,15 +12,15 @@ the check fails and HTTPS constraints are silently disabled:
 
 If linking with -ltls alone fails, retry with -ltls -lssl -lcrypto.
 
-Assisted-by: Claude:claude-opus-5-5
-Upstream: https://github.com/openntpd-portable/openntpd-portable/pull/93
+Upstream: https://github.com/openntpd-portable/openntpd-portable/commit/8dc76664dc610ded3a9ffeca018cd4017793bd7c
 Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+Assisted-by: Claude:claude-opus-5-5
 ---
  configure.ac | 6 ++++++
  1 file changed, 6 insertions(+)
 
 diff --git a/configure.ac b/configure.ac
-index 2f38e74..115f784 100644
+index 27f14a7..edafd7d 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -68,6 +68,12 @@ AM_CONDITIONAL([HAVE_CLOCK_GETTIME], [test "x$ac_cv_func_clock_gettime" = xyes])
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
