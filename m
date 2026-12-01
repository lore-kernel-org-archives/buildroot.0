Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4364A606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EE7t2jtK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IiIX8xlt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E75080F6C;
	Tue,  1 Dec 2026 00:20:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qUNOHpmViZRE; Tue,  1 Dec 2026 00:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2BC4480F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084454;
	b=Lz0lAKm/ge0mWMT2KD0eNlCbMCo1vCi+Fv0n6bd1YACXuM6f/qfB69dR+L/5I5/aHlfa
	 DHUSZsDocEfvWMlQi8DEp8ZIpgMsKCtJIYNiXMyyla6llzCxi54YcoGTjfrtjy8e8of0i
	 9F7pjKNUL5VH1vD/4+t8tOD0vTov/9dknrnc8uMPT8BbUFeBAWP9UxIYAA/BguEUoZGCp
	 4sOf7zjDvVp1uqNNzxrgjtFg5i+/wXAer4YP0zFsnD6PDOznZhnaZZu5V4p8SGg9NnlsW
	 I16E8x9NpXDhU3TUVhTe16ewaQUyRR3IyIkWFTFgr+QtldXC/Zlep4r7rD4NnbBmg8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084454;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mClcOWkXbU1L26ZO+TeLHTlLEfW1R/VNnjlLF4xc+Co=;
	b=STmJY82dSVz7LrBhnxuJ9IRUhF9pIxNkbYsInYkJdf9ISxEEFckz4RDuoZD/prsZ0Dwu
	 Anp9EjQOArWMcRYW5FI1TR0OdhaZs4w/Nmw4JzRmzYsHkideQBvUDdhnotwAHN1hS2/Zk
	 gUX64CvmGc/hGpNXoHRBRNn19ItYBs2bxNbrFg18jGfo4g4RslGI/7FfdufNhuu5HJAKY
	 b83G+JOtjs7FqujpeO3qrNsExPxdO/7im6Abih5hH+ogNDNZfg6VVcKiv6bYDRdXMx5D+
	 q8ec5mzNXT64qAOWRr6gNwpTqVB1I5k708bm5sfwMeLNrB1ZHwEAk+PuQIa8uzYEt5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084454;
	bh=mClcOWkXbU1L26ZO+TeLHTlLEfW1R/VNnjlLF4xc+Co=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=EE7t2jtKn8wxIJL/V2dEbdOwX70tEi2kjV8y6jpSgNrhdBlQKO3fSp4jinmy1IWs/
	 T8w+wlQ9MLTicvhKoJsEqAW61rOoE4wpQZ0YSpTJ2lxGnQ25U2i/1iEZOCJ992+M2t
	 xTOnPeXNzeqL/XVcjVV9GoACSw0ZHWCs0Gx0/8FAQExXhroNgPJSm0KoWILJ+RCcRN
	 5tzmYeFg/f1bUrNY4Dpal6gJJz64dvozL/Lj0ydf4hdvhc+yvDxCtSmClZGMMLb5NB
	 oeh0m17Dx9ZV7m9uX0UyHnhEu8dLXJHAOjptOSqVM2koMKh4K8LeVu5gNEuCBdtrwg
	 +LoRqmEOIoN8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BC4480F7D;
	Tue,  1 Dec 2026 00:20:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62B60D41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 48C68607E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ayEbt29hm28g for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2A539607E3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IiIX8xlt
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2A539607E3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:49 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-70b875f6f1fso8888325eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084449; x=1796689249; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lAwA9Lv62GgicMM4uqgqJxO01gn+HF+BL65O0HAyOoY=;
 b=IiIX8xltTvsQll3mNeL5MsQCR1HJBlhWIuUyV7TGSyZoGOsE18sd8LdrP8Jmka1iEa
 i+csCBKtbJhWZEafJBwxzVE2A3qjfIS1oRZeiMKxSGI+PF25TEukBThQVlUOW6ocDweD
 s9Dc8H9M6gnjP8JG4jfgCLaHEKUOudH5wKWiZuKwgGhEPCnci8C4b4RVKZWxnjsHbkrn
 0ULcwgQ3ZmyR002ygj/xIsxxYwFbBXBRZG34AkPBAucnGZn3bXbtjprthiETcIIEDUIp
 RodybL1VD009jM3O/oFyUohXw3o+ehwtth4WWgEb4KVQI7s8/uviy2AS5JvxO52FqJag
 n7Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084449; x=1796689249;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lAwA9Lv62GgicMM4uqgqJxO01gn+HF+BL65O0HAyOoY=;
 b=LqndVZxIZcgktr5C+eBzWvFiMK8xJb71QwJh8inqvIUC+6uTEayNsK/f2F1O1z4EWh
 9Fm0quh4g2RVQLv91K9Lpn2cq/AituPYg+lkOgt/41GPT58liW4MJKICI9JT6Ok7gdw7
 bcGUbkRJ2QVfYT7rjE1FdL5aO36RMqpGBzyLNZT/ztaS6XwBfCD9azHu4aTkK5UVIy7x
 IGUThg9D4QBYCUCLFQ4fN6Mo2I+l79b4SQdbrjlU9tZjFwNgFWU98SBfXPob15Xkw0BL
 5eaM4HiZBbLFLEslE8b/nE+W6+qfS4s8hjkZm/FiFnJeQMhvZU02hZaj54mWEfYifNRd
 FJiA==
