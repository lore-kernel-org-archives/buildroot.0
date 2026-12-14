Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648FA606A330
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 12:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EJiuBl3i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9l5ZR6E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CD8640639;
	Mon, 14 Dec 2026 12:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5F90Mt0yCwAr; Mon, 14 Dec 2026 12:26:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8889140650
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797251208;
	b=APTMDst8ZEbQsRvdUJPOaYs2Lh0eEd3Xf/0l5EbQvFPwPdA/cL1qTKqZ/QBUdBnk49K2
	 tBWxpiYaG6lZWc6rfqDhnC0wNcEvcYfi2JoYm8TX43mGNYD1WajIs9BKRPvOvBEPCEjmX
	 VFN6AYcuevbjTtWOe+9yak1SnYlOW/OGfMEaJJOKhttCCLWaDTGamyR8ElqyxKb7RElOR
	 eJchONWIrcYg+MMfhsdFKPTKaWzh0n10PPjsnO0mrAtzjHUr9sZA83RwYQF4VlUTWuuRr
	 AQKIo9whiJIOgn8CC4AC82OXjyhCBhvoxrqIMoHNTCk02nS9QfMI4QTseIjOIz8TNPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797251208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZbmZ4Aj7UxJBJQCDCDl3oQs69n+duDNuaaAGTzePDmc=;
	b=YQIIN8XCm16q6wAiKuu0YIw1k1fN3sEZCooz1CjNeZAXPdwIJve6fmehFoJM9U+9kWCB
	 lp+d9NRh1H7+wdJUPHn1ZPs1mDGo0No0r8+MDB148im7p8BM7o/nR5n5rTHhKbFQUmX54
	 qIRaLZ4dQmJU04dToNlwd/t+2VCBRKyygTVUMJRqAftJgF1RvHqyhkNIIb3rd2nBYMSg8
	 1D1F/LvMd3O261T8bjIeAcjxcLqrHyNYoCuVk5zDKON2De8RGh7B7aCy+JxLCwDCJdsd+
	 s3qxXHAc8hVHEy+pJOsYkU0fS8V3kAr0ER0WPEb0BGUeNgy6GE9987+F8rv8rz5t9RQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9l5ZR6E;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797251208;
	bh=ZbmZ4Aj7UxJBJQCDCDl3oQs69n+duDNuaaAGTzePDmc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EJiuBl3igwqgDbSQiMQS1etgXh1cUzHLrIl7nOO+tue/NKdb/8OdhXbU+FjpDo8Oa
	 qw+HhhAam1fiwJTStNYwrbQo/LfkrePy3E2eRvewWF0ITCYCWWKe5Zzn5uhL6xogMx
	 z18D/Zu0F8A71rHDEEDtsu2l7sdtWChbUsuxB58Z9duASz/r4ju1W76d3IPnx7ohAD
	 lkftK1mrmSPG4k5fuqlc0DLcKv1a20MCjuxLM3j1eDseiOqQ8fxImRFYcSfllsWs/j
	 1HyGR2L5Mn9YtGp6AqpmDzRXjBM49aJqV1nFKgLWL8vjzh0LUcngU063+GQStdEmcL
	 xZxgyPjChxm9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8889140650;
	Mon, 14 Dec 2026 12:26:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 179482DF
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F16A440650
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GSw45QJjB9bM for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 12:26:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 56B6940639
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H9l5ZR6E
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 56B6940639
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 12:26:45 +0000 (UTC)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f04f61282dso16369205ad.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251204; x=1797856004; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V9JexhZFdAAk2waqv4TrLC/PWzWqFiT1+WR33DgV0uM=;
 b=H9l5ZR6E/r1mOJ0C39x8CamMT0mGMFE/UW2ti7cF9wMEBeRUK0mkjT9RmEtje1DBj0
 Hzkx2BcrnZk3zOHNB4vLlCGU0MOZzLwJxrwxUHFo4ZMmYF2eAdKCsU9irnrbjtE93tvD
 ntLiM5UfyV4EtcOUB9yphTZsNGTE9e6GqhlYQFJO15jiHrMAFTHhhFF15pB+Z3Rk9pTs
 jCX82XvQckJwRg4lhXEiJDwlf8pxLaWLFEeodX/Q4/LOLHHrsz2qRROhvJO0Tjsq79vU
 oV1D3ivY9ZD2nZDbQTL3AxFKjnTPeQBSaC91LumkNGPWEUF2a73au/1lUGD/ns5SepCn
 k/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251204; x=1797856004;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=V9JexhZFdAAk2waqv4TrLC/PWzWqFiT1+WR33DgV0uM=;
 b=U3iceUYoO1QLpwfGJPKSp2/IFs3iYFt/3ixehNNfV755bRAhUzjjHFuiDazJ/Z0kBK
 P+yt1BKybT1Hw2BTvo6fbVOUNGhRrjxK3WyCQm1DC6i8bNl0wd1qRDuYbzJlQCbVwZnw
 gmdbhsB2oqftMkF4ujwhWl2e7Ju21YFb8DvUqZEMoX9pxibLHUrskaBpPlIBpNH5mYYX
 mYUvvMYNnWDCaJz2DhR/rkCL/yFy1vtXSAxOTsSlEinjCmq4W/q91tZXkv0gAaJFsqTF
 QR4cYy5qWEP4hZtA/7XwCS78JI6UNHXm60WNs3IPQ6qgonRqZRKzUoUbIqnEVTbZG7ku
 3AaA==
