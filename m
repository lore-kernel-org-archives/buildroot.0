Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D77606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k1xtUyzP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwjdvMXj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 944EC60887;
	Tue,  1 Dec 2026 02:02:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4iYE3WR4KLkL; Tue,  1 Dec 2026 02:02:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9AE3A60D96
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090556;
	b=HWqr/T+sCSrqwzj+/ObbPhyMosHrbblYJ5enMN3bcPB1DVLU4bT9qOJhbyrX+vfqpSsH
	 aWMYT0J3BXaeX+wpz645rbvh+Mgw/1nFRHOPdHJffdJy+XkONo1PVnWdWOvNxcFyPZjtN
	 PUeBrfhNCOleeTOrqGTe3F6TLllM36f1hYEUkeBFxr6EZ27UlclNrRib/AFNCeX6dw7n7
	 U9D8l9QFArbJppi6zL0q6Xb2J4hsSIMoBkV1vpGyVQpF2bro+FK1+p6bAaKa6iQr4QeiJ
	 XOgX6K60QdWeliCaVIDVoDTfQoccq8yhUvc5ucIttIGP1la21rVWlTbf9gfHHA5Kqfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090556;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xOZpdPWZrtSTEUpWJ7VIclEAGA7MaVDu6QKWvttutLo=;
	b=ThiJXW8C04KpiH4If39/GwlAH1kNkb+wGDJiu8G6Jt5CyzPuZ1y4Qdc2bsQYptXm5MMK
	 Snxxcb7MYgCbUXMKtlGueM7wJW/9VLcM5rXAJNfcQVhLsgd+p+bg0W2TEtqhMC3xY0Nbm
	 5dTYJAJA7v5CDdUaiKyjNkP9ZMiZV18NUxSNU7TIU7HqnyelwNk6yqN+DzlrZR+2/fcZR
	 XlLkYkcOWhmDvAVDj+paRhyM2OPVu70m5QU+DvAqOD1gIuCTnvl5x6B+LhQoEXcW7j8yi
	 s944QjFvPVZZF4XRpT2DJTT7Ap3lBI8aQxEYhYDHhgZhAPEuXTUAa2X+yAqozJfk0Xg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090556;
	bh=xOZpdPWZrtSTEUpWJ7VIclEAGA7MaVDu6QKWvttutLo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=k1xtUyzPLgouImE926wiH/a0uy+d9QXxWMYkAKZNtcowVVYD8olTjsNOSRQJOnwRm
	 SvEkaF3YyhboUqKh6MjKSQ5RSPg+HC5dnX/SYJhGLnCYcUslLDwjBSGKtRpdiqg6l9
	 q3wZv6DPk3bu0/OcxBOa7myqtw2TGh3jOg8dywrIA9OPEJu8mQfNf9sBVuNwB7iDrT
	 eTdNhgPK002eGRVL+Io2daj4tKp3z/JUCnYwKggKzM5p0nHv1OjPVDOodIM+kcm0rm
	 iCgA1u6sqhDs4j8gdCH1A+4S4tH35E4R+jUtuwFJQuwTMk3dKS/Y4lSbRnez7tOmGd
	 N0Xbw5K+5Fkfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9AE3A60D96;
	Tue,  1 Dec 2026 02:02:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 23A9CD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 092598100A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BOHelgHu6_Po for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D452080FAA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lwjdvMXj
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D452080FAA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:28 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71ad1db7e31so7552712eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090547; x=1796695347; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SLe2e63VwvI5hQh0VJob2L80fOvUymL8dDBtWQOUgW4=;
 b=lwjdvMXjhMHuUNEA9qt4Q9c8w6yyjXAxX0mD596J7+zRPhCXm4NXUfTX+3Q7hgJsDB
 vxWKI0o/wlRyPP3w5btssPbzX8qMnRqXeQ8P4ydT0VXD8Idg/txctBiL+ayXqekgRSRK
 5duLIxe2ej6w3E1qWVJDQjyi3IzNvgUfcrCAQC3pXqblWEeZQ1FGXMg0whLVXQPu/GKW
 des+r70WU15j9WN7KY6c7x9HsCYZhaVKW+sVYBTC4OiqFwRpGW99bN1wcFqH6TEyTiS+
 IfCKqi8t/dTVRosBOU1nVcULNC3gR0yUwvhqn+1bUwx67dMzgvbGQED/dhSDuKynxEwf
 k3EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090547; x=1796695347;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SLe2e63VwvI5hQh0VJob2L80fOvUymL8dDBtWQOUgW4=;
 b=pxGGjR8pbsKsIzJIvBKAicAsjbCVFa3KCgB2zviu4IYaoD9Wlxd0DBZGan4Hq7dH/s
 Yx+fcq8eJnWu5Ea8wYvfiGDXPFcss9Tt1ORR2uErj7JbFDCL7hjaoPKBd2P2FeOEX6XG
 HwVPaMUvf0mn6LV2X8v6krvmhZlnjkdcAgtHrrVgQ72aAA6iLLUczdReu8HTgdexZSm2
 KFox6xooOViJGJhmNzaKdAMn/6oSPe0WGNHq6jtRmAfEymKZhhRtqJ2292WGjxpGEFGB
 Yr25M1s/xdMe2GMgOUrboIwuj/rouhucRkcfLyTIexjruWZP8kh9mq8PK5O1HQR+2/rf
 fNwg==