X-Gm-Message-State: APuU4Z+diuhM5ir8Ok1NlQK45DxI7gcDjusPypVRGFGrqfqxGfmgY2LF
 MoOqz9KUn25/om+3ayNCXdpsvCpT3t+Nr/zmp/h28HzDZn8vSwdlNASmTTWa5469
X-Gm-Gg: AZFdTZfKHZLrgomze9VPSVJID+MVCUq4UakGTJ4vryRV+rS3tu1WVDPGhAgFXYoKZYS
 YbzaqBr3JqexG17yUJlvyVUH09l9n3EeZfKT9luINZ2pL8d9NMGITsI63OnLo/4iTu/hYmqKrc3
 14h1UqCJSh1Nb64F9/3jBO/vETNfWKd9EzDDHNRM9TOXFLk9604CBCj9qN+eoGu5s4qX/HRDPQK
 6sZVw5eBtPZ+vO4I6hWMA1APoZIBlPt0tgZ0cwdJDDRubnq0Q8t2FI4NvbmNPyzDvEXWZn3JSfh
 OF6ZQi8akBm8Yzp9GqgIlwMCkrHCCRpCeZm6w77NoHvSY3IryHdRit8Ll9Pl6sDhqaPF0fHXPKu
 iy5W1sJ7vAPciH5JvPP4tWtVgB3DaNUXiXxg1xr+0zvoRFky9pbZPuL7wHTSOKdGkBevpGEmFBd
 SkBdZKDNUZ6AmpPzcYAYiQfR6PE8iLHSaIlVCnDtFJd5nQdBsd9AZJK64x0tGmTKoY4IIAlYxFT
 I4IVCeoMpodncGooTY4I/tsAPbyj93rSKlPk2t3SWdH/0QvaVcjz53k3C4M1cWeHQkAhEneFSVc
 PqyWG82ajmD/OMcj5vH0gyNS6g+ZDL8WJSm7llsYQgm25AuOuCmSyPuntxGZcpVgMpEvBa7tuhV
 1wyKq/NzJ0JEJbriEJBIXqk1b5ZFPDQ/8h+R1TQJBdsvg06FLlhvq14TLv1n2GZ6OPQsDT6JxNU
 lkzlRPHjfEKrnCjvBVnhF5i+nA+levd2GMOwDEr/SvsQ0jj3xmYvsnKkyIWwdL4NWJTVJe+hiZq
 V+4
X-Received: by 2002:a05:6820:f00c:b0:71b:845a:3357 with SMTP id
 006d021491bc7-71b845a3d53mr13964832eaf.39.1796084448971; 
 Mon, 30 Nov 2026 16:20:48 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:09 -0700
Message-ID: <20261201002025.1461003-13-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-typeguard: bump to version 4.6.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-typeguard/python-typeguard.hash | 4 ++--
 package/python-typeguard/python-typeguard.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-typeguard/python-typeguard.hash b/package/python-typeguard/python-typeguard.hash
index 8301b99b9b..c917a46fd2 100644
--- a/package/python-typeguard/python-typeguard.hash
+++ b/package/python-typeguard/python-typeguard.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/typeguard/json
-md5  97f7a6d47ec36c36217889b2a57a0e0f  typeguard-4.6.0.tar.gz
-sha256  e7414f09111317de3e335de92cd397c5c0ca00b1cc1676de12e1d444a79b3f21  typeguard-4.6.0.tar.gz
+md5  59602429b406fa68f4827dfbfbdc0036  typeguard-4.6.1.tar.gz
+sha256  d94fd3552c5feb6bada6e8bb1167d9916c08d7442141aeb041b847ba9bd1afb1  typeguard-4.6.1.tar.gz
 # Locally computed sha256 checksums
 sha256  6163f7987dfb38d6bc320ce2b70b2f02b862bc41126516d552ef1cd43247e758  LICENSE
diff --git a/package/python-typeguard/python-typeguard.mk b/package/python-typeguard/python-typeguard.mk
index 8a543eee68..05a2d51506 100644
--- a/package/python-typeguard/python-typeguard.mk
+++ b/package/python-typeguard/python-typeguard.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TYPEGUARD_VERSION = 4.6.0
+PYTHON_TYPEGUARD_VERSION = 4.6.1
 PYTHON_TYPEGUARD_SOURCE = typeguard-$(PYTHON_TYPEGUARD_VERSION).tar.gz
-PYTHON_TYPEGUARD_SITE = https://files.pythonhosted.org/packages/b4/de/4420db493fa8fc0856d5e5c1b159c63a323d2de2317babe36b01568928e8
+PYTHON_TYPEGUARD_SITE = https://files.pythonhosted.org/packages/67/2e/ff27b371f3262048aa7b2a391f655a333e75a7774a920d5fc9e257a47991
 PYTHON_TYPEGUARD_SETUP_TYPE = setuptools
 PYTHON_TYPEGUARD_LICENSE = MIT
 PYTHON_TYPEGUARD_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
