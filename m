Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8CA606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VgNFx+LU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WIpTQuga
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B5BE605D4;
	Thu, 24 Dec 2026 18:02:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xM0DV45K3cUF; Thu, 24 Dec 2026 18:02:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E0F5460A89
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135327;
	b=rc8ac0P1u7Tho5VG2zfVNN/dAUiSSE48hNxCr+rOGp+HGqD1+uvIZq3knjJJXWTsVHGB
	 ZdDDXo0Th4nP/Q6/6R9vqRUUs3YfjHfY7IP1tPFi5FT4fCNA822uX9WxF2pPwvOsmekD9
	 moMb+y4vPvo6wSngZP3JZYTON62Cqn2pL+IMBPpGvTAYK0J6rbwz87dEDHzq1S4NPMnaN
	 UVdDepNurl+qaE6fzWUhYsYRIJeOjQ/FoAgHp7NxikYPlcoOINaDSy/f/YFH6mpUP7l5p
	 6Kflujm/j36QkRhDjr7z8Zm0+X1/UZoFugb+4sKjmMlrkKHqTuwAh6cnG7IBfldZFjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135327;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ErvV/HuoDJ2KkKpfB7xEnFnnKfJcc5WrRvD+AECkNT4=;
	b=K+HY9YFvqJXUj2tAduKznRFii2uh8u/VsepY9v9hvoKz+I19yNbg+JFO+dH4x2f+NMro
	 St4vddWB9qCx/m8GzZNzYhXFki2nrhiMGqp7UyeQ8x/QjzvG1yxG8MnVasACWdZyEW001
	 KHNq36uamP8qhAwAddfwhpIqEl65wSOKLKV5mcLosHm4NL0oJV2CmMiU7mMLvIANdRDWg
	 oGlIkpeLiNT8L4GUrevBE9cPu8JFsYQr4eNixLHarEofeb0EnzDmVkLs6hUD7nwAao7UI
	 TQarDy2PzbN6lJHdLkSv96d5dN/em7eEiadKwuEAal5YqRlJdJPEwm8cIRGMwFSNvYw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135327;
	bh=ErvV/HuoDJ2KkKpfB7xEnFnnKfJcc5WrRvD+AECkNT4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VgNFx+LUzb+cEMvGyO4PIN9w+d6VONFPkbA5GMjv1iUhnA6FXGGeptCqotfYW1GWG
	 CqmUHj4VZ6ji5cjze2nZUEAtJlN2CeyRILgcfg+Ws0bypi6kJXi8eI8kvyvvdVUQSH
	 c5FqLS1MDddABNDC0t7IKODjTaJ6CsVz3UfrKg7Hmex7MtOaYbDHCpZ0y3tjVjCMeE
	 GTE2xioi/glcPA5Z0O7lZwdQkQEcEkm53ZXwUi6cDqW3qaYvBRvljplDEI4YGrWNQq
	 JBJoN2AlA625srPrFGMibuscKKbXkbLCY1QDc4ritet3XoW/Lkv6QOH24fmhTZsGEp
	 BTH5AKkzf7PdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0F5460A89;
	Thu, 24 Dec 2026 18:02:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DF992F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:02:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1438D408A5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CmjQXAdbmKk8 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C20EB4074A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WIpTQuga
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C20EB4074A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:02:03 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8dxRfAIFTWRgn8dxBSZO; Thu, 24 Dec 2026 19:02:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135323; bh=CSgcSM4Rr+X7ymALhMEgdPFa13kFLqNfldA2qN3oN58=;
 h=From:To:Subject:Date:MIME-Version;
 b=WIpTQuga8On/q1myh/KJ1rAXh/e+bOg/dF2sytqU7JgdKlg4wX9ShiZNYVBq/sT9y
 jCla3P58bc9ypDL1rfR/9Q52HlYJBcHlONhdswOfxEGYuZ9zwcBOaAN6w58h6/s+oC
 SzzJMtcO85iQW7q5FBN2OOossjiXYxV9ghDc7X/ROzf4Ubbn2bwZcauytqRonWgUSc
 epDA2hHJ+Mkn6IM6ha4yC27B2k6BYob0jrhZYm/minMbA2o2WtkyIhRu6NA0XoJamg
 Ddxm4uA700F2ZUjUVRhNEZR5STlhvRkJU8Wa83dlH5DmK3k+/5OWF7pQlhGlBOfST+
 x9v5Y+oHCp7Pw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Sergey Matyukevich <geomatsi@gmail.com>
