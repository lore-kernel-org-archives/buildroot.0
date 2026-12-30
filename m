Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2F1606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Xo2D92G4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CE4C808AE;
	Wed, 30 Dec 2026 09:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cjUpR_no6ClF; Wed, 30 Dec 2026 09:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 29DB18083D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798623076;
	b=PzwFINHELV/+itc1v/m3TkKZnZstKnTIk+BtMD/jljBWSKoG1/cnYwLu1fL93YQEt+Zt
	 i/mv07mZBVwmzvNlx8dPYShSLqWeevNMdlMNRN0tX2MxlnMzp7scyKJKWu7cLCIeQDuAZ
	 DV1WfpmpuASi+leK0+qSECaCWpm730IU3hSt2Tybp+qfs7J/LubTI/lPfJfc+iCGRrol/
	 JLvSFCwgafSQ7bibZPJdeWlmedqYl5Po2IV82XRHRj9FTFBl0QilRpvcUr+6cIAki6w0z
	 Bjijrm4e5C/QAowiqmCYKPQJ7LBXQba+pJfvIOR3MnD/HxeQ+ctP3vlE8g1berT5wfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798623076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=eVpTxov6AQkU2ogamC5KRR2UG9dmbOGqN5T6KLvHK+E=;
	b=AuwZBU28GcoCiiBl9d4+98Zw2WwqdKH9gwLsY2z4KtmZO/+74KvKdzuSnrQpTBe5pSC7
	 01fnrMZ1/J4FUBNRsIJT2f3p7ufHhmDFTmdhWwKpMpwkLid+6OHJelmJD5rjywIL2z2iX
	 ylhLO8Aa5ZaFm4CuweBgkmbjONc+HYqfs55486WpdqZLhQl1dVBUhsytT22Phz8A1sIJf
	 ctf/QfJZyQmIRcY5630dWKktOdI/Ym0qdQMSgmippLy6ZmGonqCJuGsheFDPb7wDCs1Si
	 fRjRvriJCwb/dIMlI430kXfeeaQlRkMTv4SPAJgFwl+ebvWJK7M3lf1jowVU9paeqBg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798623076;
	bh=eVpTxov6AQkU2ogamC5KRR2UG9dmbOGqN5T6KLvHK+E=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=Xo2D92G4u5hqQKcaOSPWItJNOz+D6gh3QogZJuBAY59mvJseqSrDTyy0UFSt8NJOe
	 OH7nvudHmqnT2mhysCzLr78t/8UmZ+oAkYrZJs9AOc76qszKNqtR7qUIB5U8Bs0PLg
	 Vs79V/dI6Z86CQQY9DEHKXMG31YXMDxg7PrGqQhyTVkxvyo/wNCmJJgcBTgRed2T8a
	 0qWN5YSEjoTDeOIbFDeztCwtyqQ+8/RFogsDNGNUu4YCPXizp3Ppp+8wtm9HKtX6ZP
	 DgJQxCp6IIA8xprALggTzxAyw4x18KLvVKkohWNtTIjp8n0ybKWBCL7TM8BOsNnFN6
	 ofTJuuYXIdysw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29DB18083D;
	Wed, 30 Dec 2026 09:31:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B2323D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:31:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 01A67606A3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9UGD1EGP-DJg for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2DF056068F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2DF056068F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:31:11 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c567aacc198so1013464366b.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:31:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798623070; x=1799227870;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iob5v5CEcIfzIFXFtdLvmD4uucNxTLyM5kc+swgeauQ=;
 b=dAlIxioRPCG78RWtdZZO6wmbVV7VenuXpR7+PAOL0kSDRZFXzD/XKw/y20ImZPRO+v
 t8shBO0PEEn3vmq1gYFvHVwFHf1ZKDf/UfUfeffici9mvZ2cikSj5x4F1JarE0iWBiIg
 dBLkb8l5HR0SuMXMMqrWBQiBjz2l2cshVB/7muy7HcNOdLxllXrGpDHxmdy88iHIy7mk
 sfQ+FY22x6bPG/LLjwtrQhHg6monfeyH+x3BaoOljtihDAe3tqrIybx8ivM0TaTd96sI
 vSORQ1C1WQkkYzo0LI+HCPFhTPFWm/zkGZhkokntl8c9ZHOKsF8pdDwKcAXKxS+LSJ8+
 FN+g==
