Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4FE606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FQWVj8Lr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=azOuHA9J
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1AA7560703;
	Thu, 24 Dec 2026 18:02:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BmamRSZ0utUd; Thu, 24 Dec 2026 18:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C39D760A7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135320;
	b=YWz9adur1EM42aiM5ffeObDdMpPfGIOnc1sfIshFaIXaKgneIsQUWQEZDFFb1YTidkZh
	 7u7r+wYSR/qJVtZQ3vm3viDIb1u2NdgP922Z940lAN5NgnhT5PJR7Z/5NpF+m7TSJSNVe
	 eQC6AbepyRejGm2uHyqzx8zTKczoZcL9G5503Ycp+sZhU7PvepCejO0f+ZjVTeSgNbEYp
	 3ME00LOwd54TDjEkS4lNgoBoLv7VFmFtBLDdjG9p+BO3yx+HV7WjSjDWm/pMlI9N5Mp+P
	 fDwYeG8Y8vCLjWTHAVteiZtPn3t/4CD0JDD6aQTIvwkujiNuHe/PrG2ZB7CU/MP/N2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135320;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GxIiTe1uJCAyKTCNcoqihiDX/dpgxXy6j5CKAofahus=;
	b=hdfniahd6DRk4lqiAMTQ5IqZbAESsHir8rjGOeWC52d00gQJCs7amSPj4wxWflB0o0HK
	 dUAX5qoK0/u8JCdF2uGQ8P2pCVXELh0EcGUiDv1lHf+6p5RcAzG5gM6VoOVTe/eu7+8NT
	 xfVdvYvUtYH75OVIvzweIfpPjSuGWL1H7bG5Ds+PsPfc7ymAloMb9SonIhA4wT8+k/GiU
	 JOVI75vhoYnLo+PXOxfYoIE81qC6BWAlEJ4Ass72mWf30p5bMXeQRvfPDA+QIxnGgIQ3/
	 eYWZ4axuoimQMQsRY3PODJwAIxN/pGiXNQsBzRuGTLW1BMaXAFVN4f59LdMCpOH3ePw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135320;
	bh=GxIiTe1uJCAyKTCNcoqihiDX/dpgxXy6j5CKAofahus=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FQWVj8LrKf1Cu8DB4WPjT7uqlKwHVTgG6d/U4MuGmiSeJFwXt003jbK30ejxoNJOO
	 5+wS9GiLHZuUVuoIfPDvhOKRV4nzBxBiAuUZYR2ZlvVYbQyf08BlmbEXF1Cu2maNDb
	 YkhPVop8baEglQzGWKD1IIPktO2EaCoQl+iXyf/niIQD5c4bV8Y0s2of7/n2JUajtz
	 pPPK31lmeGxzsZcL9vz30+wsOMG7Hi7YqwiMH7q6gpszgM7k4Vvlu327ebSvB9XTVp
	 M1VQZjOYGvOSAAi6f6yJcbf88hEyAbnx9I+P6zbu3EG2kDY5ou7SEpUo+nCKtZ7MTw
	 +QHITcRHe+Qdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C39D760A7C;
	Thu, 24 Dec 2026 18:02:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EF5AB75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E138580EC7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5t4WtFtyNXcv for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 40A0F80EBC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=azOuHA9J
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 40A0F80EBC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8SxRf5bFTWRgn8SxBSXb; Thu, 24 Dec 2026 19:01:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135312; bh=hYBKfKDTAcPK/u3pzfMX3ugcD8Is3xPvAFFKE49HzoE=;
 h=From:To:Subject:Date:MIME-Version;
 b=azOuHA9JsqpzTSfBAeIgCoAexpneMkfF4QVT3iQYj4mGMVEVHojM9/OTNBnFaf11W
 C1bQGP+n6i6Uq/PbvYYDcrZcYrPVUOPv4r6AfAJD6+oN4GthmEVmCUt4woDuRZqPNh
 FC4ruGiJNd+Co+Ob362HAwQF15PNBAnay4GZ6RtBMhaoq6Jp0GprGbKQVbd95RJ1/T
 XdKzAOzgahOUgQYMk3j1JuDpVk//cbC14niaoa7SeE9nAhuW+Bj9lcqJCsqWKP2rHH
 /pA62Spp5Ox8dc3zcECX/Y/j6y5hGWYhZkhmCEXIys1VHNFtHwQOigxDAk0gnupLPW
 1GShsIEqjfgng==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 19:00:55 +0100
