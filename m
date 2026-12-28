Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A4A606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RqGJcFcN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=X9UpknHM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBD5B80AF5;
	Mon, 28 Dec 2026 16:10:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cjd6D8z4ULr4; Mon, 28 Dec 2026 16:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1286380AD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798474219;
	b=DLfKHFhderq5GpgvOzQdPhqww7f2I2Eg32o8gB4k/CXcsCXtC2qktoi3YaKOND0CQDl5
	 gOsmsQLM7rLA6wIULzrwuFOdRHRLEruWNSXGauUFZpJYYO1DjcUZxU5nyx/eYaSJrzZCk
	 ZrrmpJuWLsgUt6m7uq5NyMXNzfCvGvb4LJ63JV2p94luU+6GdlyTrmoRwfyNargmvCDCv
	 euWgBoT9FOjJZLeL3y1z5GkW8RS4qV35dNkwp+IrsJOXLjNU6jacTgFi4XOmnO4H7y84d
	 YTmlhdPC4WlDGWH2uVqjsLuFhHsFZYJDn1iaxMObHMVr6T5DlwJZo8YzaUoT0dNewmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798474219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1o39QEmGEUlmpax+vaG0RdA83JySIan199TaCv+/0Lo=;
	b=ndR3Qi3lpGyqLPP71ycdiwwoN6w3rlmJaBJ3hKx/heztOADsaCn1FrJkXubUUgddWQ+y
	 taxPTDWvJNIXpy+giL7MDCAb2jUr0ETpk+jE6u3klNRSOMHmwpSXEWBZ05aiJDPOKVJx6
	 3/O0+y+tR0OIyExdfMOCIhdmVaYzJBU/kiKEN1m7Cii/8FGZ3ggb+wCwAEFPee8K4cXiE
	 Jt9QMsV600DLghrNo1hM1jseaU1cljsVHLNxzc5+xVP/1Nrh2NaJZpa2M3PymQBEwX2Qw
	 eKtR8WMmOo3otR9uzu31hDojc9RJXUe6XKIrozh40eZtbCVUDAdDNz1WdvuKLwLCeAQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798474219;
	bh=1o39QEmGEUlmpax+vaG0RdA83JySIan199TaCv+/0Lo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RqGJcFcNK4TCECjhwBgapjwXGZ3JMTi6YbgYTsumF7SyujMNNne1piWtu/ssY1rit
	 SftYEna3tkLVf5RHaTVOOUetCXKD/nTHKm4ld62cZjOpTKQMU8dV8St/4vNpIISJAG
	 vibEtOhzWZL4d+pFBLmeYmGBrwOhGtUcmFcOrqqXfRB49lY3S2xzQ9thvKPyMC+pIj
	 iv7mRvscf+rGffFmjZKR9iO15J6A6YN2BD4W3kjoto41g2iz3pdQOHCwQHncQqwJHm
	 sw47CbmUMuvHia46fbIF7h2RGtWSj8KpvGs7dYWmFzalExQOkDRW+dgQ+UU7KIaqkz
	 l0N2sd+eTpeTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1286380AD6;
	Mon, 28 Dec 2026 16:10:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 171662FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F06BB40135
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HSuFzTdnsOtv for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 10BE540144
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=X9UpknHM
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 10BE540144
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:10:10 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iDIWxLFJ4FYYXiDIWxZmnL; Mon, 28 Dec 2026 17:10:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798474208; bh=mL1VMbYz0xVemhO2dhpNAQpRmQ9rJlJAFo3fnON2zzg=;
 h=From:To:Subject:Date:MIME-Version;
 b=X9UpknHMvQ6pNBCqZW8v3NT7JU/IBfu6W0ZHGU84DeRy7KuCRZnXS9xI9Elo+RDco
 iOrgeWC+fVoDJX/xPAt+XjAaW8On1XF3DWz4M3rshRTUPT4Q9uARQLn5Eo1csNK5at
 eqYcgYrbzJCpjksIlzdTPORSKAMVx624kiVbFQXmhmIBDdprREHuIHpIQoRd5CcDMA
 xA4p9YSUkjFdMvtWJnO3wVJz7lxDGZYv0oVzwRsMmA1VIY+IZKTBPyflCmPjUgvSx5
 IKZvUyov5arcv/fr3C0jm7IMYba9ISSeyutM9yRW9Bta4opGFVyobHhWrUG4PevZWf
 c8mu6EtbKxu6Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon, 28 Dec 2026 17:10:08 +0100
Message-ID: <20261228170951.1736489-04-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfELRpSMnhJO01lC18+wPyoY6K5E3hImi9lNmT1h7gTmDY+3k0R+U/mGGN32JD7x961Au7qY+90wqbhKzsj+ot3PvX01L0CRb6wuMIJHiUCEd68oZLdIB
 8c4NXYpdA/ue1ngYCkklQJlrsaM/vt5KFv8bu11vXWXhUVK/dNknD+Z0KgFFWloY1uSmpwBv60XiEf1gaM/HWHJdvMj88kgscWOPjYG4mKS8Pa/WsNmWM8aI
 BYshY7itghwxoyUZBB5Dp9R/934q0vLx4+QM7pz+1B7+y7FiuCwxDqnMifAl1Y1ICG1luySgp+tKh+i/EEfmYw==
Subject: [Buildroot] [PATCH] package/rtl8723ds: bump to version 2026-12-28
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This version fixes the build with Linux 7.4, which removed ndo_do_ioctl
from struct net_device_ops and changed the cfg80211 key ops to take an
enum nl80211_key_type instead of bool pairwise:

os_dep/linux/os_intfs.c:1143:30: error: 'const struct net_device_ops' has no member named 'ndo_do_ioctl'; did you mean 'ndo_eth_ioctl'?

Fixes:
https://autobuild.buildroot.org/results/d3bb34345a0f20df199a170dc5c4eacdf88d3627

Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rtl8723ds/rtl8723ds.hash | 2 +-
 package/rtl8723ds/rtl8723ds.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rtl8723ds/rtl8723ds.hash b/package/rtl8723ds/rtl8723ds.hash
index 8557414e0e..ac5b3a9e6d 100644
--- a/package/rtl8723ds/rtl8723ds.hash
+++ b/package/rtl8723ds/rtl8723ds.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  e0cd998331f37d4ec5b18df695638ff9f3c2c564bcea936b55ef4b40d9c4613d  rtl8723ds-83191afe47af29d622701bab24020e2dc8b0fc48.tar.gz
+sha256  61fd12e957798e9a0ef59a7af106792cefb50f1e14a2fc6654f764b1cd98d082  rtl8723ds-20fa0db515d2a7c27cedc40eb4ca77d99a2117ed.tar.gz
 sha256  cd5c66af63b509ccd75ec85fee41b6e5cbb77cd6bf9392a54900acc0f02be4a6  COPYING
diff --git a/package/rtl8723ds/rtl8723ds.mk b/package/rtl8723ds/rtl8723ds.mk
index 8dfda059f3..0bc8c34440 100644
--- a/package/rtl8723ds/rtl8723ds.mk
+++ b/package/rtl8723ds/rtl8723ds.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-RTL8723DS_VERSION = 83191afe47af29d622701bab24020e2dc8b0fc48
+RTL8723DS_VERSION = 20fa0db515d2a7c27cedc40eb4ca77d99a2117ed
 RTL8723DS_SITE = $(call github,benetti-engineering,rtl8723ds,$(RTL8723DS_VERSION))
 RTL8723DS_LICENSE = GPL-2.0
 RTL8723DS_LICENSE_FILES = COPYING
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
