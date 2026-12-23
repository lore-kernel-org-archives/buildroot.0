Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC38606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K7AHRjc0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W12nrCBi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5AB440B22;
	Wed, 23 Dec 2026 10:47:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mIT48TVwuOUC; Wed, 23 Dec 2026 10:47:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E262040B27
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798022842;
	b=hUn3sQ0TheaP6JQ3EWamxVzlB4biuPBhxjiCRehtHUN2EK0TxKbXm+TInbgLTPBvZ+0b
	 E/bF14ihSMf+YNoyS1qDlnAOmmFEx1lUqOL8Y4/pK6UHHZqD9/NA8oMB+dQv0yNXinJUe
	 wELenrnoTTRZUwMOAofED3F0UbuIsTWLyJ+Y48L7jjfN+bovEJrfhKAhgYjbNvpILe3I9
	 LuvMmkuJ12AHQyKk2qeKYkK7Ax2Aaes4fq/X1jepwIB780J1v5/n6f5jQBSC0hIosH+gr
	 tEuqIXPSz2UftCMLTJuR9aBGkOtTfNFBowN2yS8AtqakvL/qY6jyfY6LPLclMK1OpZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798022842;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SMBnEGqQ7FVPWkPsVIwxrkN10AOzm/vchm763yhWFj0=;
	b=PQ18GxV7/E5M9U+JfB8rQUDc3wts+d+ezzvpFgDAAd/4HHnDSgN8OwxflSJiA5mZ6DrZ
	 qvF9TSnoFWKbpsdc7dodrpZUFbQgcccrM8UHe+Ut3F4Fct3MAkdomVJKTJ+IP/0ebJOGo
	 4w71fvPAsz48LzphR6asgWA5AJE5OjqM6j3dCjsW1eY+Rdovp2PAOdy4loqfSFoVtdkE/
	 zWUEhbi8cUly5eO/Tek3b8QIk8a53EK+aCQoZL5wiiBM4aEi6pB6YqpE1qa2DKKTEPyHP
	 uIVZ1DAx0gEMjZoD68TlNQw7gaHSEgiAudzZ+gFq5kPNZWNrmSC+5iJcEUgTikkDzmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798022842;
	bh=SMBnEGqQ7FVPWkPsVIwxrkN10AOzm/vchm763yhWFj0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=K7AHRjc0rbDMC8uU38di6xvBG/ETgeA1kWKkFPVxFtV99JtwDCISoRCWEtVBmQpGz
	 NkD5Nko7/Hee001zGubXCj8uUYimIyOt1M6mhCO4FF0sbRczGZ/rkImyuvpAQ0sgG+
	 QTsx8zQal0SpXDK862MbUUpkkoRrqnuCsoY9klhFf+L/JB7w4sM64RPT9aEahYRjUb
	 al/jLepLROkDw9VWkMFeCcA39rEARlwPss/piHeF4VBi1ckyCgc8xaM/AR3dbIFC9f
	 sgNOd7RDXO7kyLd2VEbsAsMBW5r/todbw4BOcJ4WOv/KD2/C5hgH2Lxm3bbLIpcEpK
	 MVNJBlR15ORGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E262040B27;
	Wed, 23 Dec 2026 10:47:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F3164105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:47:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E4B8C60ABC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:47:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DzeN5_bMRFIp for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:47:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A54DA6063E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=W12nrCBi
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A54DA6063E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:47:17 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so16915435e9.2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798022836; x=1798627636; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fRFcnAhezvpD6YoKDmYQUv0cx5wGomivrj8/+HyzCoI=;
 b=W12nrCBiiI4K6J/pIZggNorg6UGmsqEyAT4YiZBR9j4Ia53PMGRceS9sAgXefVHp6j
 1AI8ETM5zj4RrUcyrAtRSAIzrHKMGumhOQOB9GbteUd+k66gMT/wrsCh53JcoIguRDSI
 L52hnKl2b1WgsP/T1FPeSCt4K5gqbyzpneEI3CjNSs6XGGFnMd7+RtJ9dp8M+U5dZJX7
 RpnDcKcFF4DfTsbiIoRwcJFOlYsn1anQb2WsRAuueGgm1B8d8H5AaK2u+e6FesaX6XPH
 2CPq2W8dw8fBWK2yOwRTBRahPp+IDxXhWhc2vll8DudSNY1cmQsxXqOzFHHFU6S9AlEB
 aH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798022836; x=1798627636;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fRFcnAhezvpD6YoKDmYQUv0cx5wGomivrj8/+HyzCoI=;
 b=PgIFNypgo9TYOStKUXsqr0CyJwh3yQD6tc8ckvtlB+pSPMMMYfrTR0V25QHhUO01i3
 BAsl9mjkhG/C5fkxEP0ore0R6njmyPS+8Qfg9dnWohhE/9hQt1TDsQuLC2BUsOJrIKVu
 9j9H4xkKISA6hZseq6UKUd8OuPViNK9rALhh0sbu+ajx2qxgcJcvdLSIO4bdlYzc2oQB
 wXZz5YPLAd4qc0rQF83o90sdRqbOt0rf/E5BGHhJROFoeiQCbq2JtfSFgdNlkua3sXHz
 8y1VtzxiYwB4A4Fk8uglE4LuPnqqW9Z7zZQMlBx3RY3smTu7ERBM78Wj4fmPa3gYJYN9
 Lw1w==