Message-ID: <b537154e44b202b6c6df170b5be049b3b35d95bd.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG8u37KqBlJ44bKm9ykxsRZqSdnj5KwRywP+MXBDaNaqKdAtR4Zsa7ZAYRkiexesu4ex4wWv6HQ9KsZI4LnGG8EGuaka0OGh1VIFIBRswxvyR0ofNDHZ
 RvF8RLcbb459/D8zv/Hc1gwPQGJJrwTEUCnGJ/JGgeHu3Qixs973yHrVpv0snI5UH1FAD8Zmwrse56BKfRvW6fgqJB/Nq5iCeRTq00NNpZjaxrziVTKYU0oe
 /KR3m2pLzbnx1KAEvOlOCA==
Subject: [Buildroot] [PATCH 07/11] package/sunxi-cedarx: fix build with GCC
 14 or newer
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both 32-bit ARM adapters return a pointer from mem_get_phy_addr(), which
returns a u32. Convert the address explicitly to fix the integer
conversion error exposed after restoring the download.

Fixes:
https://autobuild.buildroot.org/results/f5abaf128e717a97967b28a51be16941e8eafa2f

Fixes: a25b48ce6b51 ("sunxi-cedarx: bump version, improve EABI support")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
The upstream change has since merged as
https://github.com/linux-sunxi/cedarx-libs/commit/1e90a31fa721f547b608f6fde211096bc5063e1e

 ...-convert-the-physical-address-to-u32.patch | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 package/sunxi-cedarx/0001-libcedarv-convert-the-physical-address-to-u32.patch

diff --git a/package/sunxi-cedarx/0001-libcedarv-convert-the-physical-address-to-u32.patch b/package/sunxi-cedarx/0001-libcedarv-convert-the-physical-address-to-u32.patch
new file mode 100644
index 0000000000..065907377e
--- /dev/null
+++ b/package/sunxi-cedarx/0001-libcedarv-convert-the-physical-address-to-u32.patch
@@ -0,0 +1,37 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] libcedarv: convert the physical address to u32
+
+av_heap_physic_addr returns a void pointer but mem_get_phy_addr
+returns a 32-bit physical address. Make the conversion explicit
+on both 32-bit ARM ABIs to avoid an error with GCC 14.
+
+Fixes: f277c1c729f2 ("linux-armhf: import lib for ubuntu armhf/neon/thumb2")
+Fixes: c863404d21f7 ("libcedarv: Add new linux-armel sources This version is dated on 2013-05-20.")
+
+Upstream: https://github.com/linux-sunxi/cedarx-libs/pull/9
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/libcedarv/linux-armel2/adapter/os_adapter.c b/libcedarv/linux-armel2/adapter/os_adapter.c
+--- a/libcedarv/linux-armel2/adapter/os_adapter.c
++++ b/libcedarv/linux-armel2/adapter/os_adapter.c
+@@ -68,7 +68,7 @@
+ 
+ u32 mem_get_phy_addr(u32 virtual_addr)
+ {
+-	return av_heap_physic_addr((void*)virtual_addr);
++	return (u32)av_heap_physic_addr((void*)virtual_addr);
+ }
+ 
+ //*******************************************************//
+diff --git a/libcedarv/linux-armhf/adapter/os_adapter.c b/libcedarv/linux-armhf/adapter/os_adapter.c
+--- a/libcedarv/linux-armhf/adapter/os_adapter.c
++++ b/libcedarv/linux-armhf/adapter/os_adapter.c
+@@ -68,7 +68,7 @@
+ 
+ u32 mem_get_phy_addr(u32 virtual_addr)
+ {
+-	return av_heap_physic_addr((void*)virtual_addr);
++	return (u32)av_heap_physic_addr((void*)virtual_addr);
+ }
+ 
+ //*******************************************************//
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