Date: Thu, 24 Dec 2026 19:00:59 +0100
Message-ID: <3f8f5da5ec68ea39122aa85d90171e8cffbd153b.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCth5H15eC0PSSTvDCfMYqvrEK8D01C6FRZ+8l62z5oaO9AkwXnGjtIYQQCGKxntYcPE0H3ephuAbRZ84yPgdn269X4e8Akcvwse7B5U8ynKyQa1bf3t
 KIwZxO7lo0T+J/kaXkoy6rK/FhKw5O0iJJ6QbfLN2dyhV7xV3cjIH0vtn5or14F61gS8a9B6WPR750tUlcubR3dihCa8YR3vgVv/21ZRQyzAvIxdDcTiWMzs
 mGG7LF8r1ZIGuPLkviAmcntvT1LeHlvPog+p5EMN27U=
Subject: [Buildroot] [PATCH 11/11] package/rtl8189fs: fix build on PowerPC64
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver defines get_ra(), which conflicts with the instruction
decoder in asm/disassemble.h on PowerPC. Adapt the upstream RTL8189ES
fix to the RTL8189FS branch and rename the helper to rtl_get_ra().

Fixes:
https://autobuild.buildroot.org/results/6599c43a12128e240b8920c086cce18aac3fd6ab

Fixes: 90e829e0fdf3 ("rtl8189fs: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0001-Fix-build-failure-on-PowerPC64.patch | 112 ++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 package/rtl8189fs/0001-Fix-build-failure-on-PowerPC64.patch

diff --git a/package/rtl8189fs/0001-Fix-build-failure-on-PowerPC64.patch b/package/rtl8189fs/0001-Fix-build-failure-on-PowerPC64.patch
new file mode 100644
index 0000000000..e28d608bab
--- /dev/null
+++ b/package/rtl8189fs/0001-Fix-build-failure-on-PowerPC64.patch
@@ -0,0 +1,112 @@
+From c7bf7590bc0d7252005fd0496898ad420a85e1ae Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 27 Feb 2023 09:12:39 +0100
+Subject: [PATCH] Fix build failure on PowerPC64
+
+get_ra() is defined in Linux kernel for PowerPC64 architecture and it
+conflicts with local get_ra() definition so let's rename local definition
+as rtl_get_ra().
+
+Upstream: https://github.com/jwrdegoede/rtl8189ES_linux/commit/c7bf7590bc0d7252005fd0496898ad420a85e1ae
+[Giulio: adapt to the rtl8189fs branch]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ core/rtw_odm.c                | 6 +++---
+ core/rtw_recv.c               | 4 ++--
+ hal/hal_com.c                 | 2 +-
+ include/wifi.h                | 2 +-
+ os_dep/linux/ioctl_cfg80211.c | 2 +-
+ 5 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/core/rtw_odm.c b/core/rtw_odm.c
+index 54d3a12..a2b0f22 100644
+--- a/core/rtw_odm.c
++++ b/core/rtw_odm.c
+@@ -273,7 +273,7 @@ void rtw_odm_parse_rx_phy_status_chinfo(union recv_frame *rframe, u8 *phys)
+ 				RTW_PRINT("phys_t%u ta="MAC_FMT" %s, %s(band:%u, ch:%u, l_rxsc:%u)\n"
+ 					, *phys & 0xf
+ 					, MAC_ARG(get_ta(wlanhdr))
+-					, is_broadcast_mac_addr(get_ra(wlanhdr)) ? "BC" : is_multicast_mac_addr(get_ra(wlanhdr)) ? "MC" : "UC"
++					, is_broadcast_mac_addr(rtl_get_ra(wlanhdr)) ? "BC" : is_multicast_mac_addr(rtl_get_ra(wlanhdr)) ? "MC" : "UC"
+ 					, HDATA_RATE(attrib->data_rate)
+ 					, phys_t0->band, phys_t0->channel, phys_t0->rxsc
+ 				);
+@@ -389,7 +389,7 @@ type1_end:
+ 				RTW_PRINT("phys_t%u ta="MAC_FMT" %s, %s(band:%u, ch:%u, rf_mode:%u, l_rxsc:%u, ht_rxsc:%u) => %u,%u\n"
+ 					, *phys & 0xf
+ 					, MAC_ARG(get_ta(wlanhdr))
+-					, is_broadcast_mac_addr(get_ra(wlanhdr)) ? "BC" : is_multicast_mac_addr(get_ra(wlanhdr)) ? "MC" : "UC"
++					, is_broadcast_mac_addr(rtl_get_ra(wlanhdr)) ? "BC" : is_multicast_mac_addr(rtl_get_ra(wlanhdr)) ? "MC" : "UC"
+ 					, HDATA_RATE(attrib->data_rate)
+ 					, phys_t1->band, phys_t1->channel, phys_t1->rf_mode, phys_t1->l_rxsc, phys_t1->ht_rxsc
+ 					, pkt_cch, pkt_bw
+@@ -407,7 +407,7 @@ type1_end:
+ 				RTW_PRINT("phys_t%u ta="MAC_FMT" %s, %s(band:%u, ch:%u, l_rxsc:%u, ht_rxsc:%u)\n"
+ 					, *phys & 0xf
+ 					, MAC_ARG(get_ta(wlanhdr))
+-					, is_broadcast_mac_addr(get_ra(wlanhdr)) ? "BC" : is_multicast_mac_addr(get_ra(wlanhdr)) ? "MC" : "UC"
++					, is_broadcast_mac_addr(rtl_get_ra(wlanhdr)) ? "BC" : is_multicast_mac_addr(rtl_get_ra(wlanhdr)) ? "MC" : "UC"
+ 					, HDATA_RATE(attrib->data_rate)
+ 					, phys_t2->band, phys_t2->channel, phys_t2->l_rxsc, phys_t2->ht_rxsc
+ 				);
+diff --git a/core/rtw_recv.c b/core/rtw_recv.c
+index 4c5a7ac..bbe8b42 100644
+--- a/core/rtw_recv.c
++++ b/core/rtw_recv.c
+@@ -4663,7 +4663,7 @@ void rx_query_phy_status(
+ 	wlanhdr = get_recvframe_data(precvframe);
+ 
+ 	ta = get_ta(wlanhdr);
+-	ra = get_ra(wlanhdr);
++	ra = rtl_get_ra(wlanhdr);
+ 	is_ra_bmc = IS_MCAST(ra);
+ 
+ 	if (_rtw_memcmp(adapter_mac_addr(padapter), ta, ETH_ALEN) == _TRUE) {
+@@ -4803,7 +4803,7 @@ s32 pre_recv_entry(union recv_frame *precvframe, u8 *pphy_status)
+ {
+ 	s32 ret = _SUCCESS;
+ 	u8 *pbuf = precvframe->u.hdr.rx_data;
+-	u8 *pda = get_ra(pbuf);
++	u8 *pda = rtl_get_ra(pbuf);
+ 	u8 ra_is_bmc = IS_MCAST(pda);
+ 	_adapter *primary_padapter = precvframe->u.hdr.adapter;
+ #ifdef CONFIG_CONCURRENT_MODE
+diff --git a/hal/hal_com.c b/hal/hal_com.c
+index 10d3853..5122a4d 100644
+--- a/hal/hal_com.c
++++ b/hal/hal_com.c
+@@ -13218,7 +13218,7 @@ void rtw_store_phy_info(_adapter *padapter, union recv_frame *prframe)
+ 
+ 			/*RTW_INFO("=>%s WIFI_DATA_TYPE or WIFI_QOS_DATA_TYPE\n", __FUNCTION__);*/
+ 			if (psta) {
+-				if (IS_MCAST(get_ra(get_recvframe_data(prframe))))
++				if (IS_MCAST(rtl_get_ra(get_recvframe_data(prframe))))
+ 					psta_dframe_info = &psta->sta_dframe_info_bmc;
+ 				else
+ 					psta_dframe_info = &psta->sta_dframe_info;
+diff --git a/include/wifi.h b/include/wifi.h
+index cc67bb5..5f368dc 100644
+--- a/include/wifi.h
++++ b/include/wifi.h
+@@ -456,7 +456,7 @@ __inline static int IS_MCAST(const u8 *da)
+ 		return _FALSE;
+ }
+ 
+-__inline static unsigned char *get_ra(unsigned char *pframe)
++__inline static unsigned char *rtl_get_ra(unsigned char *pframe)
+ {
+ 	unsigned char	*ra;
+ 	ra = GetAddr1Ptr(pframe);
+diff --git a/os_dep/linux/ioctl_cfg80211.c b/os_dep/linux/ioctl_cfg80211.c
+index 6549974..a7f6170 100644
+--- a/os_dep/linux/ioctl_cfg80211.c
++++ b/os_dep/linux/ioctl_cfg80211.c
+@@ -6247,7 +6247,7 @@ void rtw_cfg80211_rx_p2p_action_public(_adapter *adapter, union recv_frame *rfra
+ indicate:
+ #endif
+ 	#if defined(RTW_DEDICATED_P2P_DEVICE)
+-	if (rtw_cfg80211_redirect_pd_wdev(dvobj_to_wiphy(dvobj), get_ra(frame), &wdev))
++	if (rtw_cfg80211_redirect_pd_wdev(dvobj_to_wiphy(dvobj), rtl_get_ra(frame), &wdev))
+ 		if (0)
+ 			RTW_INFO("redirect to pd_wdev:%p\n", wdev);
+ 	#endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