X-Gm-Message-State: APuU4Z+ycUTgA6DPj/7PpIwpc8cGMEVXHq96XAecv+kPOPAoWolvGtII
 XTqqR2sjzlO+GMCsOztliNCshcJoYNrk7dLxVX0fc8xfLiP3GjQ6TJqU50Q1EYV1JQs=
X-Gm-Gg: AZFdTZcsW2WVirmSlrTg0dc+yLFUvZYRsOoTiX/LwZCG+GQXtKoyWPG6BoSoq/swUtX
 dx3/oh/8IWYivRmCe3KPEBLvg2vBYhfw8rpb41heUoPadIvcDjKt24Awwyrcq6aSUnzjOxjhBpv
 vgnyrA9wzZDivMaJvqZ8CKsamULQXb8fgG8VXPwPsfpHZ81jAYU+dqkyWpySqUGDDw9gRzpAKhb
 XDfwlb9GwhEzU4yD33nZqnIDURM/grR9P6NMD1jszDZd/KIhoXjUbQY3L/y+MjKk544IPDoLPAz
 2dcty/6XZne9EKciMqqC7T8Pu8J05duzDxnF8By2USrkH0K3aqZowld8w2wtGm6OEiAfbgbBlYa
 t13WWxtXgcSZTMoKKdEzCXiiuQ4aJqaMpWryv0rwy37ZFkuCz9Krb0/pX1hrYwEFA9yXEqLDrts
 ojwDiRyv1ONm+Lw+F6XhF8W8SNMstSHRj91DIGuNd9ZU5QneYb9YPoZRySkY87exCL/xBNDWOgN
 +S/CG16kA0D09SUL7giNrKUuNnNiIedgL1L8h6P/rrfZmCbBqPAGKwPvWM8NJ78AMKA9ixJ/W01
 WPCjR4lOG1jOS27LY+GJMJsRBhKkb2Efy0iOIKMxBXDXD9vQ3VUDGTeRGH6/3uZVtFYX8PxZYzg
 L0CWuGPlZ7fo1o6Ktmeo72nVXQnqDUASxvJETh10uFAZU+FoUe6KszlNggAPqUo31xfsKkTmXXy
 K9rDp9zJi7HzUxcDX5boBvisQQ5p4twcxl4/CEjg5jUm3sSkbDTmMZllhMXvG9/WNhbG/9mzwdb
 +Sr
X-Received: by 2002:a05:6820:80c4:b0:71a:e6c9:574 with SMTP id
 006d021491bc7-71b32721980mr24813024eaf.34.1796090547344; 
 Mon, 30 Nov 2026 18:02:27 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:08 -0700
Message-ID: <20261201020116.1873731-43-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-selenium: bump to version 4.54.0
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
 package/python-selenium/python-selenium.hash | 2 +-
 package/python-selenium/python-selenium.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/python-selenium/python-selenium.hash b/package/python-selenium/python-selenium.hash
index 54a2ad9b1c..70e2f350a8 100644
--- a/package/python-selenium/python-selenium.hash
+++ b/package/python-selenium/python-selenium.hash
@@ -1,4 +1,4 @@
 # Locally calculated after vendoring
-sha256  1e728ef2686db6fc1d1d6c6ae85cb0fc438808acab78033cdb28d1ca01f9a40f  python-selenium-4.52.0-cargo6.tar.gz
+sha256  f52fa61fe6303387fe04410f240c1ecca834e638480adb84e9cb8192748a459a  python-selenium-4.54.0-cargo6.tar.gz
 # Locally computed sha256 checksums
 sha256  307012b4481479a56605420e81db14686a0274d246d06d224c363ee09297d330  LICENSE
diff --git a/package/python-selenium/python-selenium.mk b/package/python-selenium/python-selenium.mk
index 92471a8c01..017396a1a7 100644
--- a/package/python-selenium/python-selenium.mk
+++ b/package/python-selenium/python-selenium.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SELENIUM_VERSION = 4.52.0
+PYTHON_SELENIUM_VERSION = 4.54.0
 PYTHON_SELENIUM_SOURCE_PYPI = selenium-$(PYTHON_SELENIUM_VERSION).tar.gz
-PYTHON_SELENIUM_SITE_PYPI = https://files.pythonhosted.org/packages/96/07/d9a9ca4bbcfaad6e07e8034ccd719ef42032ab25a421fb9171baad4ed734
+PYTHON_SELENIUM_SITE_PYPI = https://files.pythonhosted.org/packages/61/85/0afee315a9a53d7214f2e00d16386874504847a15e8d7de31ea5ed17146f
 PYTHON_SELENIUM_SITE = $(PYTHON_SELENIUM_SITE_PYPI)/$(PYTHON_SELENIUM_SOURCE_PYPI)?buildroot-path=filename
 PYTHON_SELENIUM_SETUP_TYPE = setuptools-rust
 PYTHON_SELENIUM_LICENSE = Apache-2.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
