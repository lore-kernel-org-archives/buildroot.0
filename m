Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA59B606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 00:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Htkehj7e;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=hUy6gwEP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D5906066A;
	Fri,  1 Jan 2027 00:58:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y8JT8dxRPUMV; Fri,  1 Jan 2027 00:58:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 855FD606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798765134;
	b=bqrnKrMXJloTp97UdE2Kx4Tc88QfmLKCGixG2VThxsK4zjhJxd2Pe24IROqJkZ3NHpUk
	 VZq5o4AJHZAi0poMV/awvRg2CX/5mQjznrFL6dDtxkJZD5FfdvDn9BmA1polLdcR4h1Sn
	 Cnz++fZxaBsj6JFSMIefOOvcMUM/MfX/sfXeW6f3iwMB7OxETHvqtpo42p89hm+/I6Z65
	 RxxZNNJ2F6Nb4arxd2Qkdv5xh+fNoAqrq60Hdph52WFtmPT+X9x0eX6kZoY7K0SZqM15C
	 HTSUDaQIALh9Ck/BLcD7jHV+/hotxFJh/YsKbPHl3LXk9LaiQB+IgHl98lbPuRPuzzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798765134;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=r8gukpHcoYp2/I8RietFaAwOpOoRb4i6LD7ixUSx+yQ=;
	b=C+vXNdk1XMtpCryUEoL7h6/LZDeCN5qEWOOlrBoC6d69TpAwCGqTrAd/5LIswnMocGpm
	 bJJtgXI3doh2uFwlPiOfO0fF++yzl+eP+C/x9sDuYGeuURI9+7NaSVpfgJeO5cNBz4NDY
	 YSGn4nIqiYEUpB+YzVfpdVMP5GiWYKmaQdMKLkAJV+BKGdETlJvEO2x3x0c2ixh02rtxz
	 486Augw+CugfZzzhQOsHc4/9GiwVnWv+2U1JTQ3DSQ5OMa+phimL72jrN6UFWUTGDqH60
	 d+76Izb7QSGXzX0fEyOIfEmPrb8oLXwe6xtT7c8/yLLjMJZBf5+rG8vnQ2Wx+r8eQgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=hUy6gwEP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798765134;
	bh=r8gukpHcoYp2/I8RietFaAwOpOoRb4i6LD7ixUSx+yQ=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Htkehj7e+iDMye22FeiF11bZ86XI+MFSfzCbyKZIL3lhd49b51orQnToHcQcgMFdY
	 BYz5NDBEYYmSsLQL/92qAAOdAOBmxuvN04rCZDomW9w3rdpSjlPNRQxXb0xTIuHRLR
	 ei/PrJzaPKCnRXjZsZVBHYdLkWiCdp8vf8oRgUdA6ubQe/xeAup7ShUOcTNfYeezV3
	 b2jVEGUhSVmxHY+V1dXcrzxzC7ZTb+Hs5jwBXRB2+fK7CX686hupInwPy5d81ZFvbB
	 5rLwHYvuFokEyjetotwQJBqiq8XTAaYfeAkibf5heDP3nm0UEpCXxAQwsNG57q/l2g
	 4+MxphH+Z8Gqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 855FD606BF;
	Fri,  1 Jan 2027 00:58:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 60FB8448
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:58:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5284A606BF
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:58:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CNSXkURjl7bc for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 00:58:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 262636066A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hUy6gwEP
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 262636066A
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:58:51 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c599178442fso1229589966b.2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798765130; x=1799369930; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tivQ5GebYtBP/96g8wPVs7k4HFby6twvtSvL4AYxxHM=;
 b=hUy6gwEPM2cIw5w1lGrX7Vcuut6IZ36qU8CqFKL6+nJmwLjZS+LNBpwYqgWOnXPt03
 rOtTHEJ7RqTEEtmFB1owx+Tgr1/Cn2qTOEwp/3e280V9umhKmOUe7VXRnpEEhPKLdmSa
 YJpwc4INH3TFX3i7iBbUwTmH/OjmQSML4lfWXH4ivEKfIYWTTBHnvdCUlmF+0R4sPVuE
 xFOwBO66GJEUfKz2mxVVFUDjTU8wY4uNppRH5x3/ZhwyiNytVy/w1dvGw4Ot4aj1xi0I
 ayG3xTNp/zzJTP6j8ihugTaCfekO+DmIZhy1gqZ1EzUVJKpczqptc6V2Fyor5FsoGY5w
 eVtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798765130; x=1799369930;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tivQ5GebYtBP/96g8wPVs7k4HFby6twvtSvL4AYxxHM=;
 b=SMibiMNPbN69WAliG3S44PZf2Qw/JeML1AjAo3o2V1uQzUcoXU8vbjCfAfh8vX1h3H
 ex+JMptEaa/exqnw/QomHwiahHo46esck3pR2Xi47bWlla+BxnJeTiVfjzkGoh9m71kH
 7LScT0Ux2p8oJsHsXDsv1S8I58crAtYUArvIYIAXe/ucEqhI+jkAREzS2R7PcI/UQ9G6
 QFfpfjlh2GTYdJFYYQi8ITzEbu/PyFVuiemXqr+PHZjP8D96p3pMP3UURSAgHUV7Q7Mt
 kTm6IlodIwocjg/uTh28Gt6JMTHMgPnhlmQyhoPTLKZCeBIZ0+6JSHcQrK3jUvzQU3y/
 S35g==
