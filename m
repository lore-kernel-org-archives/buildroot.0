Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6831E606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZYRmBwwJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctFp2i2w
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4491C60E01;
	Tue,  1 Dec 2026 02:03:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7bFDV5OnD2X4; Tue,  1 Dec 2026 02:02:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 16C1060852
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090579;
	b=BwDMiAcUq4QzuAZYwo8JTRh7s7Ojlp1Zu7aP/V1TgcAtNQ2YEFsOBPDUox/LJw23V4yK
	 fcV6rPVJDwuYT4pQn4y9gqQxYf7nT/LLpKiY2TLeiv9t0e+rxYpKuW+9hEzyhKCJ5BK46
	 q4tEpEyzOiyKo7UFQ29LbIqnuY9k99EzRGyeqQOGNGU8mzzcSrPTICDoMl/NdC+N65jHO
	 RlkBxyz885WNcMOCXl67Mj4MR1Gk1DdvimBHrHtXTcwbh0ost8HOrW13DIZrOViF0rDd9
	 jOX2CJDuzjcqyKmuRhBryiwkLSgshjZbE8IRjYCykjRJrOWGyDY9Rqd1InqwKQHaxoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HHEWto8SbfO8qPdp3FTZTy7ohpgvSxuYzHIfUIEcm1Y=;
	b=rN8i3oP3ZmxfF+WK+2CT5bg0YpgFRvb06EYh0Upl1WDCsZ1CB+sE0G0dkmvE66YosowT
	 9qWMnSTpXRba4a8IN0xgZCXzrtDaOEUS8jc01qxZirmxNegws/syPumseUk9CcpueA73e
	 rvjVLqEb6kJ5QMds25ZzK+j3Xu9V4SC7ujeQV0xZOm3CF8zD7ktSWq7wbPzqBWnqQfdXD
	 C7XAhjuLzJtey3U7k26yt4DIobxzM5+fP5pR8yLpVJ5BrkeG0pwMonKpeBAlq5dnLQbGB
	 aRNa5tjwDRcCgzwXSs6AuLItiKjN2jJVTrkdZIsh63nr4FBlXSMBVL5LsUEREFFZ7NA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctFp2i2w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090579;
	bh=HHEWto8SbfO8qPdp3FTZTy7ohpgvSxuYzHIfUIEcm1Y=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ZYRmBwwJIo0d8HoiSzwkdwfpg4bNqFpE+xhwbGBI6jG1Pc2Vb74jvQcKPNqVvME3x
	 QtNihb+AG+pVsEE/fF9MHxZ4jRtGbF0dZ4OUib3WIGu1kjH9wqSt6KbupRl5sqocdA
	 2QnasOkbV82xWBU0IL7NoeKGkf+mHzpTuL6R77Wom5K8o3XdbhWb6gL4aYmm5F8924
	 36ONcLpHBxx2H6aBtZkciHyVTa1hUFzu1GVIIrqtFYU01Li9speXe3NAgNbIlgKyP6
	 nraB50KuS95j8Nv7DQHNJc2NTzwyJfZhMTGFyHRLG9x5uKoNwcQZakQNiMTzUv1oi7
	 R3QZFTdh/8nNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16C1060852;
	Tue,  1 Dec 2026 02:02:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 48253285B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2CEA060835
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gSwWfACuuyqS for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 358F16084B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ctFp2i2w
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 358F16084B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:48 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-8629fc8ad64so5989448a34.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090568; x=1796695368; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8pTfI9uAT+bgW0cu9iX2fMg5NGsC2LXm/4gMHO9iehA=;
 b=ctFp2i2wYgz7Ut93XpBq27B/i9uiv2t+4cC9zSr/1VN2Rsk7kkH2XZ0Ffg2gDg0mQO
 7PTx6ROybrrWx/DTXs+Q1W/9YFI/MsUddVei22W4CQJrsNo1rUgFokkrQA6u+xZS0f1n
 eeiWAGQeDChCGGY/W3ZUVGiaWbSfj3w7uqewdfi5f40GUOkvvSCdnEwzqLozV8QRAdnn
 aSorehKQWuRDglsweFLivizkcgwr6CWlUAhGp+IuuMaW7Qq/2HSWVxxZ8jqoKqQ8PJ6O
 +ZbsTK0k8nsU6DeBNJfiuz7Af4t207Fx3lcXGgz6oGC1vs8P2bmR00N3kwoJ/7VGJm3v
 HDIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090568; x=1796695368;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8pTfI9uAT+bgW0cu9iX2fMg5NGsC2LXm/4gMHO9iehA=;
 b=LUAH5DwvSGIz6L2Ku9oQakxpc/fBSDVsJYyGeIWfESKOB7LY2fM31ifzYrDhHf/XYZ
 PxqvXfNfVuguUT+kStiH3ZhW/oNtzex0fyZNqljiMeY8eWUJSKQCU02Cc4j+dXqadg2E
 JUTTGdgf61XBapYXbLsmN7VVXznCl57gJ8eqgEeqAxEBLghEH3HosywC7qUswm9kh/FA
 KUCkCfbacKJoz5e7uNx4lym3VnNj1TAOGvaHaJ7ZYOSfEvXv9VHkKluEHV3KpCETn2ld
 oH3aS2HoP7fvhEG2DB+SelUPlbR0J6KOVCBdjJekSX1EdmEbJi5Cr8JyOg1aDRawxpcr
 E79w==
