Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA6B606A335
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NKng/d5O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LWnvGj1J
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E27FB40627;
	Mon, 28 Dec 2026 16:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eEhtST3CLTkw; Mon, 28 Dec 2026 16:10:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 025DA4061F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474248;
	b=U9tin6smtRfDWBePJPMoftsRcxf5YbuxNPPknG5RLm5LGpvdRuUqZhz3U1G6z6IDCClh
	 kAAN9SNy5RpHn+YqETUszT57YNeuQfoXFByhLYqdtMP8S8aLDcl7FBoyhrmWAz1we7Dwm
	 8OAue4tyeuEPfT2MDobFjBPPNb3D5Vg7VA/jUBKEAdfxaAT2aO9fCy/JFzH3yLy/xb+fn
	 2J2WVTfYP8xlXKeAm/7z6aNuMmdqgsR9/P0695DMzyE/ocUGg2gvWV9P98QYrORn5FJ1K
	 0rvq3jyPPIcvmHxMmjYQ33j+TrUdREshIpbtOKqtB/mi3cr7eFIN0/ILQ2gyA5DoxUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=oBYiv1+EeflKSDO5EzcskW501WE8aNZLB/PR6HXaQCA=;
	b=FvgGG518EYRD+tLpTyUWwtVrq5HLdn7jkvWiVYaJ0fCjrG9o5ScLMLw9N8DZENZOejLG
	 qhlhDxl5q/HQrNAFTHTkE/+DlYopO/5La2cP6azSd8SzkQpT9TZqQGKieg2SNF0aJ0yZC
	 xreKfpIDATF12uD7yy4eAAC35LFML5M+/bqubh7u9bx4EwyeEvKxKGhRXrpE5jnzx82aF
	 Z4W9THIpc1UGbkqMSmm+gck8AeE4pKdn60BcUVnlSDszsAL64sCJ5JFTi4AQEPVslbpPJ
	 Fr95VYwQ2jKIEhGfALuy5SlsdhslLAIJb7qbi9mhD2l4ESXBufW5yjHKrZHGKIBxCiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474248;
	bh=oBYiv1+EeflKSDO5EzcskW501WE8aNZLB/PR6HXaQCA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NKng/d5OJsX8FuTVLauzfDxqlfd8AMT0QIKy2zB9XZGLLd6JeBi2Ai8qB3wWeU3ii
	 Udjnpn1xymYT1wkngSyIgH7Fw1txPhkgBZ3CMT/idu6O3/9MbZEjN4dNLWQrfp0g8q
	 ZvvfhbHzBExfRsv5BZ4/ODE/aS04HP9rpTxKmIkfcU/OtrfiLypfb87dId9t/DO2JS
	 lFv3eu5Ho9CZUsuvv0VcXj97HieoLEfoISjLIhgx2PIreB/VhzvFcwjxx2Cdc0maKO
	 1ppTM1PZmtN+Vbaa6IE0uXcGbcLjwTCuGQ4wMSpeJ9Ny+hlnA+yBo3wgg+vY75a+lQ
	 y9auYZP7aX9HQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 025DA4061F;
	Mon, 28 Dec 2026 16:10:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F7D13C4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0628260601
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PoTlLMFJg8iv for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E9BDD60615
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LWnvGj1J
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E9BDD60615
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:41 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDJ1xOyrbLOpziDJ1x6WVJ; Mon, 28 Dec 2026 17:10:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474239; bh=NKqgh3DBa55g6zk2juaiXiUdMVVDH5WPlYHs4RGC49s=;
 h=From:To:Subject:Date:MIME-Version;
 b=LWnvGj1JsHT6Y4ZNkLmcH0eAEBE6f7KNXLlj+jgxtF2FjMC+ctwXxdAJ20RlVN1jg
 k1tsHfx8Z7BY7SpHHMZB+MPKlZ2klCDiDRG1N9Y/2io41nRfufpuIrZJM2OB2XOffV
 PwNGH+fNhdPxD+2g4k79AXsYVZdR1GDHUkOJ+M2UKK4TnDzDWAIirBuiu6khHnXXhJ
 DuEWhA5tJT6pM/emv8PucX1AOwLQnTmzWtGdvZhVZTIOMjDwlgRd3q0KyebVgAIt2w
 07nBHt98pemQkUqLgJ0bkoCPAAEZxviori4Ftpef2bGJujRftYLdWWc89WGIu+qmh+
 ptoD9kFu46l+g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 28 Dec 2026 17:10:39 +0100
Message-ID: <20261228170951.1736495-06-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFgRkCA3UB4q5sztBs2Xgli+kNaZrdQ9l0o5zYVb1301w8sma8Y6rNbUrplYeDvXljIj5H55FAooawitS7sVRU5Jg9vKSudtwDGdEA3agn2vbQE5XR6+
 31+VTNMopBGWy2yDV1PtYNOYAThEsrrSyHKBfbVsYlETWCTXnkXYpTeCxh5Cw2MMW4n9DWc/6m9V267SqwITUDvSi+jeKkSHaD1NwRrCUpxDV2nUZ1JmhaXl
 g1NMk8ivwS+u9a0YtLsdl6XHhqs6NdkUhWg37uYHxkk=
Subject: [Buildroot] [PATCH] package/rtl8723bu: bump to version 2026-12-28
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This version fixes the build with Linux 7.4, which removed ndo_do_ioctl
from struct net_device_ops and changed the cfg80211 key ops to take an
enum nl80211_key_type instead of bool pairwise:

os_dep/os_intfs.c:645:30: error: 'const struct net_device_ops' has no member named 'ndo_do_ioctl'; did you mean 'ndo_eth_ioctl'?

Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rtl8723bu/rtl8723bu.hash | 2 +-
 package/rtl8723bu/rtl8723bu.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rtl8723bu/rtl8723bu.hash b/package/rtl8723bu/rtl8723bu.hash
index 45f4a89d46..e998272e08 100644
--- a/package/rtl8723bu/rtl8723bu.hash
+++ b/package/rtl8723bu/rtl8723bu.hash
@@ -1,2 +1,2 @@
 # Locally computed
-sha256  2228166a750636dbe4a5b02f3649cefb5062b72de75eea56b5c8e0b5fdf5b955  rtl8723bu-05a415476b4d07cd917040df061ed71c1d346d1f.tar.gz
+sha256  e913f704baa9fa5058c1cb28b8ff81ef34d642a0c2e41f05dd9ea98bfed8260d  rtl8723bu-59e6062777e3a2c0c5a9124f294e4ad15380b037.tar.gz
diff --git a/package/rtl8723bu/rtl8723bu.mk b/package/rtl8723bu/rtl8723bu.mk
index 7a7c350a62..e72a87610a 100644
--- a/package/rtl8723bu/rtl8723bu.mk
+++ b/package/rtl8723bu/rtl8723bu.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8723BU_VERSION = 05a415476b4d07cd917040df061ed71c1d346d1f
+RTL8723BU_VERSION = 59e6062777e3a2c0c5a9124f294e4ad15380b037
 RTL8723BU_SITE = $(call github,benetti-engineering,rtl8723bu,$(RTL8723BU_VERSION))
 RTL8723BU_LICENSE = GPL-2.0, proprietary (*.bin firmware blobs)
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
