Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AE1606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nxtL18FO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDBEnu0Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E12F780EBE;
	Tue,  1 Dec 2026 02:39:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fx37X74Z1_Td; Tue,  1 Dec 2026 02:39:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 93D1080FA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092756;
	b=K0fBmfbAd4FCmzPct+ecG1Dr9rZozHQii1tfJEcFz6GnP574wUkELtsrVpd3CmRc9d2Y
	 QPsQbifRj1dkyEquLKXYELYWrj4d48GEuL+2+p9+8OFryW9AXjYra4jYEQpmifsBHs/xs
	 BAowpUH9MAiQlaSJpO3FY8Va90o0eM+P+FnWdGbGxhjxGDwj8pMQZwscxPUu8JRxTfAp4
	 4iBWecsQPWlr3NRcPVpKZ610ueHJrTGprWlBB/MIkWQe7OaQufFNmxKM9HG8WC+JAwEbp
	 8zt0dMX3fvLGBIKQxB9tHFR2rw5pIzfVEbh/5rWvqvuCYPQc/x5LJfB9AiDiRqpul1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ELK6eDSNh6MwdH/1SZ9TGmwd5PRCgzns2xLYtJbeoKM=;
	b=Sr6zGBvC+fVbdhJxGsChgt9hsxmIDWzyFcM0jPljV+LAXplccpSlRppb6f+QiuEARzwS
	 +Bv8yULZ4fXIQG7FTABYq//+Lj+RaPvJs90htvcvpbUeQXg6knAMgGUPbkmoYFmlRN9Cu
	 5m3QToOfk+Lx9+yY63v6zLOcPS9q8qDO3MaWueICqwaqAYRVz3eQHfkC9aKUfNpYtwVxB
	 EFVwASmg5yHMiWLFqV3aAU4gEanY9GiARS7hXRiv+lhrpsvLokRArAYvu7I/dOJYL7yFr
	 SzgYzOlH5z/izmQuSTR/87BCnm+Lt276SPF8O/GbwfczXR5oF9U6YKi/VKx9B57qQ7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092756;
	bh=ELK6eDSNh6MwdH/1SZ9TGmwd5PRCgzns2xLYtJbeoKM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=nxtL18FOD9AzcTqDw0M8VA6cvDkkQNLCCOboy+Ko+CNODDpQSnjFFmGjDjNf//Lbl
	 38v09K9Pb+wrcZl46f4vudqV0VqFfjlgl/rNs92Xl2JEft8wMTA7OBdcbs2GorJCUE
	 +Xg7hmofh2W90s8AX1ETCqR4Yfxhq6eKjIxjCirxrODvWvlXW2jKdc6cF6X6xLokzV
	 vV8jxTUnsRnTOdklUp0paOw7YP9SMCy+LQlY6WDGKOUeWOrq7uChOV3FObW5PBDqqv
	 Ht1SU/9Qmtl4oeWPJA/4aG4J1We4Dhpp0T6HHhLQTIOJyb9CJJYMniBFCXcJqQNuKI
	 ctGfHgVFD5YxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93D1080FA4;
	Tue,  1 Dec 2026 02:39:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B54F9325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9B3584071D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HtOqv_LQDUap for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:39:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9EBF84070F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tDBEnu0Q
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9EBF84070F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:13 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-8470d7d430fso5542923a34.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092752; x=1796697552; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GgPYtsWWueLlNyYLVxpvyC4fJI72I7rd6Jbb+iYliz4=;
 b=tDBEnu0Q46qqDwYNS3SzXnhCtvLjaUdBLL4C83e0MpR2+0i+FLWzdctV0UMHxqmOC3
 9yv6i6v+InHvIYFNijl1/07fX6UIG8XSuzbeKE7oGqfgWB9d03NF+swmzdCVLs+QyD7W
 nlqA8ooXi9jbGqmvw1dTxnWQFHDDmNEo1yT8P1df011zSI7ldkhAcefR2B3FMCgYIdmj
 P0wc/Q5S5wkeA99RDVLyEaafByQhH2ogLL0bPVTCkMq6AsVI2v+7aoH3Bo0cYk6VyhBp
 kht7Nj9tZtip15GUM0uMaPoWv4zaLdZF2c8FHPDfomurNVOO3NAa5BQPbRZ6BVPwDppm
 MSvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092752; x=1796697552;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GgPYtsWWueLlNyYLVxpvyC4fJI72I7rd6Jbb+iYliz4=;
 b=FnLcaqWdD4xBehFJu8f1etKV40PCJ6nG5HO4CVQex6MnB6K3aFBkkow0IBMWT91Brf
 GbtG736P/bgdjHv9xh+aOAKtgsrm8IsxPagaeqclgclLLy4aVBlGsLZzvlbDrRL7KdnV
 A64gUpGztJdFTTDW3J3smYuWfkuuLAkzP3LSU9Yl1ZEVGdchCkgrOh4tAx3FEs1VjyQW
 dMF3V7JCcDIAWvd9UT95/pM4+QHcYdfk9t/clrO0JvJtUmhlb0ri6VeQ/z6eiN2XZm6Z
 GiMDQRdyC2zTWi35HhTDo34TtZSzulksKtCAUTxanguGpG24C8NvEzj53PCg7d/AX9Zb
 Rs7A==
