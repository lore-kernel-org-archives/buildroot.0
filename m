Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA9F606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EjQby0dD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AWbWDAmm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5DCF460B55;
	Fri, 11 Dec 2026 17:11:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TL9mytHKusnE; Fri, 11 Dec 2026 17:11:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 79F1C60B2B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009104;
	b=KwKQwNdhG6dtLkLFzYgQ3suUW/598uo0rVwVdYNY2yROae/cdVKwuUtV3MmluMlN7pJZ
	 z2fpZA+qL8J1+DBrlvMIyaIKCqbFNYBAlmcxEY8jRIirrP5AcJOeuqMX9tIV4XN4ciAM4
	 hLyUrfBa/PdNPK+QCUxPHDGyuzrpZBVSGURDcMOC9cYmfeNICJdaRH+2GtvbN/hLcyWLY
	 1SPuXbZpCXUhX8ZH/ofCPWrD0Esd0HJmGtKvZAMrQkpNw0uBPGR1UF9o7xIDIwSySXsCR
	 bEIG1puxKVQayV6QqJ5nnrVnmrtRLECBkyGkTzplOoXThd4MWO8O3tV4MO2c5JtgAHg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UMKYQ0dl1Rt2Eb3AZJNbH0TkYT98UaablfHhMpipWhg=;
	b=R0Ig4BSO8LGh0GKFeRkYDAh/giG0oUBCcJIjQiuzn4l4BXoKqxRkeckMwo8sP2Ykz6sA
	 qT25G4BzFEyjvyvJnDG/ubSzcZZbW8uQsD+24X/w2fA8k9Y7dNQwd/Owj3KZTnjO0B5Ka
	 uqeDbBUujlngip4bf72S1edku93SBI/z7wB2FAiUgDSC8mfH/I+l1aBgkMt4qPEv3Np17
	 J0I4hm8G/cCynpLutX/SE6K4kOP8xRDRC3DywqV8Glw0334FC3Jye6HoMqGPpfUg5Kjw2
	 8Sih0Anf6TozkKVf/08d2FoFzCQaw3DCYSZJMLGCSSVBQ9s/fBoQEhgWpwQT87Hv3ww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009104;
	bh=UMKYQ0dl1Rt2Eb3AZJNbH0TkYT98UaablfHhMpipWhg=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=EjQby0dDHjI1kyiS+viUzpoo3j7do/Aok0MAmal4Bpf9MsQup2PooTMUcl+68+ixe
	 YkVOm+Uj/ywvVofpPfyjAY1OufowVsJ0dHTTKwhbcxZYyamVBUqh7sN18MKFFSZyHq
	 wqeP9xj4pnvwuPVAo+v34+fkdQA2LEQfAk2NBNoWM+p9fLPG/YZFsok/n7/rwLFoDI
	 gqmAZ/2vanpTSSiufOn72ahG9vOAH4TLrQOZhKk97UvfuJICu11RnW+WBNRvxwwJbN
	 ozEwL9m7qgj+MwX58EEfz0ZaGgdvMiW7C0q98HsjaDaCxR/Ohh3zfu5iJzM90emwRQ
	 zSXCxF4MtadTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 79F1C60B2B;
	Fri, 11 Dec 2026 17:11:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3898E364
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2A6A4400F2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wMmo2X14KDVq for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:11:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 481DD4007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AWbWDAmm
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 481DD4007C
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-71bf012f440so708662eaf.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797009100; x=1797613900; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OkF5FrCg9FsiftnTAOuhVun5rN8Rjn7xUhycMujqEuM=;
 b=AWbWDAmmXfIRyKpyGlB0tbq8R0X370qYTmclyWgII9nlHttPeR4kGMISYU8mND2+CP
 WAZZ65FTiT/sWojWDWvYRs3KWVHsAy3mHPDg/NvIbkUpw6x98UWfw6T7NfQiBqo4WvLU
 SeEj6IxLnB9P+ZMldFvNAQkxkDWYVxo9+R2N2Ov7jiYY4EBEJVi6IsBLDWwKz8txCV0c
 5n9u6n95W4jjns5rIJ50NhRGf6wsF9Yd8IpxcOvAyhsEolq93bb71zJV13tbt4D1U9sw
 XvWeQrg5w39ZJZV9Zhw3+GSBwZJw5ahK5dXOpuZAPDqV3UD4MBYImI52IUWsOJtPj01t
 7ZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009100; x=1797613900;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OkF5FrCg9FsiftnTAOuhVun5rN8Rjn7xUhycMujqEuM=;
 b=Nb/xE4Gykco9nZfmdovP/nNZ2zwmZm7gk/vE60mXiBuq3PJSk9E88RgoTxAXeKmeU9
 rVyfsSmhFDxciFF0Jh2DTYpXITx+c+ED8Jg5V91U979SBkgIVDs2euFOeTQ/Gvg4jJcT
 9qt5SBeEDD8IUBFMEsW1hTp6krxMneStWPQZy1vbm0XGkB3zQy0wju8EIijdL6j4NZhy
 xI4mcfYj8lupdrCaWvk/KceYwSB2mdpTQ+5w1HFerTOESCGa/mD/3jC7fuff1vY7ahfS
 N4LyY/mPqEncJGFJVfZ10wl4h7y/MZBSK3bc5LgYUhNiB+crTMIda0rFhBZIkzHRpgZ2
 AokA==