X-Gm-Message-State: AB4q+uFzKo/EJpSsZZah1we7dAbzpijAOpdcMdCvxk3Xp0pvOmder5nr
 N4J2ZyUzbPijm13ukRQN3eVPCHUmTeZzhFXmq7+LW06FICdnBDCC1oCNI/CWHw==
X-Gm-Gg: AZFdTZdac0185wQf8S8HsFBNQ/1N/FAeLhwZ8J/ukGxZCQS7TYIBK3PR918HAfe+tgr
 kKphhn4qmF/JK6h1jFAAQMEMmxOCxkaP+giZ6uftnvIZZFo4KfBhjp4mjgds2m8lQTXTTvHWEAE
 vO/di8XXTn3/nEYv0kGQW5HEsd2ysSNNYS/j6vnPhQ9uVOv94upDerUCo+kW+FXXFMsDSbbQNA1
 lv9hTgEdDghZixNE77tGEwCJI3ImYOvRVm46aA7xFhyztlf5PlTgMh7bsfVmYmPZBDQyirkM6pR
 D5VoU9EFC1zO9Ybukh+3vRAtVzmZum5MFnHkEGBj4PNJi0Xl1JxPLR911PAEoeJhRDVvMnN0kmn
 eGb0gtvF/Y3+pANU5qYwYG4XqX+444ZEl6jaRjos6zT2vbtOZKoOvWMi2g0Vn4ghI9KI0B6B9Eq
 MEmUFngQ0aqfck0OUqiyAPpBmmfYuspSMdBWW8bwsbmMQpicNH5mUv3IarpH695l5XgiOsPkVwP
 V0lN70qnrWaOW2xXmYXWJtGohmbh/0OHA3UZEKPMIosTCs5CQEe8POA27DUAPWptP04XsI27XQ0
 joEOB2USWjdY3IOeoU2CLrokCyM8rSrsuS/wTbOGlu9RO3Zb9KaaSfxdW1hbEyx+m/8OlruLB/y
 5pCB5jEAm71tPncSLpv1BK4/q388Ffw==
X-Received: by 2002:a05:6938:e08b:20b0:c55:5de2:9e3f with SMTP id
 a640c23a62f3a-c5a7e230c8emr158133966b.17.1798623069438; 
 Wed, 30 Dec 2026 01:31:09 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5ca76bsm953588966b.19.2026.12.30.01.31.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 01:31:08 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 10:31:08 +0100
Message-Id: <20261230093108.2377945-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-dialog3: fix SyntaxWarning for
 invalid escape sequence
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport the upstream fix for the invalid "\s" escape sequence in a
docstring, which Python >= 3.12 reports when byte-compiling dialog.py.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...valid-escape-sequence-s-in-docstring.patch | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch

diff --git a/package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch b/package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch
new file mode 100644
index 0000000000..c8a89dbe63
--- /dev/null
+++ b/package/python-dialog3/0001-Fix-invalid-escape-sequence-s-in-docstring.patch
@@ -0,0 +1,30 @@
+From 40783020d5f0c73a4a14a751c0886f552a308bd2 Mon Sep 17 00:00:00 2001
+From: Florent Rougon <f.rougon@frougon.net>
+Date: Sat, 29 Nov 2025 14:23:13 +0100
+Subject: [PATCH] Fix invalid escape sequence \s in docstring
+
+Thanks to virlos for the report.
+Closes: <https://github.com/frougon/pythondialog/issues/15>.
+
+Upstream: https://sourceforge.net/p/pythondialog/code/ci/d982d2d6563e29bd32063491242718e90d8403f5/
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ dialog.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/dialog.py b/dialog.py
+index bc340c4..7ac009e 100644
+--- a/dialog.py
++++ b/dialog.py
+@@ -3676,7 +3676,7 @@ by :program:`dialog`.
+         Display nodes organized in a tree structure. Each node has a
+         *tag*, an *item* text, a selected *status*, and a *depth* in
+         the tree. Only the *item* texts are displayed in the widget;
+-        *tag*\s are only used for the return value. Only one node can
++        *tag*\\ s are only used for the return value. Only one node can
+         be selected at a given time, as for the :meth:`radiolist`
+         widget.
+ 
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
