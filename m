Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CD0606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 11:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aDf9Ebn/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B39F60A6F;
	Fri, 11 Dec 2026 11:19:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNmAGQ0aV3qI; Fri, 11 Dec 2026 11:19:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B194D608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796987948;
	b=Ri/dkFFTVthQHFU32wDQRcYDOvJG+IcaQB+U4M6/7ZVJ/F6nDi0dlBA8SlZU3txumDeZ
	 4UwAyqmZHG7qUS+fktqQisPb6EMh+quwZbGg/iCQ0ch+Oak95AMVKaqqis7UKOQ4IZ9bY
	 ZUc3R/YkQ07+qBKSlasEdLIqNlRxHZ1q3CuG/5Z0t42QXrJ8OV34NOsIOs7nIlZikKHhL
	 Adv49t0K79U9Bq4HahmLkZvEMoeeB3r/2vgqa09WSLaUGpnEx1K3gxPxmI30u0BRYTqwX
	 6KxW6fXSDIwlqNGk4Kg5YftRzfNRrgmX/nNAEMF9GrjNVM4sJSYDYxnze36+aZnuCKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796987948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4B7ZxoBrrZcbYghGHB6Ap6687skNizuenfzEQrISWjo=;
	b=Oig7AjwOVw0bVOPSD1a/bB+azzX6ypT4jpmWJtHvb63icei3IN7FbN6dn/sza9LyvCno
	 6zMuRjP6v4ghmaaAGrkH7HkRHUP8q6W7uLTuXe2zUdJQPtI7O8S8bhq2pmSlrHxpMeqir
	 +7O3MKBaxCYEFVS87MTRphTpaUtL4KcHtuIzLuixvrGGyzpq5YWKHbrfWs1rIvPUPJJ7/
	 2agDXyiukh/jEuA3KEZ3Sm7JQOUSbo73NvSPTv92dJNvPAilOubbbGs+zpYlpG65wUi5u
	 sOC+XXt8154azKFjUpZ/a2kqRrVq1sp+obkoLN8CiEUyGIjaPfnp5eDrCW9h5DfeerQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796987948;
	bh=4B7ZxoBrrZcbYghGHB6Ap6687skNizuenfzEQrISWjo=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=aDf9Ebn/yd948JKNk4ciRXCTW4b37yd+51j29mR508PvHghC0Ak/oNItPYv1C3LAB
	 eiyY7UxECqly0I8bCgQ+6kkyS9taXGq5jqiVrRyHSzGbUhzNXlRTJzhXwfPnrbyTOv
	 g9vjkLCp3R4ozod0AU62blgcSNiiojxsJAFo4l+trnk8w28Um352u7IRxRHHjI6oVU
	 GsC+eEroP4eXulcpNVrAQeuSjLDTNHjpnlliLnA48hzUVxwaJcuvdjBa79Y1NesBYS
	 5fD+ahkEZWs9jxhSsoSMS7P57VnTqbPD7KhEoInfnCuMhsEhrrZ5leCTrkh6cpZDmH
	 KFSFMhIgIh4bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B194D608A8;
	Fri, 11 Dec 2026 11:19:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B28F32FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 11:19:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B017C608A8
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 11:19:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O1xn5099lBkj for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 11:19:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82B6E6081B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 82B6E6081B
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 11:19:05 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6bc91681ccbso851382a12.3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 03:19:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796987943; x=1797592743;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wwS9qBfoODkb48pHl2YrBqAcafE0mEWPscU/YpfcbCQ=;
 b=ANemh/Der07wgp5TBOJwuth5D+srgSXXnC7kQ8P4pO84i6ZSDCui55hTIZgYp/jtXT
 nfPZuMd4XRaSqJuOqFEp7NWH5tjllzJuSflusJLNE7iPibIEmxUY1nSO3dnwyrIJ172l
 /15A3MDpSvilT7Zmy15b00FhkJv+QngprT9dCBNzHhtu/CNrI8CGLCodSoF9jrvGDf50
 +yYWGA2/Tw1Vu0RRJenxCt4iiRo2YiwgMsFM7YmJuI10JXI7jI1YhATP5gBp80bIyQ6B
 wjUEcpeFoGErwZ9O3dauPS9pWVh7O6GbnhBFUN0Qic/J8KCJJSIneHBk0Kb7+lCRj+QY
 L1Lw==