X-Gm-Message-State: AB4q+uEOX37wjuDwBiOpiZzjhwSKOYxUmy0KWnRi+UTee6NNf+dl+rLz
 jBzdC+dN7afMMRUPnCtctRW9SZZ+DF2ej7fgtybXn8/m4pKaYNk+44AT+hORCg==
X-Gm-Gg: AZFdTZfHwt+JvK+4Fd2X63vMZnMjAv+j6L0prcl87P5lxpegieyiX+xZw5eYYkyWePk
 2ZqiVo50sGGvgpuipXqwzmvcidx2aZMgOxoN/ue6ws8z/yBG4IHdUkW9zGeT6SzHR4/AVlRvfTt
 oaTNbD4PPyhLVTDZHKYxtKUJXX4QPaoqB5yX/Uxshm0eqKsiugtHZB3tJeegLACGgdGynkmQh1E
 lzdvGGq34wKaHt4qefqoYzLzZqgd4pnlYeQ/9AJgxFIx8MsIS2nNmko5m/tM19k05DNJKbhh1CN
 srSJkvttC78TRGj+JcjW1CFvNyKnPSCT6j4qGcORUvoyHujElIL6Q16ayf4AZShi/GYmkaTzYNM
 DJVVn1GaTeuBd67KP+BK6jVfw2EZ432DTLJnjE4WqOCYx77TPu7AoTc+3ZU1V4ybixsF1CJOqXt
 J5/I3OQCcKOov1nkW6hGqMrd3ttUNYBy0Mg2saSKxPT15Z0arYyUOBx9H/E35whHMZ4ug9nNW5t
 qv9L6lcVbfyv8WBgpTjQtGevPg+wk2MluMK07bJSathQA2M4St0PMHY+j/ejEC6bBfxs1G3gk+l
 OYwoXw3im0rxMLMmuXO5qY6jJtcJ0Zd6S6I4Jz2zYFIoz4ABlZ7Fvb99oo76G7Y2X02wqzB9h9Y
 RsjNaHoEZQxh/kKr08wSO2xmMimwstg==
X-Received: by 2002:a17:907:859c:b0:c51:e671:1263 with SMTP id
 a640c23a62f3a-c59ea8041d6mr1743546066b.14.1798765129343; 
 Thu, 31 Dec 2026 16:58:49 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a632b6bsm1140862166b.51.2026.12.31.16.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:58:48 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 01:58:48 +0100
Message-Id: <20270101005848.2232817-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/dt-utils: download from git
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

git.pengutronix.de now answers cgit snapshot downloads with 403
Forbidden. Fetch the v2023.11.0 tag over git instead; the tree is
identical to the snapshot, and the new tarball name avoids changing
the hash of the existing dt-utils-2023.11.0.tar.xz.

Affects 2022.02 and later, including all maintained branches.

Fixes:
https://autobuild.buildroot.org/results/a80df61bc6da78c0ef368d64da2f9d471118a8af

Fixes: e33cd57b2515675d9aa1a9abdfdf8b21025705ea ("package/dt-utils: use snapshot tarball")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- download the tag over git instead of switching to the release
  tarball, which has the same name but a different hash (reported by
  Giulio Benetti)

 package/dt-utils/dt-utils.hash | 2 +-
 package/dt-utils/dt-utils.mk   | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/dt-utils/dt-utils.hash b/package/dt-utils/dt-utils.hash
index af964606fe..b648a55b7d 100644
--- a/package/dt-utils/dt-utils.hash
+++ b/package/dt-utils/dt-utils.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  5a1ace759b37c4b5138738ae0fa03574b1f55da01a0faa88aaff0417d275cc0e  dt-utils-2023.11.0.tar.xz
+sha256  645cb4869273593d1b9ea5194cfa7648f86efe319313e5fa31df6cde93807594  dt-utils-v2023.11.0-git4.tar.gz
 sha256  a2010f343487d3f7618affe54f789f5487602331c0a8d03f49e9a7c547cf0499  LICENSES/CC0-1.0.txt
 sha256  2c9d733cadb50e33cc83f05f1fe7cc4b6c5ff7260fd9eea1b839151c7fa64742  LICENSES/GPL-2.0-only.txt
 sha256  d6e37cb7eff6ef15ae3c4082cf40eae80a94cd59b636991d1149d4a5c9dc3537  LICENSES/GPL-2.0-or-later.txt
diff --git a/package/dt-utils/dt-utils.mk b/package/dt-utils/dt-utils.mk
index 7b197c585a..152d6558c6 100644
--- a/package/dt-utils/dt-utils.mk
+++ b/package/dt-utils/dt-utils.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-DT_UTILS_VERSION = 2023.11.0
-DT_UTILS_SOURCE = dt-utils-$(DT_UTILS_VERSION).tar.xz
-DT_UTILS_SITE = https://git.pengutronix.de/cgit/tools/dt-utils/snapshot
+DT_UTILS_VERSION = v2023.11.0
+DT_UTILS_SITE = https://git.pengutronix.de/git/tools/dt-utils.git
+DT_UTILS_SITE_METHOD = git
 DT_UTILS_LICENSE = CC0-1.0, GPL-2.0, GPL-2.0+, Zlib
 DT_UTILS_LICENSE_FILES = \
 	LICENSES/CC0-1.0.txt \
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
