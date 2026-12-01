Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D2606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 18:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aRQZW+if;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=in/zbkWX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5F00408A3;
	Tue,  1 Dec 2026 18:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z8wiSnk143_u; Tue,  1 Dec 2026 18:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DB54406BA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796149301;
	b=cLeBG7rAMyoIbF/ZgdT7TtoPsszXZ2qmc/zf23WTzfhO/RQubgKvX84+d97sIkL9WAp8
	 uU5VTE+D8EqXG0/Q545Hce1LjemlJ+07Kgd5CRNGBgDmv81ZP98lAEnkRiIMgyJtT4k1C
	 pC6Gc4sdLOOADC7PUriCkAJMhdp9mNoGCKpiYuvpmD4qsBT2GjxNKDCjTW9orQqax8WjI
	 HRp5nXMjK1hxgyLeMO+mQZJExS3cp91EI4idD4nkyWL8MrbfvENBh6FArnIwlgYNYnk40
	 2UOuQFxLJ0NFuPcL7Iu1mIYj5kW96SwOiZhcE1IB+/o3HNxTeTbe4YTiTuVzLaHAxRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796149301;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=upr2cwaj1HTUak3Joc/JZX9ObWux0khR6pu+OhNFJrE=;
	b=AEwDhILBzOt5mtlNeljk7x3jkPJMAKWd40lV/84EIuB6vQ+an+dnr3RX7yfL+16sT6Cu
	 pyMdrZTBgLryATFZpd8fgcTGLxeq/5q7lwTeDflPTY9K3xeAsUwXcWrHJQPZt3dFPCpdv
	 X7GAynUUSsa+ugrZQLiOTgZck9T5WIKhjWbKu+44l8zsMych2Zot4XSpUXtwd0QUZlDPJ
	 c7sUl5ubmrzmGGy8X/yp+V1R+cI0Lvfm8cnhdy488l3cyCbImU8xC+XbWQdglkbka57WT
	 bs4/b+aft10y1KvhOEzAXXNJMdxhuGSlxBN1sh5IsqeasehCmek5vnYMIRwjtX6xuhg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796149301;
	bh=upr2cwaj1HTUak3Joc/JZX9ObWux0khR6pu+OhNFJrE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aRQZW+ifrUXIN39CURr8/bhbjVCfyodKJKgFZt+smfW3sy8pG5TF8A89ojXUu9If7
	 HoW69l+ugXvOCDkH3ybECUkwc5u07jP/UplGdxY3yoaaVUkR+WrAdiGrNFKOIVDqmv
	 ya439KRoClKTLbBEmPUan1Ld9SEu1A/p1rWFgNMogBoP7MIl38Y00sUy+kwx157GGx
	 TVqkyJzoytLqoui6OwXrP9xphiaByMr8WCAQHXY/JbbjUq7ig3nqVv7CZdw0c7jirl
	 wlj8jsZoZIqszYIZefqKjqX3b4C5MWDTKaujaHiMZhNIwm9GBGkpMjpUItwRKcNWKS
	 p6LVx47l3jVNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DB54406BA;
	Tue,  1 Dec 2026 18:21:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EF434E0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7557960A85
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0mNxtH1qR3nR for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 18:21:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8266660A7D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=in/zbkWX
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8266660A7D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 18:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796149269;
 bh=q3V0I/jZkKgEnV84XqTIf4wi6w7nFA0G4Ov/g2pP0V4=;
 h=From:To:Subject:Date:From;
 b=in/zbkWXhVktS3DJF13rbjAVFh8a/eMh99cvNj6Q81cLkZToiFqZOjfkciM5lqGNJ
 0JfPpW1qetFaJ1F7id3jzIyOp1T3br+BbbpVLEDP+UjMjJaIQi0FtcvNn0YsliPF+k
 UPrIU6nIS0JO0X2mM470MuBvkqF4yT/McLsa4/rmDT9RMYvlVmVRC9oIcK9b3Qyop1
 lhCosDBlibBpFZ8oHZ9KqSiHN6NbjzQLfaXfcdfOFiQJC4HjBjN7upkpQIQUGQOTlz
 hjVzDGu0bhbysX9nABQWYOXdxLFHxfq9nHw8gSpmXpsPgNJ0vY4/Duh23aoN3N/YhJ
 pmwM9a4izdp3g==