X-Gm-Message-State: AB4q+uHuwnrh7VzeXIt/+pGwLb/6J+eWMsXjrSLCc3dKRm6VtXqvWlAl
 I+E4SeiYSShp07r3YpWJzPq2Bwptibx2ubAGedo/rHTZJmFAYYXQ+Zfp9tEJsA==
X-Gm-Gg: AZFdTZcYb9W7mMyQF57hrNLaH6hjrcGYIdxUHcj7YpFYZXrxY+eItkZKpIxR5gxNQOo
 ROQAoy6tKdKaFky5E5HTNGlJ3fTmKYfkyb8Gx1lscK97QGocOUyIRilybFBovlia7XwA5RbQnTy
 uXUefQ0f/ZcrNE5TDo4qpId6sOYZUv/TlwGALYB64b+VeiFngoXvPgI/Zu8KjPikbMcrunGyA0N
 pFS9iTXwnCSh3MBTmaqNSwGuK82E63tkaG7USb9OOdyklPCkfdfZOy66rc2R3Dkx0njIHUFHuF5
 g/T4SVN4Bvu+K/Sb8k0jW2+Z6SbLJ4jTtw+s7tbO8/s0+kfm2Rlguy9cojgCCDXTNPhegYWBlwV
 3GynLr94c+Jr7jbsfKQ06kub/MhAi2ycqPFDPkNfiwL38ub4Uw7x4ynYTZdU1SjclTGZbkjF1hQ
 TfJpyz7EzXZUuHSWaxngiYSrCsF3yNS3JMnJ2eveyTnRPimoX4pk84tZX8MunhmpsMAu0AF8Uf6
 hMyA6RY7H+n5PaSlyNVVXi6eir5LmpfHwoPngHFP2m4gmgcGn7tDuKSt3OX2VqtC7NV/heaD7/q
 cdk70hw2IyHYTdMaJzvzlydXklwf002RyV8HQOO2Jt/wsG3rLbS5pczM+8iSNQ==
X-Received: by 2002:a17:903:32c9:b0:2f0:b599:8c98 with SMTP id
 d9443c01a7336-2f4a92dae09mr47670555ad.42.1797251204285; 
 Mon, 14 Dec 2026 04:26:44 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e1:13:cdb2:46cf:e836:5c4f:e2aa])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b70e18sm43474225ad.44.2026.12.14.04.26.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:26:43 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Marcus Hoffmann <buildroot@bubu1.eu>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Mon, 14 Dec 2026 17:56:27 +0530
Message-ID: <20261214122633.2293302-2-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
References: <20261214122633.2293302-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/4] package/tcl: use https for download URL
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switched TCL_SITE from http:// to https://, matching package/tcllib.

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
 package/tcl/tcl.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/tcl/tcl.mk b/package/tcl/tcl.mk
index bb85f57c13..43f9f7f8d4 100644
--- a/package/tcl/tcl.mk
+++ b/package/tcl/tcl.mk
@@ -7,7 +7,7 @@
 TCL_VERSION_MAJOR = 9.0
 TCL_VERSION = $(TCL_VERSION_MAJOR).3
 TCL_SOURCE = tcl$(TCL_VERSION)-src.tar.gz
-TCL_SITE = http://downloads.sourceforge.net/project/tcl/Tcl/$(TCL_VERSION)
+TCL_SITE = https://downloads.sourceforge.net/project/tcl/Tcl/$(TCL_VERSION)
 TCL_LICENSE = TCL
 TCL_LICENSE_FILES = license.terms
 TCL_CPE_ID_VENDOR = tcl
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