X-Gm-Message-State: AB4q+uGvkwZNmg4KKY1wRKhjzOsgAy6UlYpZHigAtnb6Tcn0rULDIowW
 iJ/ryQrmi/hQywX8lM6ZjhQkwgSJ170PP+J9yL9kHV0LXikeYaQ6DdMsjvt5Vg==
X-Gm-Gg: AZFdTZcDUzd2w68Tx0TnViHM6IsJl5MExG5pDgbeLspHsPLAf5jvZFOVXfi0wkAxAbd
 6J+xpttb5sbVTDy2wzwYPwFN5tT1nlOqIQRknRBf7HpCRjc3GUpl/Jto+CE95XF5afpd58Jq82D
 t4qQSOUEBjH2IG6MXyihVoFSaHXf3CFJvcSLtC6xxAFEo0nuOknrLL22ZJy1Hb0xCeqUnAiW2Hi
 ANbWnSZu/vyxrgmP9g4xk4lHTeYfRgdqU4IaUJugYvjUPE00ieU8dPZ1mgWIu3e+ZOu7UqpKegv
 llyHPS7zlnQaPqtftoi0zkLNzdn6/MJF2ULlGRW/rrUjyysmtdr0jkRf2A35z5HUzSyp6AK007m
 pCRgCmqWaajNazEdAn6yEojR2iL27w+rSYy+n9ciG630jKa8rOLJv6mmNwN47zs+NLaNyKNjgaa
 OVVZzfASNQ3q1VIn4bMUOAneN9S0itUJ6AmSIOOLJWJTWOcMenqXV9T3Phaa1xyRrVuil5IFqu3
 VRVfC5nBgIq+Xb0lj0AI7PAR1PK3SJzY3C6auV82sCezjsH4w7pCMzefQK3lhsxUUYLQ0m6fBpQ
 7UZqoNxBelra4dnofKxKQbW3+3xE049acRdXWEvVgizmkv2MC14QSAfiXEOZUXY4EgJMkC24R59
 hZZcHY5pN4+yl502FYYqW0ac4g7Tivg==
X-Received: by 2002:a05:6402:cccf:b0:6bb:7b26:d01a with SMTP id
 4fb4d7f45d1cf-6c16be098e0mr945582a12.11.1796987942974; 
 Fri, 11 Dec 2026 03:19:02 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c15fda1d33sm659159a12.6.2026.12.11.03.19.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 03:19:02 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 12:19:01 +0100
Message-Id: <20261211111902.856790-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/ndisc6: fix download URL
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When releasing 1.0.9 on 2026-10-04, upstream moved older releases to
an archive/ subdirectory, so downloading 1.0.7 now fails:

HTTP ERROR response 410 Gone [https://www.remlab.net/files/ndisc6/ndisc6-1.0.7.tar.bz2]

Point NDISC6_SITE to the archive directory. The tarball is unchanged
(same sha256), so no hash update is needed. While at it, switch to
https, as http redirects there anyway.

This is not caused by a Buildroot commit, but all maintained branches
(2025.02.x up to 2026.11.x) use the same URL and are affected.

Fixes:
https://autobuild.buildroot.org/results/3a206b9132ad14fbab290a1c8d96772cbaba748a

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/ndisc6/ndisc6.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/ndisc6/ndisc6.mk b/package/ndisc6/ndisc6.mk
index d797b82e65..8d903e73b8 100644
--- a/package/ndisc6/ndisc6.mk
+++ b/package/ndisc6/ndisc6.mk
@@ -6,7 +6,7 @@
 
 NDISC6_VERSION = 1.0.7
 NDISC6_SOURCE = ndisc6-$(NDISC6_VERSION).tar.bz2
-NDISC6_SITE = http://www.remlab.net/files/ndisc6
+NDISC6_SITE = https://www.remlab.net/files/ndisc6/archive
 NDISC6_CONF_ENV = CC="$(TARGET_CC) -std=c11" LIBS=$(TARGET_NLS_LIBS)
 NDISC6_CONF_OPTS = --disable-rpath --disable-suid-install
 NDISC6_LICENSE = GPL-2.0 or GPL-3.0
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