X-KAS-Sym: v3:f51bdf72230551df:WfUsPrVOjUbX899a+PnDFs/K/iyNIqQbaf66wfHdye70c
 uDN5huU7M1S6rzLtiAdqshiVJJ68p3xWSMNi6NhJ9eUHyI/xVidJKZk2VuztSf+icJdyz11CQ1v
 JWhRhTf3ZvU1qMk5tSkNqPwJOWsPH7Qo5iWBafjdKNdNBOUBL+VVET2eKI5Mq1Fg7OI3FusWC5F
 norNdGq2rMiLUNZCJbXvstP4vKhPhp3Aw6qdVYcOgNvlGPFmXolki0/ohNF7NUi+Ah74erFZ2+p
 KIhgo+ZPkAxY/Yxjvn8Ai/4kzxKQdQ78RsPrNZhGV0IWCE0RAQ846ZBrfyuhycTotD2js6Lw==:
 OCW0o2WTqVU1PdG35oL/fpGjgggncJ2Axh2AP3azrDGkYME8eoUnzLHPQaJflcxXaszXhTSmmwf
 ho72Yvj9InS5VbfRjM020Ljj45lZfO05ABtKY8TNOdeqyADuvyKQ40g9c7PT3MsIAFgx9JBxeF4
 Gq1nlii7pwjxdUOBGPrJE2UMxbkKcwargSnTrDED7gxTKmGVGh80zvK3t1MzzC20usXAGro7Pfj
 C5FjJ1vpSluwEru0LavtbbzgtHScwMtdxhPQVx21iMPlsRn7fvlK4NPLnnVs5TkR5rYF+VvJL0l
 NIjx1+LWWv8C8/xrwdKiXi3YS1k1LO/Pyn+WRoRdRRQGIvFZeM6cusMyz/ulpopqpSP9gWHBjCv
 vriKvdgVKhlAfZ4IYlZO72BZLAdlHSh3xQff8NuzWFuO5IFPG2L5P0XC5jIhftSeCUt+i3Zv9Ri
 Z9rUWOpCEYga+9VGJBZiYltUc3X6nfMLa3peQ0730wXpx0WIkcdXsnnGmpY1ZfJZy84UjMCy8sS
 iInRAJ2hJR3Bb+/rQ6sJNb5b6eKq7gbH7q/UIiSQjDeyx1v2sMM4QRpwbve5TGyqxpgsFI52ryd
 /SM=
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id C0E7AA4C591A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 19:21:08 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:41326)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xYSTU-0000000059Z-0wuB
 for buildroot@buildroot.org; Tue, 01 Dec 2026 18:21:08 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 19:21:06 +0100
Message-ID: <20261201182108.76365-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/3] package/kodi-pvr-hts: bump version to
 22.9.8-Piers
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/kodi-pvr/pvr.hts/releases/tag/22.9.8-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-pvr-hts/kodi-pvr-hts.hash | 2 +-
 package/kodi-pvr-hts/kodi-pvr-hts.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-pvr-hts/kodi-pvr-hts.hash b/package/kodi-pvr-hts/kodi-pvr-hts.hash
index ee2a5d4758..6c050faccc 100644
--- a/package/kodi-pvr-hts/kodi-pvr-hts.hash
+++ b/package/kodi-pvr-hts/kodi-pvr-hts.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  a64a96489c9a11a451889d20307b559f6c9d5444f13482110bc9b725932cbf3f  kodi-pvr-hts-22.9.7-Piers.tar.gz
+sha256  6af6337482cacea9772d02089e0dfa536b092d3ec7f1529456e537aee12f6831  kodi-pvr-hts-22.9.8-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-pvr-hts/kodi-pvr-hts.mk b/package/kodi-pvr-hts/kodi-pvr-hts.mk
index 90d4a1fb14..da2d083d11 100644
--- a/package/kodi-pvr-hts/kodi-pvr-hts.mk
+++ b/package/kodi-pvr-hts/kodi-pvr-hts.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PVR_HTS_VERSION = 22.9.7-Piers
+KODI_PVR_HTS_VERSION = 22.9.8-Piers
 KODI_PVR_HTS_SITE = $(call github,kodi-pvr,pvr.hts,$(KODI_PVR_HTS_VERSION))
 KODI_PVR_HTS_LICENSE = GPL-2.0+
 KODI_PVR_HTS_LICENSE_FILES = LICENSE.md
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
