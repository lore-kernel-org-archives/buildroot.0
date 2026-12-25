Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7343B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 00:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Pdz0SYuT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VV4D3luE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39D06406D8;
	Fri, 25 Dec 2026 00:27:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pfNrY2I2PRur; Fri, 25 Dec 2026 00:27:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 431B34067D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798158460;
	b=OjLG7SZS/I6W4qRlNd56H6J45gRxK1EtjEla1tHh/wTAOR8uRY1q8fenJwrr2iGiKueO
	 4CFW+W0sDY9q3S1da+AZBTuufIgrrp+foK/LDEeCLyKmpgaWAE+1NpN6x0FyoFczMmpLw
	 luj6kGS0ILUV+flQXJh7LLuUV5hsjcA9FXCPgnTu3C7VVmfM5IS7bHbbp8DvaBnPLbAHx
	 V6NW3qF5zDvkRYCZ8ivN/T78wmYclk2AbBMSJI14L+MUuu+VRLKnZheJ8lqQ34h5Hr9XZ
	 uTeKOMEseqC+XaXsPuPwTajrQdtsSOCJFI2FUnz2NdlL1QwMMfgm9y+umkgCr/5LXcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798158460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=igcbJD6N4r76DlW4sXmItLUt5teWc0hWR0+e42AZP5o=;
	b=Andt0xKn5nwtUBbphNShBH4Tdy7qKToXDXrlAETIxSWo1XnbYO/8o3///I/AVgexFq5I
	 oFA8h881B7Oieceg9sIwgSPAgni2TP4VYjkkWcNMF0BE+6JUd45VpqYR6dCCECRAZed40
	 mv6YKS6Oj+U6LNfdIY7PEtFHpHFXEw8Zcd2tPkWIFeBciw2vPScDxGXKzZGVNfnxfcEbM
	 To2L5MTGl0Zenl3pWsTUY8Udo4kHtt/LwBUp9bxWatdgz0JQb7LXe8t2mFm3vhRmidgTA
	 SQNIWhHv1UwZbLngxUigohUgFUXmOhns9+06osL0i4h3aK7YkuZoZW/u8q8+dZSusug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VV4D3luE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798158460;
	bh=igcbJD6N4r76DlW4sXmItLUt5teWc0hWR0+e42AZP5o=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Pdz0SYuT1y3XBtuIRl/oa9KHTFtxUxOYKASv97GUWDHDkGs6wQmTEgI0dsquDLfE9
	 awzXWUUEKgmbo56cfCd+mIqpIFisClKDUfqdIfA4gAnFJTRnQn5eaJgF1dyCpgE0ol
	 vZyTb/mip5bZ6LYuxdg1kJKFj7VUUaAQjIH4q4Xaq6OFTo2T0Rs2DdwT3Ah925mX2N
	 aCDgmxZnYyHZj88ZO2grAvD3fIauf8tJEnaTa9PgFACquDY6RuLP+6SWDq00HEsYda
	 47NXRu7nwz0dQizo+N/7EaqoysuvZHrtveZExRF2fk/NINga9AeE3rm/2qq7HNbsHe
	 nLjD1V+yceuxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 431B34067D;
	Fri, 25 Dec 2026 00:27:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E86C02FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DA3F640674
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k8pRqD1ls5Ij for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 00:27:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A0DD94067D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VV4D3luE
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A0DD94067D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 00:27:35 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso160608f8f.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798158453; x=1798763253; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=v/qhUs2xJJiG7sqLC0R3B0CCYdgiMofN85NDxg5Kr4s=;
 b=VV4D3luEwJqO/jVzdpHMWAYT2pVsSC/bUGnWDwfMthmbT5CUHjdlh0x4sk06T4LBsb
 mgJIV8QPU0VMJRLJkBOmgAigzI7p+FvmBRW3x8oMooztPB8NIcKWz2ZnUinJBMECFVIL
 nniON59yWCxAlPBGVrmSszq+oUMDARIJKwiYzBCEbICCltsuyJN9apl4Jdm73J7b1asv
 CZMaGe77uViTQ1KUBdNAfelbgZVR4b8XLoqBWHYlPN4qXo/GmoRk8c+/94O+Cw9BP8Kv
 B4w/IILw4e3c/0AnC9KLTAPNf0dF1YrFSiqboe14lpfiaqLkCT/oksyC4MgcI03o4b4A
 qsWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798158453; x=1798763253;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v/qhUs2xJJiG7sqLC0R3B0CCYdgiMofN85NDxg5Kr4s=;
 b=eCMT2LkBEqIO9ELAXg894NIw8j2lh4zEAOA4pqtZyrXR1VzuP7TKEvAvmpOD/SBwfS
 KwL4uy2cm/pbdudk9AlNLBLEylTaYXZ0+Et4oCfIU0r52Cu6qxC246xDEvYvV78a82R7
 6m2P1bgIUKY2XAwUME8JueQhroQFl22tGFSmrrOni9IItRtdd3WekYz0TIupPC5wiiil
 bYOb4GAThkHDjMNXZIrwz1DQuK3dWR46lHbGgB20mc9rLmV52wy7vJA6yWhmbCVpSs1n
 cJKIBwUjYkK8Hp6tYF7MiXebFp5OuE1NQpvNHTHwyHoNqWaqJ64v3Ig4koGy3BS01t1M
 21JQ==
