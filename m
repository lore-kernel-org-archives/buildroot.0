Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CF7606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 18:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ihrN4ALC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 429F140636;
	Mon, 28 Dec 2026 18:59:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wCYlAZDs7l3z; Mon, 28 Dec 2026 18:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 11486405B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798484353;
	b=szJG8jwqKhtNVT72ACCUwSzSPYeIZwO3Rin1zX8Emp2JftZrEwOok2YY3EzItpsqmKST
	 5o9sChTcygWWC2pXc1Zy8AEZiAiWYa97fDB2I3V3G2qTfs2qIISjGQ1wlm8P8oCtcaATz
	 fGRxVcKUYOBz7ysc6x1OzF+0o0l9aebFa4xxzV0dcf5G/gbgwH9fj4AZAtp05PeK1D2E0
	 /bhDGjeOIOs80Qr4noCoGDW/PfjmXVi0Q/gHzwR5ZE3R+m/nZr8nm4q+knPlrm/DkfzZB
	 p00jCg7u/7qUiH3pwyNBVnZ+2kIEASLt+b0ypZn7Ue/EM2/O19RK/S7q0N1WEh46nyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484353;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WG5gykRJXjwkNqRO2FC1eu/6OiQzP/dXi0fCFqs4PWk=;
	b=bcENU/icFaF3ogflKFvaB/UCtKytZbISzk6CQeiVius3Bl5hAz5Wsz+bRZRtkrnUuCUU
	 U1+/1LEk74EsaZndQ7CfmQs9D/yvemp4jkqz9bRJVHr4gfttY5nm3c7VTujDQbTSMah8o
	 LHgGxlU1u8sC6Q9/Z0SFeH+To5oyglz4CPp/vYYj0E10p2Fyz8V9IEenBch/whjbC7Kkm
	 bVkySQQpM10IQOmUeeb0RZ0+Xr0IlMqNe7555S7LxlZ3JMoOu+/URhAtrVORT3UWbvCQK
	 33Vifr6N5xgbIIbhq1+gcyA7kD2l1/OkKiv56i2h7R67X9S1PVaIepO2AAuKphO4lSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798484353;
	bh=WG5gykRJXjwkNqRO2FC1eu/6OiQzP/dXi0fCFqs4PWk=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=ihrN4ALCffzk2A3wzrkJQ17uzRfTJEffoFKBzFlSfRXFs8T5i0SFHKQ76NMrgVLuF
	 bRvW9ix2saYI7cmKAuw85ZOA2Sytk5FbjT3k0CCpPenwZkW7u27KqHBPDLQRiWC5xX
	 VGKq+qjGZcHiERY6NGtW2lYq8/Bi1EuoYOgNF+JAaxCw+G3/QZBog1A+229sRmkM0I
	 /ip/lX+ZACGO0cuCRc+D9SEr0/ryR14yhBpxOQKtwOSIefAnngMowRgHm2Nudlhp1K
	 9oxSMT6gMSDQWMlpEwTSw775fe1p36i9RqCwWMIL+OQebTJRtnliECBxzqYgusj/Ag
	 l6voaI9S0zAiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11486405B3;
	Mon, 28 Dec 2026 18:59:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 13D58A0F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 18:59:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ED589405B3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 18:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YqEeJyDh_ksd for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 18:59:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C23694052E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C23694052E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 18:59:09 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c59b602888cso916782166b.2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:59:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798484347; x=1799089147;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vGJETCNfPQng9PzhFfXm4uY9bsOgizR/2kN5mIO/P4s=;
 b=OK08swU5PNkXLVaTn/52Sq1NoqchCgB1hnMdyg9LfwLLOoWDelsitO3YSxc1mEsyC1
 QePvIoN8doyeTnx7rV034Y3VrG/cMEGyxPm1kjGBr3RfUsjPSiWSRUrV4O1jaALCr0It
 HEoR2hF7s9wjRj7ii6l/WKlLG4aZEL1h3LwZQV3DxYqbOImT9VWszw2q6cMD3pDAOh0h
 Fg03xp90yqGv/YihpRBIDqTVqdY5d9P34l1sDx5BXYvy6bhbZpJuch9S3z93K4hly7LV
 2uLl/SLGkIwTNn7GeB38cx2BbbS36L7ElNQe+NzzyvxnO/4qRJHO8UKMmLXcZP3e1XSg
 zQAA==