X-Gm-Message-State: APuU4Z/305Y46hqyp+lG2WgPah3z5Kmfs3kpzfo0d0vOw2DrTQxyK6gp
 3iL53x0DEuaEZesxLV0P9gEEEexlALQvf8t13Sst2dldMzUiHmdLYmwHa/Fq4DerZiw=
X-Gm-Gg: AZFdTZemvMBAxJ/ep3OUYLUgStANq1G7VzZwcEcE4y85Wed4hvBvBSR3+XejovzI7LV
 kC0MZGpkDr8/vhHbNyMjSPt3EturqtKZVP8pgzC2yURhDV9or3soT0e4L6ZbQZKDdioYqV7Yz8Z
 Em1Pwdjlq5TxAR1HxC7V0GfX+odqkjlnXUlZVwfRo6WWkBXkueD1VAnzN8qoqfrmn4xwKAPw0IS
 LP818O7PJKUci1cht7LOULSf0XgLkV4mfMJ3U3+a2BXwvyuGPRjXOFVhuGiIKp9a/NiVzYfleIv
 XYxfC3ZWi5Led2lUVPGnjq3/JORy3Wp1OHL3G75Y2VGd6qn5S+KYqn1ZWisVMe/FoGJkmjFBwpo
 gbPfs4SXZgrI7G1TaYMwirTuwXs+wuvp2yGLlDiyJT7iuVT0HGHB7FVYJLDSPzslTkM48o+Eh92
 V1De/Avh9wWkE+YzG3OUc6kjqqkJPyySoOJfO9luf5PIEkfXo2pcZ2304qzOqiEmrlGnUDqGiQ2
 eHJAyVtf0kgmLdYsDQhc1UXv5ao2ZQJbJHEdIq3ugL+9yHpP4HnYo9tW4SXifLR2Dg96Ds/2ZB3
 SwepuPXdgpsMOyia/DT4Rj4SMa/EQ/+/yzHEEk/j9/XcR/SBiuZyRwJmb7ijQLIlfvkTTJWZElB
 lk/RBFblNo429QfEFi/7Cv1+5jhIrBqX9MnUBw4npC4kt0wi6owL3/HXmU1OH+fGhApdRrVln+L
 F8YaNT143OJRt016IBVVRAm2tJWL5WAhY/dp1sV9j8Q+HFZZpJakh2ndqGuWTe/Q==
X-Received: by 2002:a05:6820:a508:20b0:713:da3b:8b2d with SMTP id
 006d021491bc7-71b39521f03mr20224001eaf.29.1796090567931; 
 Mon, 30 Nov 2026 18:02:47 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:20 -0700
Message-ID: <20261201020116.1873731-55-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-versioneer: bump to version 0.30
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-versioneer/python-versioneer.hash | 4 ++--
 package/python-versioneer/python-versioneer.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-versioneer/python-versioneer.hash b/package/python-versioneer/python-versioneer.hash
index 44cbeb1593..4693fe9fab 100644
--- a/package/python-versioneer/python-versioneer.hash
+++ b/package/python-versioneer/python-versioneer.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/versioneer/json
-md5  1703d6ced3656553066fa71e42c5eee6  versioneer-0.29.tar.gz
-sha256  5ab283b9857211d61b53318b7c792cf68e798e765ee17c27ade9f6c924235731  versioneer-0.29.tar.gz
+md5  d4259c263e8cfd1f0465c3d2bb7e2d9c  versioneer-0.30.tar.gz
+sha256  697506f246140c80859e5ea4b1433fd80eff649a806e7cfc853f64fb3fc056a8  versioneer-0.30.tar.gz
 # Locally computed sha256 checksums
 sha256  b5065838cbac452dfc855ba6e6e031481ad2c68406f70d21ead9321374653e6c  LICENSE
diff --git a/package/python-versioneer/python-versioneer.mk b/package/python-versioneer/python-versioneer.mk
index 5dbf0dd1c2..1492e5575d 100644
--- a/package/python-versioneer/python-versioneer.mk
+++ b/package/python-versioneer/python-versioneer.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_VERSIONEER_VERSION = 0.29
+PYTHON_VERSIONEER_VERSION = 0.30
 PYTHON_VERSIONEER_SOURCE = versioneer-$(PYTHON_VERSIONEER_VERSION).tar.gz
-PYTHON_VERSIONEER_SITE = https://files.pythonhosted.org/packages/32/d7/854e45d2b03e1a8ee2aa6429dd396d002ce71e5d88b77551b2fb249cb382
+PYTHON_VERSIONEER_SITE = https://files.pythonhosted.org/packages/72/74/a699f62f1d63d47e375987205bd63f02524b06447337d7443ff9cbeeff5e
 PYTHON_VERSIONEER_SETUP_TYPE = setuptools
 PYTHON_VERSIONEER_LICENSE = Unlicense
 PYTHON_VERSIONEER_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