X-Gm-Message-State: AB4q+uEVTro34nc2bQv+/DFNEFeNeANMfP55ElOpGBDvjjD8yeHCIYa5
 MADxDt1TZT1aA7CE98n1I11RF6qYHlsvi6hR9YKYESilp+twP9sua/yn1FrP5/AtHTw=
X-Gm-Gg: AZFdTZfFCnvVIraWeZdeWxIS/9c8PoJlaZnAWBOB4zShLpVgIH9JcmS/bYR1bEGiSIC
 3rg8nP2xWm5TnJm+8V43qyR+tAC4dgFdOgy3La/57STQrvvfrMAhXeTmBUGBFvQ1nUfJ5w/IeuW
 FA2mpYY8SJHpZveg3u0GcAdMOOYelCxHeABL6rZNcvfa5pqVmovewNBt0+EzDaXvzi6eMLeSbnh
 eThKQ7EGls5NQTwSMS20s6qmNentFr3nxu6h55ZHew5kMAh/6s7Oj4LHMPS99K3W8+Ms5mkfKFo
 LCfBxT1Tu8vsTDEn5MuyMkOe0MZICjeifQcx0Y5iiC5Ch0fR5v0/BTXTNpULi5va4dAeuMYP0Qk
 suK5FT//DIgeRCT532qE3x2OMUDYdlTCUC4NJH7ouOgQKEDhlnHLGUVzOwPDCfTQKunNoBWmx53
 T9bdKyfwBQ7O6P7jpAwko8egemP+d5rTsAsdqKi8bCzCumocHIy6GsClI0Dp+7VYbaMv5F3YgnW
 llL47Emzrklh9wLSXqOSZW1Ewvyrb4G6skxPklqHOhKZwNSUGGmhMkqYtaG0taqNwuRE8Tk4bJs
 I/t0NVDxRT+t7O0HrBuVpimiWWRQIA3M7DJBxaHsXidSgG/7Aqgy3Ich54X0FALcYHs43jtYk5I
 qvD/aMgHPEqkPhS9l60cUkaUFoZqsH48bMMz7lOunu6wSSvav5QCeiqSrJbh27TwvzzwgT7o3Pw
 4yRx+Uaro49GC/3L+AoY4umSm3CUhgVeNRADXMHIjpqzdoO7+JLg8vn8LwBaM9IQ7LWzXS5P1EA
 B4=
X-Received: by 2002:a05:6000:144f:b0:4f1:4fab:1c62 with SMTP id
 ffacd0b85a97d-4f14fab1eedmr5071191f8f.21.1798158453264; 
 Thu, 24 Dec 2026 16:27:33 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz.
 [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff6109d84sm23385817f8f.48.2026.12.24.16.27.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 24 Dec 2026 16:27:33 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Stefan Ott <stefan@ott.net>
Date: Fri, 25 Dec 2026 01:27:32 +0100
Message-ID: <20261225002732.34879-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/unbound: security bump to version 1.26.3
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://nlnetlabs.nl/projects/unbound/download/#unbound-1-26-3
https://nlnetlabs.nl/projects/unbound/download/#unbound-1-26-2

Version 1.26.2 fixes CVE-2026-35501, CVE-2026-50106, CVE-2026-96405,
CVE-2026-97206 and CVE-2026-109125.

Version 1.26.3 fixes CVE-2026-129515, CVE-2026-129554, CVE-2026-131913,
CVE-2026-133557, CVE-2026-133569, CVE-2026-133572, CVE-2026-134904,
CVE-2026-134909, CVE-2026-134912, CVE-2026-134918 and CVE-2026-137154.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested with utils/test-pkg on four toolchains. The runtime test
tests.package.test_unbound passes as well (on a 6.18 kernel).

 package/unbound/unbound.hash | 6 +++---
 package/unbound/unbound.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/unbound/unbound.hash b/package/unbound/unbound.hash
index 5a0a52a7c8..447a025894 100644
--- a/package/unbound/unbound.hash
+++ b/package/unbound/unbound.hash
@@ -1,8 +1,8 @@
-# From https://nlnetlabs.nl/downloads/unbound/unbound-1.26.1.tar.gz.sha256
+# From https://nlnetlabs.nl/downloads/unbound/unbound-1.26.3.tar.gz.sha256
 # After checking pgp signature from:
-# https://nlnetlabs.nl/downloads/unbound/unbound-1.26.1.tar.gz.asc
+# https://nlnetlabs.nl/downloads/unbound/unbound-1.26.3.tar.gz.asc
 # with key: 231018690C4D903EF419146AA144323DEAACDF45
-sha256  35a6dc0e425a9282c3426d9a3043144011bf0534aed4b73ab62c52aee0af1503  unbound-1.26.1.tar.gz
+sha256  9a5d920d9bfbfda561a9e14fad286f3d76906d037c5a152c75c895539da5df04  unbound-1.26.3.tar.gz
 
 # Locally calculated
 sha256  8eb9a16cbfb8703090bbfa3a2028fd46bb351509a2f90dc1001e51fbe6fd45db  LICENSE
diff --git a/package/unbound/unbound.mk b/package/unbound/unbound.mk
index d6886d4a5d..4956162429 100644
--- a/package/unbound/unbound.mk
+++ b/package/unbound/unbound.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UNBOUND_VERSION = 1.26.1
+UNBOUND_VERSION = 1.26.3
 UNBOUND_SITE = https://nlnetlabs.nl/downloads/unbound
 UNBOUND_INSTALL_STAGING = YES
 UNBOUND_DEPENDENCIES = host-pkgconf expat libevent openssl
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