X-Gm-Message-State: AB4q+uFpjyTJtjEKWBXySTp+5nCa1mCpD/sAAzHAy1MlEdTHw8Q2wgDP
 TKJzXkQG1mt/ftYdtOYMOFzkH+5+CZn3PpcGEX38A3CCvFizsCztguxbbnNEuw==
X-Gm-Gg: AZFdTZfmTkT0kFPaBSIB/QKmUIoYuTb/J8NmwPClBM0w4Fymu45A8jO2IlQW5cBIVvK
 I3UeouVHb0wBFpGkZ7nLz1/pMeN+VbbtP79hgEJVgveUkmmYcn6osllK1iC/N7kzUWa6aqMXZt5
 crH1Cvmwxpc9d5czh8cfcW5skNEmXbTpA6gnnErIuhsCzh/m+EryWrb2O+PL34XGgAf4VgvDys+
 Mg4XQE2SXxxf16E7TYLtBVF9NNgfZNnL6xWEtQY6/ZGw1gmlYbNr75uhVlP8tTmV1mlHCWr2rUd
 yfYU3liLYO90wSGSTFAZkde6TNX28uLNsBHjevYh1fr6VC0efqk/9+Rv6xeQ3tSsPcWXaSZSRAl
 B3dEjTljx9XVvA4cdu8bxh/qxVsjgfZQIqVZaP0toOWxW/ifJVE2AZ8nkiiQd6txAkGreZr0pkw
 soDR7gMSwrMAnG1pG6got0uQc2ahjzbjVcIZeG35E1G7hpQZ45qA8vgi6FJ43qGTsd/+1wsMH6F
 fPU4rXB0tk7q3NSsmlAgEnNQZXhFw5Ylb+kfEDF3heJsHYZSyPVRP7kWDEbLzfIw6yAobHJbF3k
 XCT4cPkSSnPX+SJd5ERLi1+Gz7EDN1VpLOqpJPkzJhRMnIxddJgsRIOYZJbbgEQKtxmrCWU6IM3
 fkdCez0wz24hj91ZsIXSp8JDruU/LatI=
X-Received: by 2002:a17:906:730e:b0:c56:cc8e:ea46 with SMTP id
 a640c23a62f3a-c59ea5fc95dmr1320033966b.1.1798484347246; 
 Mon, 28 Dec 2026 10:59:07 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5cb4a6sm811182866b.14.2026.12.28.10.59.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 10:59:06 -0800 (PST)
To: buildroot@buildroot.org
Date: Mon, 28 Dec 2026 19:59:06 +0100
Message-Id: <20261228185906.3458103-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fftw: bump version to 3.3.11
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://www.fftw.org/release-notes.html

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/fftw/fftw.hash | 6 +++---
 package/fftw/fftw.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/fftw/fftw.hash b/package/fftw/fftw.hash
index 9e7364d76c..ab94028504 100644
--- a/package/fftw/fftw.hash
+++ b/package/fftw/fftw.hash
@@ -1,5 +1,5 @@
-# From http://fftw.org/fftw-3.3.10.tar.gz.md5sum
-md5  8ccbf6a5ea78a16dbc3e1306e234cc5c  fftw-3.3.10.tar.gz
+# From http://fftw.org/fftw-3.3.11.tar.gz.md5sum
+md5  40ec8d0447d03b8f01f8c90aa77bd16f  fftw-3.3.11.tar.gz
 # Locally computed
-sha256  56c932549852cddcfafdab3820b0200c7742675be92179e59e6215b340e26467  fftw-3.3.10.tar.gz
+sha256  5630c24cdeb33b131612f7eb4b1a9934234754f9f388ff8617458d0be6f239a1  fftw-3.3.11.tar.gz
 sha256  231f7edcc7352d7734a96eef0b8030f77982678c516876fcb81e25b32d68564c  COPYING
diff --git a/package/fftw/fftw.mk b/package/fftw/fftw.mk
index 1bb537aeb8..8e078845e6 100644
--- a/package/fftw/fftw.mk
+++ b/package/fftw/fftw.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FFTW_VERSION = 3.3.10
+FFTW_VERSION = 3.3.11
 FFTW_SITE = http://www.fftw.org
 FFTW_INSTALL_STAGING = YES
 FFTW_LICENSE = GPL-2.0+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