X-Gm-Message-State: AB4q+uFBK4SrkfWTVMUn2/oX+q3AjJj9TZDo4Sz0jbavJU+D4GKHPXTj
 aC+3vIpDKF0DUG9Crl2CH9jjWQT4L9zGnEDLkr6cs55FyCnQSV0BIWBi99UN19pv
X-Gm-Gg: AZFdTZd3h+O5gebzrClEhNmFBuS4PqpW78OB5M6h7yKtCJKLphLxbGCi6VU81jZ7Nr+
 NABNx5kk/5la9ZSEN/INvRCyBugPFc6V+zf2h3pMLk9+SLYb8srdQvnQ0pr66Ru8XH/IHXywQ3S
 W8Wly5QsHnaKGcg7NyLlx6QHOqSGGbBG/f/hcKwvDXOaYwQBGPlX525ehPRaULxqelpTrvYvY4Q
 eEBV3p0S41PB+scvlvznuOCOUvueRHs104rgMLDMcoN3RIxzp/XATaq/AkF5WkMg26+8tmwlNJN
 dfJKUs3uDHNc6AHwfaa1bc7Aqfuf9rEGhtzz9gSxNwUdOussqIDtZvQ++Gr03JtRr7k0qo1UKMW
 0sPVTEqE5cBBI/P/+XUaB+0nwM2ChALi/1EuZpo3ah0JnHKYYSS5XryaQuVKPFxizFSx6fful7v
 1ghTQ3wzkyxx2DEFeNuzTU8unmVbGW5sLAc0QE/ilJ4f7O3DX1qvVOJT6j0k2WEzebNdXQPZ+Tu
 scalanqeubfi7vDQ6yf9PFUFu8VO6uVIax9HhiOtvfIfarP0ZKSLoJmazWT8LyNMAaaWPSqYxfY
 yTYaG1mmyvrRGBbj9Al/nRmwUebhW7zSZ9PRMiD1+5a1EIYej410pcvQ+R+nEbaQ0jHrVeTfeHz
 mR0dPr8sAI8W2ouy0c4J6RO4U09Gqdwf/MiYujlI6BhayfzXPavdQ/GIkA2V2F3WE4v8KWvpuJT
 FLiT2i7YL7m0wiQBsilybNFRKGs+GKF7z+s20EJ4MLrt2s5IVQrua67GXiEAAo2W++5+Tg2fL3B
 VY=
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id
 5b1f17b1804b1-4bdcf80d0d7mr93544525e9.0.1798022836119; 
 Wed, 23 Dec 2026 02:47:16 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm15610975e9.0.2026.12.23.02.47.15
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 02:47:15 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: bernd@kuhls.net
Date: Wed, 23 Dec 2026 11:47:12 +0100
Message-ID: <20261223-tvh-114708-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/tvheadend: security bump version to git
 8174d3c0bf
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes a stack buffer overflow in the RTSP client of the IPTV input. A
malicious server could trigger it with a long transport token in its
answer to DESCRIBE (GHSA-mxhp-28f4-498r):

https://github.com/tvheadend/tvheadend/commit/1d8e8b9092776795221f4f5e6cac024c15129678

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 package/tvheadend/tvheadend.hash | 2 +-
 package/tvheadend/tvheadend.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/tvheadend/tvheadend.hash b/package/tvheadend/tvheadend.hash
index d73c478106..5163489667 100644
--- a/package/tvheadend/tvheadend.hash
+++ b/package/tvheadend/tvheadend.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  6158e9e9696aae576d883896689f1b2f09f7587b4b365c9b2b044e37a833f8d5  tvheadend-ce500649c6b57b2e3a17eac0094e7a9723cb2a48.tar.gz
+sha256  7faa7cf909c5af2611f4260cb42de9a6bf487cdb3576c46938f90bb835ce95da  tvheadend-8174d3c0bfec15276365ebd28941382f83a612ee.tar.gz
 sha256  bd98338d78a253979b9b3040de83c8a6546de499c9a648b8d2d6dedb891c3605  LICENSE.md
diff --git a/package/tvheadend/tvheadend.mk b/package/tvheadend/tvheadend.mk
index ed6deed128..dfa377bfa2 100644
--- a/package/tvheadend/tvheadend.mk
+++ b/package/tvheadend/tvheadend.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-TVHEADEND_VERSION = ce500649c6b57b2e3a17eac0094e7a9723cb2a48
+TVHEADEND_VERSION = 8174d3c0bfec15276365ebd28941382f83a612ee
 TVHEADEND_SITE = $(call github,tvheadend,tvheadend,$(TVHEADEND_VERSION))
 TVHEADEND_LICENSE = GPL-3.0+
 TVHEADEND_LICENSE_FILES = LICENSE.md
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