X-Gm-Message-State: APuU4Z8LqHZLWDijLL3YQzp7A8K8yYk9kW3dyFDNtUq+qvO7McYMhcyJ
 eGWSxyEBa37oI7Gm2J88BB2iOjPM0/TdbvrJpxG+tShSJyQaQhpsr15Ipb2FFWkqWPg=
X-Gm-Gg: AZFdTZejI0ZxtU6U4AhTmwsYVQBulZFpGkeC7FWdS/QXF6Om53zoPIZGDyND46KrjYu
 OjSGhqbocLOukHqih30ZkMmKAxrKoZGnAjIMhbgFHf+r5quCO8OBKOKPzp7fELvXMQ6FirPfz4v
 CeNQhYQ6lTqtSZI8hphV4ChVDBeq/1Yczufq7lBWqaZFoiyfdjpPwxQMH05yXxl2BM4SyLkXcie
 lYfW7WzeddOqiyaBhzpJV1oa8IYNzearh5UQL+FJDf6YLik3SjJXQDAr3v3U3FO8JZTchEYkPnA
 7FLyhsrlkiJSxBHqEQTnIIikjTLZtG6OBCIHmFsJlTV5Lsndlv3IlTGKaQFZRDGqPJgUK+7amKX
 Y5xISxUpizFkYzHryFYWywa6d1iEjtKeiNnQQGOgQYjPxzG3aL4zPDO2EhOqJHlIay/xZuGHF6a
 cFVj+pLrRTRDjUuLg76vQT7m42SQqsTFBoHTm7aoKEoxtN9iViBrgIorpKuhS1b+1NsC3XO6voQ
 cQWmYIKSMkxn3vYTP58dBqeO2CKQ0CZr6hfh39hMivTgonakopwSoavcRZqMSxhs340o2nJ36an
 wDvqmOCv10x0cMQXBi4BZYN/QqWsyW+t12wyMg6F9OeyP+tUpYpUc7lWb+f9I2UKpnUCDRJ1iHA
 vpB2lT/1jRPExjMa5h7mcT/Kh24Ty1XBBH1vkdKBCvY6k+AiwUz0t2YsKel5jrN957XFxt+5PtK
 f2DfjRBa/b8k0fmkAyJ47/swTcGKwwRLjQr82o252SHNafLoz0TSkMboCj6Ecg1T4GywX8Rf8We
 pffh23cY+yqEsEYtPXwyNOs8A==
X-Received: by 2002:a05:6820:998:b0:71a:ef28:e45d with SMTP id
 006d021491bc7-71c4cf94f84mr2535493eaf.59.1797009099762; 
 Fri, 11 Dec 2026 09:11:39 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86460d5778fsm2042827a34.16.2026.12.11.09.11.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:11:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:11:22 -0700
Message-ID: <20261211171130.3630445-6-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-uv-build: bump to version 0.13.14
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,TVD_SPACE_RATIO,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the MIT license hash for the upstream copyright notice change:
https://github.com/astral-sh/uv/commit/5e89d263339f0f428e0c704d670092c9d10f07a2

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-uv-build/python-uv-build.hash | 4 ++--
 package/python-uv-build/python-uv-build.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-uv-build/python-uv-build.hash b/package/python-uv-build/python-uv-build.hash
index 1ee17a8ff4..ec7d54e522 100644
--- a/package/python-uv-build/python-uv-build.hash
+++ b/package/python-uv-build/python-uv-build.hash
@@ -1,5 +1,5 @@
 # Locally calculated after vendoring
-sha256  cf633c283c8035b0dfa7a63fe0fc76f6a5fceb76b8804ebc35b00016c73fcc1e  python-uv-build-0.13.10-cargo6.tar.gz
+sha256  5e4c295aa876a76595a231153a770db0ad84c05ef4f0d9a8a39788593a717706  python-uv-build-0.13.14-cargo6.tar.gz
 # Locally computed sha256 checksums
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE-APACHE
-sha256  860e3d7a86b84e6a7012c7a635fc64df475cebc6cce34dfeb73a5982ec58176c  LICENSE-MIT
+sha256  1cc45f0d9906624c92d834f7890c75f1f6fc6e5216743a8a26cb089dd0ca72b3  LICENSE-MIT
diff --git a/package/python-uv-build/python-uv-build.mk b/package/python-uv-build/python-uv-build.mk
index 606323e9b1..f52523197d 100644
--- a/package/python-uv-build/python-uv-build.mk
+++ b/package/python-uv-build/python-uv-build.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_UV_BUILD_VERSION = 0.13.10
+PYTHON_UV_BUILD_VERSION = 0.13.14
 PYTHON_UV_BUILD_SOURCE_PYPI = uv_build-$(PYTHON_UV_BUILD_VERSION).tar.gz
-PYTHON_UV_BUILD_SITE_PYPI = https://files.pythonhosted.org/packages/11/a6/4912aca84a5d778d2c5e24d5416ffab0d7ab51dd6b86b0cd8be7fc417de4
+PYTHON_UV_BUILD_SITE_PYPI = https://files.pythonhosted.org/packages/d4/62/26c9365a1af505620dcef94a6efd923a7fbb00f9e9af502d9cfb42f6d676
 PYTHON_UV_BUILD_SITE = $(PYTHON_UV_BUILD_SITE_PYPI)/$(PYTHON_UV_BUILD_SOURCE_PYPI)?buildroot-path=filename
 PYTHON_UV_BUILD_SETUP_TYPE = maturin
 PYTHON_UV_BUILD_LICENSE = MIT or Apache-2.0
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