X-Gm-Message-State: APuU4Z9/won3oIfWAgapYu5ylbg4YREr4O9uud+dW06HRTanotLUjx8p
 afAMt1enBdlLvBQoChMzpoAzadkT5VdSS8iHxBEIWmbfJDPywQlZCHHvf0xVFgNBCFI=
X-Gm-Gg: AZFdTZfqes8tKKeiiJ/SyIWPZwCyug5d/RZfFRhUIX0HKC6GJP/u9PmJOqsi3Jrdzj9
 tndYVJl4Cbw5Lju95AB9M8Gm+m7cDIQUh4XuEL2KrBfilHwDX1HRIzQeCEq3YYFCBeLQKxzoCA3
 TnyqoXF7gBEH/8PSg40dBn1heJl05BqxnPLyIo4+vsgRXmY5BZdAXAJGSWnDnBfCpc4Dzj/QVT/
 v7RGhmMHC9TJsMSmd6k259kpOODpU8RVKa240aD/rD6xTN3VuX8OMyIwIIKi8I6Q4BdE8ceqTqN
 8nAV6ZTsPuTZnjmNlp1fvLBAFoLMWkAp5OlvDImeLIY6HNGWwU7KdbTCVQooxr0qJm3iq219k+1
 t1lj0XliFgvZm0rbviH2bswoiG1W/Ai8tJiIZxcNlvXf08k/DnH4G8J/CV4Nd9go2nDQmPPUqpn
 IHNr9oL+Vb2+B9EI2Ftn2lAz+GKkYBygqujru+Z3xst5YgYEG4IkmJDCsMkRb3UX9HI8iudmS82
 Laq0dHl7EgsaQ9kwvwbCMO3CEcltdFgBwF23sbprA60aJQtZRF3cM5f4Z0E6P6GwybXzQuNoVcn
 J9SnI5CsXdytJezP9WmO0QmcFHOadLsFvfKYW3nvV+q+LTsSRgv3TYa8wC7JKBqsKZgYno0DMmI
 WVPG6CrDtKGV3AUOuEFDen//nndQ2gzwKwXoSU4i4r0LjfEQ6QCROxUf0fFOVxJKGt5YHbjwtA6
 EAUgB6f5jO+O/ayw/LFhgivGSe+K0/XeXofd/4egNBNTFdesdDnmTQtJYW2G0XbM1mtPp6SgK9M
 5I=
X-Received: by 2002:a05:6808:1a0b:b0:572:ab7c:3920 with SMTP id
 5614622812f47-57a0a913384mr35454634b6e.27.1796092752452; 
 Mon, 30 Nov 2026 18:39:12 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a35e5ab03sm26230282b6e.16.2026.11.30.18.39.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:39:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:39:08 -0700
Message-ID: <20261201023908.1875763-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201023908.1875763-1-james.hilliard1@gmail.com>
References: <20261201023908.1875763-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-pyicu: bump to version 2.17
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bernd Kuhls <bernd@kuhls.net>, James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pyicu/python-pyicu.hash | 4 ++--
 package/python-pyicu/python-pyicu.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pyicu/python-pyicu.hash b/package/python-pyicu/python-pyicu.hash
index 3483408051..1d519dca4a 100644
--- a/package/python-pyicu/python-pyicu.hash
+++ b/package/python-pyicu/python-pyicu.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pyicu/json
-md5  a554ecf2b79134b0324fe82e29017c34  pyicu-2.16.2.tar.gz
-sha256  006d51e24b5ec76df6ec2130f3dde269c51db8b8cfebb7d45a427dde0d10aa52  pyicu-2.16.2.tar.gz
+md5  0c05aa9af0923de2f62bcb26ecce1c5b  pyicu-2.17.tar.gz
+sha256  6138b95ac9592fa3983bf489e0c625e8fcfffd0c562a36a08269cecc4ffb48be  pyicu-2.17.tar.gz
 # Locally computed sha256 checksums
 sha256  00da5bf22f2386c4f6f07c734490e9b818c4dcf70e6ca49f594e9cec636b9c40  LICENSE
diff --git a/package/python-pyicu/python-pyicu.mk b/package/python-pyicu/python-pyicu.mk
index c26621c846..324549314f 100644
--- a/package/python-pyicu/python-pyicu.mk
+++ b/package/python-pyicu/python-pyicu.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYICU_VERSION = 2.16.2
+PYTHON_PYICU_VERSION = 2.17
 PYTHON_PYICU_SOURCE = pyicu-$(PYTHON_PYICU_VERSION).tar.gz
-PYTHON_PYICU_SITE = https://files.pythonhosted.org/packages/b7/d5/354eb1bf84dcf4ab0bfa46f0620ecf68fe313bb082c26872ceb7a5021f94
+PYTHON_PYICU_SITE = https://files.pythonhosted.org/packages/b0/4e/e9537414644692b556b870716b47e43c54d9b8d314a2a004abca6f7492dd
 PYTHON_PYICU_LICENSE = MIT
 PYTHON_PYICU_LICENSE_FILES = LICENSE
 PYTHON_PYICU_DEPENDENCIES = icu
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
