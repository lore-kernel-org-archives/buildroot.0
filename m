Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24947606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SeNH8kow;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KJqUzryK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 002B260649;
	Fri, 25 Dec 2026 14:13:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b230zHnJdHgx; Fri, 25 Dec 2026 14:13:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C1B9D6064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798208001;
	b=h81wxDaO8C0RqhIcYbtxrGTWAnGhdq1OJXISCoSk1ANaVO2eCtDj/bnvf50nYQ9LQps2
	 4INjteHgYaG1x1jJGgFeoPvSnics5dXorFPx+PFHjNUmpCsmch6smbgU+GMQV61d1chyb
	 g83F/stZ5vZRZLrYrdRu2SYGATUDocQAhzgAQdN6kZzLe2fTHiIsdkrXipB36ca5hRiyI
	 13jU88EmAUoYmFiZwBkU9nVC8CcDt+9QwZ2Y+hnOiwrLeU2taCYvpHBLQDoTdgBn2mBoo
	 0CDDHX587d58c9AgSYrrBAr8noeW/4or5Ru7KuFZZn30B75aFgPcwXVWf+5ew6EH+Fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798208001;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:From:Date:Cc:To:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=UF1XT6gdQhzD7UW4dhZ0LhshduLUYM8QIIbtSd+woSU=;
	b=WBbXjqlhqmULikZgQfaRQz6iMFA+5QaD8gIYkYFdBNuk8YWHyidXnWqzxRJWexCgO13T
	 4KvubKfiBPISN9wmf/oRPup6T0rirghqRh9O3vcsB6/Od543dv895PVo+6i3DSi1bt35W
	 rZk+RQq2J/dfdZV7KCkrpLnDJji/d9Irc9jBVpZkokJJ0CyRtm6JB48ojdk5Sv6xgVTff
	 4MhLJvt3evrMbMs3oNv3HFqMH8uP5yrwLc1kUNz7/idXlsRBebmU9MrMPeuKOUC0EnECG
	 pe7xCplIuEAp/tBHbqRQt6iCgERDqFlUUYoVt1t5SuOxj1IWBRoLnL0HYkpZfmb514w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798208001;
	bh=UF1XT6gdQhzD7UW4dhZ0LhshduLUYM8QIIbtSd+woSU=;
	h=From:Date:Cc:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SeNH8kowfXct8csCajuDgsPJzLmoTQs2Dph71Alevyi8Dp8aPUE70X0UsoxXQkHQq
	 rBDZIRGp3KKCgEAv4FroFbi883ppPvkCRUT/PqBobT24Dd1FW9FT1fcIf5G+t3TQT4
	 3mNPq9zpWrshNCxdFYOGrcG11QdrSlKEIyF2vgN90RQcq+ExLcf6iGuGUABozNseqL
	 bUJptWj6UxiYhRTnac1ZDbLQ/JmRLRr682RgaQvqixl8y2noEEMSuW9ie4bUdPgEsq
	 BATMDkcZc+TIH8c/EnIXNqdBh60A+sUqSSEa6vMk+FVy8fgOU4sxFv9Z431aN30eTM
	 fph2UkYPMq26w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C1B9D6064A;
	Fri, 25 Dec 2026 14:13:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B44BF389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A622E400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M-FrOxP9ZdFx for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:13:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AAC5440079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=KJqUzryK
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AAC5440079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h62hxxdSUct6mh62ixFMgk; Fri, 25 Dec 2026 15:13:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798207992; bh=ZY7u3m/rExHssMtQYBJpAuYZ/zOQumlYGRBZd+WmZZ8=;
 h=From:Date:Subject:To:MIME-Version:Content-Type;
 b=KJqUzryK5fhlDgjc/RZSFTDBM7Bnrww8+U1nhFzSOV8uN85I7QU0Wju/xZDhacL5D
 ke+F4z1L0S88XGZnSeixolQiLAsWS1hQf7JMM1BJzSn+WG1alXiHFOv6CWZhOfGtIX
 NcyrnaZPpJ7SIqtCbQdl3ow7smaQOYP1iEbaLKeZjyWncam7E4csfTi7uvAsvY4o4O
 LhKT39cYB/OgObWjHwIv21axE98BlWMSGLyn5F3TYoq1tA0s0kA+OAIbyC3CWUv6yd
 ex23feFWXBi8LqS/1vN7y9tV6vd3+Av0w1zyWkwV1daGVOn3jLAum3sJWCqI1yFUbe
 OriZgnJ+LlwkA==
Message-ID: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 25 Dec 2026 15:13:00 +0100
Cc: Christian Stewart <christian@aperture.us>
To: buildroot@buildroot.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIm4UINKXUSyoFwtOJARljnDUHmtYDBHriRxGX8JX4YizepazMeEr6o3e89UvquGo5j5sYuXZ6pWOqGe7g5V4W1KHIN2pZRUBydCano2VY+kKQyv0F/c
 XT9wpyNd5clBfgejln4XVRVkA1xpTWXQert2n95WOw5xwm40F8/MGjDAy43zpZu0XlDW9NjIlsk8RqYozUtbJT+KSvo8qktvQPiCVxppbp38bXaSo62R2wdS
 QC6mEh0ZUDN8CjTf8hpO9O4MkKbNP1eZUIF88nKqZ60=
Subject: [Buildroot] [PATCH 1/3] package/rtl8821cu: fix build failure with
 Linux >= 7.1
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux 7.1 hides the flexible arrays of the PPPoE headers from the
kernel, so the build fails with:

core/rtw_br_ext.c:92:50: error: 'struct pppoe_hdr' has no member named 'tag'

It also changes several cfg80211 callbacks, and so do Linux 7.2, 7.3 and
7.4. Linux 7.2 removes strncpy() and Linux 7.4 removes ndo_do_ioctl().

Add the 4 pending upstream patches, one per kernel version.

Fixes:
https://autobuild.buildroot.org/results/fe57c0c3dacc76591e294faf083e0008a29215df

Fixes: cbe867b895d1 ("linux: bump latest version to 7.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Build-tested with Linux 7.3.11 (powerpc64le) and Linux 7.4 (arm), not
tested on hardware. This is needed on 2026.11.x too, where the autobuild
failure comes from. The patches start from 0002 because this pending
patch already adds a 0001:
https://patchwork.buildroot.org/patch/4972/

 .../0002-Fix-build-for-kernel-7.1.patch       | 354 ++++++++++++++++++
 .../0003-Fix-build-for-kernel-7.2.patch       |  86 +++++
 .../0004-Fix-build-for-kernel-7.3.patch       |  84 +++++
 .../0005-Fix-build-for-kernel-7.4.patch       | 119 ++++++
 4 files changed, 643 insertions(+)
 create mode 100644 package/rtl8821cu/0002-Fix-build-for-kernel-7.1.patch
 create mode 100644 package/rtl8821cu/0003-Fix-build-for-kernel-7.2.patch
 create mode 100644 package/rtl8821cu/0004-Fix-build-for-kernel-7.3.patch
 create mode 100644 package/rtl8821cu/0005-Fix-build-for-kernel-7.4.patch

diff --git a/package/rtl8821cu/0002-Fix-build-for-kernel-7.1.patch b/package/rtl8821cu/0002-Fix-build-for-kernel-7.1.patch
new file mode 100644
index 0000000000..59447ae4c4
--- /dev/null
+++ b/package/rtl8821cu/0002-Fix-build-for-kernel-7.1.patch
@@ -0,0 +1,354 @@
+From 9fc91abb9c4e78e18ae42e4ac9273b39152a8158 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 11 Nov 2026 11:55:43 +0100
+Subject: [PATCH] Fix build for kernel 7.1
+
+With commit:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=7717fbb14028be5735acb911aeb7553b7c662418
+struct pppoe_hdr::tag[] and struct pppoe_tag::tag_data[] are not visible
+to the kernel anymore, so let's compute them from the end of the packed
+headers with local PPPOE_HDR_TAGS() and PPPOE_TAG_DATA() macros.
+
+With commits:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=033fe322f5852d5144a85978e880e01b1787fd0d
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=7c6084d7fa4e61dd7824c34529277a814c7b3836
+add/get/del_key(), set_default_mgmt_key(),
+add/del/change/get/dump_station() and cfg80211_new/del_sta() take
+struct wireless_dev instead of struct net_device. So let's pass struct
+wireless_dev and retrieve net_device from it according to linux
+version >= 7.1.
+
+Upstream: https://github.com/morrownr/8821cu-20210916/pull/218
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ core/rtw_br_ext.c             | 26 ++++++----
+ os_dep/linux/ioctl_cfg80211.c | 96 ++++++++++++++++++++++++++++++++---
+ 2 files changed, 106 insertions(+), 16 deletions(-)
+
+diff --git a/core/rtw_br_ext.c b/core/rtw_br_ext.c
+index f8b8035..3b69641 100644
+--- a/core/rtw_br_ext.c
++++ b/core/rtw_br_ext.c
+@@ -83,13 +83,21 @@
+ -----------------------------------------------------------------*/
+ 
+ 
++/*
++ * Since linux 7.1 struct pppoe_hdr::tag[] and struct pppoe_tag::tag_data[]
++ * are not visible to the kernel anymore, so compute them from the end of
++ * the (packed) headers.
++ */
++#define PPPOE_HDR_TAGS(ph)	((unsigned char *)((struct pppoe_hdr *)(ph) + 1))
++#define PPPOE_TAG_DATA(tag)	((unsigned char *)((struct pppoe_tag *)(tag) + 1))
++
+ /* Find a tag in pppoe frame and return the pointer */
+ static unsigned char *__nat25_find_pppoe_tag(struct pppoe_hdr *ph, unsigned short type)
+ {
+ 	unsigned char *cur_ptr, *start_ptr;
+ 	unsigned short tagLen, tagType;
+ 
+-	start_ptr = cur_ptr = (unsigned char *)ph->tag;
++	start_ptr = cur_ptr = PPPOE_HDR_TAGS(ph);
+ 	while ((cur_ptr - start_ptr) < ntohs(ph->length)) {
+ 		/* prevent un-alignment access */
+ 		tagType = (unsigned short)((cur_ptr[0] << 8) + cur_ptr[1]);
+@@ -115,9 +123,9 @@ static int __nat25_add_pppoe_tag(struct sk_buff *skb, struct pppoe_tag *tag)
+ 
+ 	skb_put(skb, data_len);
+ 	/* have a room for new tag */
+-	memmove(((unsigned char *)ph->tag + data_len), (unsigned char *)ph->tag, ntohs(ph->length));
++	memmove((PPPOE_HDR_TAGS(ph) + data_len), PPPOE_HDR_TAGS(ph), ntohs(ph->length));
+ 	ph->length = htons(ntohs(ph->length) + data_len);
+-	memcpy((unsigned char *)ph->tag, tag, data_len);
++	memcpy(PPPOE_HDR_TAGS(ph), tag, data_len);
+ 	return data_len;
+ }
+ 
+@@ -1150,8 +1158,8 @@ int nat25_db_handle(_adapter *priv, struct sk_buff *skb, int method)
+ 								return -1;
+ 							}
+ 
+-							memcpy(tag->tag_data + MAGIC_CODE_LEN + RTL_RELAY_TAG_LEN,
+-							       pOldTag->tag_data, old_tag_len);
++							memcpy(PPPOE_TAG_DATA(tag) + MAGIC_CODE_LEN + RTL_RELAY_TAG_LEN,
++							       PPPOE_TAG_DATA(pOldTag), old_tag_len);
+ 
+ 							if (skb_pull_and_merge(skb, (unsigned char *)pOldTag, TAG_HDR_LEN + old_tag_len) < 0) {
+ 								DEBUG_ERR("call skb_pull_and_merge() failed in PADI/R packet!\n");
+@@ -1164,9 +1172,9 @@ int nat25_db_handle(_adapter *priv, struct sk_buff *skb, int method)
+ 						tag->tag_len = htons(MAGIC_CODE_LEN + RTL_RELAY_TAG_LEN + old_tag_len);
+ 
+ 						/* insert the magic_code+client mac in relay tag */
+-						pMagic = (unsigned short *)tag->tag_data;
++						pMagic = (unsigned short *)PPPOE_TAG_DATA(tag);
+ 						*pMagic = htons(MAGIC_CODE);
+-						memcpy(tag->tag_data + MAGIC_CODE_LEN, skb->data + ETH_ALEN, ETH_ALEN);
++						memcpy(PPPOE_TAG_DATA(tag) + MAGIC_CODE_LEN, skb->data + ETH_ALEN, ETH_ALEN);
+ 
+ 						/* Add relay tag */
+ 						if (__nat25_add_pppoe_tag(skb, tag) < 0)
+@@ -1227,14 +1235,14 @@ int nat25_db_handle(_adapter *priv, struct sk_buff *skb, int method)
+ 						return -1;
+ 					}
+ 
+-					pMagic = (unsigned short *)tag->tag_data;
++					pMagic = (unsigned short *)PPPOE_TAG_DATA(tag);
+ 					if (ntohs(*pMagic) != MAGIC_CODE) {
+ 						DEBUG_ERR("Can't find MAGIC_CODE in %s packet!\n",
+ 							(ph->code == PADO_CODE ? "PADO" : "PADS"));
+ 						return -1;
+ 					}
+ 
+-					memcpy(skb->data, tag->tag_data + MAGIC_CODE_LEN, ETH_ALEN);
++					memcpy(skb->data, PPPOE_TAG_DATA(tag) + MAGIC_CODE_LEN, ETH_ALEN);
+ 
+ 					if (tagLen > MAGIC_CODE_LEN + RTL_RELAY_TAG_LEN)
+ 						offset = TAG_HDR_LEN;
+diff --git a/os_dep/linux/ioctl_cfg80211.c b/os_dep/linux/ioctl_cfg80211.c
+index e8372b1..b6d2dfc 100644
+--- a/os_dep/linux/ioctl_cfg80211.c
++++ b/os_dep/linux/ioctl_cfg80211.c
+@@ -1922,7 +1922,12 @@ exit:
+ 	return ret;
+ }
+ 
+-static int cfg80211_rtw_add_key(struct wiphy *wiphy, struct net_device *ndev
++static int cfg80211_rtw_add_key(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev
++#else
++	struct net_device *ndev
++#endif
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
+ 	, int link_id
+ #endif
+@@ -1932,6 +1937,9 @@ static int cfg80211_rtw_add_key(struct wiphy *wiphy, struct net_device *ndev
+ #endif
+ 	, const u8 *mac_addr, struct key_params *params)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ 	char *alg_name;
+ 	u32 param_len;
+ 	struct ieee_param *param = NULL;
+@@ -2087,7 +2095,12 @@ addkey_end:
+ 
+ }
+ 
+-static int cfg80211_rtw_get_key(struct wiphy *wiphy, struct net_device *ndev
++static int cfg80211_rtw_get_key(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev
++#else
++	struct net_device *ndev
++#endif
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
+ 	, int link_id
+ #endif
+@@ -2098,6 +2111,9 @@ static int cfg80211_rtw_get_key(struct wiphy *wiphy, struct net_device *ndev
+ 	, const u8 *mac_addr, void *cookie
+ 	, void (*callback)(void *cookie, struct key_params *))
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ #define GET_KEY_PARAM_FMT_S " keyid=%d"
+ #define GET_KEY_PARAM_ARG_S , keyid
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
+@@ -2278,7 +2294,12 @@ exit:
+ 	return ret;
+ }
+ 
+-static int cfg80211_rtw_del_key(struct wiphy *wiphy, struct net_device *ndev,
++static int cfg80211_rtw_del_key(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev,
++#else
++	struct net_device *ndev,
++#endif
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
+ 	int link_id,
+ #endif
+@@ -2288,6 +2309,9 @@ static int cfg80211_rtw_del_key(struct wiphy *wiphy, struct net_device *ndev,
+ 				u8 key_index, const u8 *mac_addr)
+ #endif /* (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) */
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ 	_adapter *padapter = (_adapter *)rtw_netdev_priv(ndev);
+ 	struct security_priv *psecuritypriv = &padapter->securitypriv;
+ 
+@@ -2354,12 +2378,19 @@ static int cfg80211_rtw_set_default_key(struct wiphy *wiphy,
+ 
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 30))
+ int cfg80211_rtw_set_default_mgmt_key(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev,
++#else
+ 	struct net_device *ndev,
++#endif
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
+ 	int link_id,
+ #endif
+ 	u8 key_index)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ #define SET_DEF_KEY_PARAM_FMT " key_index=%d"
+ #define SET_DEF_KEY_PARAM_ARG , key_index
+ 
+@@ -2504,7 +2535,11 @@ static void rtw_cfg80211_fill_mesh_only_sta_info(struct mesh_plink_ent *plink, s
+ #endif /* CONFIG_RTW_MESH */
+ 
+ static int cfg80211_rtw_get_station(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev,
++#else
+ 	struct net_device *ndev,
++#endif
+ #if (LINUX_VERSION_CODE < KERNEL_VERSION(3, 16, 0))
+ 	u8 *mac,
+ #else
+@@ -2512,6 +2547,9 @@ static int cfg80211_rtw_get_station(struct wiphy *wiphy,
+ #endif
+ 	struct station_info *sinfo)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ 	int ret = 0;
+ 	_adapter *padapter = (_adapter *)rtw_netdev_priv(ndev);
+ 	struct mlme_priv *pmlmepriv = &padapter->mlmepriv;
+@@ -5138,7 +5176,11 @@ void rtw_cfg80211_indicate_sta_assoc(_adapter *padapter, u8 *pmgmt_frame, uint f
+ 		sinfo.assoc_req_ies = pmgmt_frame + WLAN_HDR_A3_LEN + ie_offset;
+ 		sinfo.assoc_req_ies_len = frame_len - WLAN_HDR_A3_LEN - ie_offset;
+ #endif
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++		cfg80211_new_sta(ndev->ieee80211_ptr, get_addr2_ptr(pmgmt_frame), &sinfo, GFP_ATOMIC);
++#else
+ 		cfg80211_new_sta(ndev, get_addr2_ptr(pmgmt_frame), &sinfo, GFP_ATOMIC);
++#endif
+ 	}
+ #else /* defined(RTW_USE_CFG80211_STA_EVENT) */
+ 	channel = pmlmeext->cur_channel;
+@@ -5184,7 +5226,11 @@ void rtw_cfg80211_indicate_sta_disassoc(_adapter *padapter, const u8 *da, unsign
+ 	RTW_INFO(FUNC_ADPT_FMT"\n", FUNC_ADPT_ARG(padapter));
+ 
+ #if defined(RTW_USE_CFG80211_STA_EVENT) || defined(COMPAT_KERNEL_RELEASE)
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	cfg80211_del_sta(ndev->ieee80211_ptr, da, GFP_ATOMIC);
++#else
+ 	cfg80211_del_sta(ndev, da, GFP_ATOMIC);
++#endif
+ #else /* defined(RTW_USE_CFG80211_STA_EVENT) */
+ 	channel = pmlmeext->cur_channel;
+ 	freq = rtw_ch2freq(channel);
+@@ -5728,7 +5774,12 @@ void dump_station_parameters(void *sel, struct wiphy *wiphy, const struct statio
+ #endif /* DBG_RTW_CFG80211_STA_PARAM */
+ }
+ 
+-static int	cfg80211_rtw_add_station(struct wiphy *wiphy, struct net_device *ndev,
++static int	cfg80211_rtw_add_station(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev,
++#else
++	struct net_device *ndev,
++#endif
+ #if (LINUX_VERSION_CODE < KERNEL_VERSION(3, 16, 0))
+ 	u8 *mac,
+ #else
+@@ -5736,6 +5787,9 @@ static int	cfg80211_rtw_add_station(struct wiphy *wiphy, struct net_device *ndev
+ #endif
+ 	struct station_parameters *params)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ 	int ret = 0;
+ 	_adapter *padapter = (_adapter *)rtw_netdev_priv(ndev);
+ #if defined(CONFIG_TDLS) || defined(CONFIG_RTW_MESH)
+@@ -5874,7 +5928,11 @@ release_plink_ctl:
+ 
+ 			/* indicate new sta */
+ 			_rtw_memset(&sinfo, 0, sizeof(sinfo));
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++			cfg80211_new_sta(ndev->ieee80211_ptr, mac, &sinfo, GFP_ATOMIC);
++#else
+ 			cfg80211_new_sta(ndev, mac, &sinfo, GFP_ATOMIC);
++#endif
+ 		}
+ 		goto exit;
+ 	}
+@@ -5896,7 +5954,12 @@ exit:
+ 	return ret;
+ }
+ 
+-static int	cfg80211_rtw_del_station(struct wiphy *wiphy, struct net_device *ndev,
++static int	cfg80211_rtw_del_station(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev,
++#else
++	struct net_device *ndev,
++#endif
+ #if (LINUX_VERSION_CODE < KERNEL_VERSION(3, 16, 0))
+ 	u8 *mac
+ #elif (LINUX_VERSION_CODE < KERNEL_VERSION(3, 19, 0))
+@@ -5906,6 +5969,9 @@ static int	cfg80211_rtw_del_station(struct wiphy *wiphy, struct net_device *ndev
+ #endif
+ )
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ 	int ret = 0;
+ 	_irqL irqL;
+ 	_list	*phead, *plist;
+@@ -6022,7 +6088,12 @@ static int	cfg80211_rtw_del_station(struct wiphy *wiphy, struct net_device *ndev
+ 
+ }
+ 
+-static int	cfg80211_rtw_change_station(struct wiphy *wiphy, struct net_device *ndev,
++static int	cfg80211_rtw_change_station(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev,
++#else
++	struct net_device *ndev,
++#endif
+ #if (LINUX_VERSION_CODE < KERNEL_VERSION(3, 16, 0))
+ 	u8 *mac,
+ #else
+@@ -6030,6 +6101,9 @@ static int	cfg80211_rtw_change_station(struct wiphy *wiphy, struct net_device *n
+ #endif
+ 	struct station_parameters *params)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ 	_adapter *adapter = (_adapter *)rtw_netdev_priv(ndev);
+ 	int ret = 0;
+ 
+@@ -6088,9 +6162,17 @@ struct sta_info *rtw_sta_info_get_by_idx(struct sta_priv *pstapriv, const int id
+ 	return psta;
+ }
+ 
+-static int	cfg80211_rtw_dump_station(struct wiphy *wiphy, struct net_device *ndev,
++static int	cfg80211_rtw_dump_station(struct wiphy *wiphy,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct wireless_dev *wdev,
++#else
++	struct net_device *ndev,
++#endif
+ 		int idx, u8 *mac, struct station_info *sinfo)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++	struct net_device *ndev = wdev->netdev;
++#endif
+ #define DBG_DUMP_STATION 0
+ 
+ 	int ret = 0;
+-- 
+2.47.3
+
diff --git a/package/rtl8821cu/0003-Fix-build-for-kernel-7.2.patch b/package/rtl8821cu/0003-Fix-build-for-kernel-7.2.patch
new file mode 100644
index 0000000000..be07948bcc
--- /dev/null
+++ b/package/rtl8821cu/0003-Fix-build-for-kernel-7.2.patch
@@ -0,0 +1,86 @@
+From 5d59a55f91f9f55b4b5c4ef36cfaf2d7002b11a3 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 11 Nov 2026 11:55:56 +0100
+Subject: [PATCH] Fix build for kernel 7.2
+
+With commit:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=079a028d6327e68cfa5d38b36123637b321c19a7
+strncpy() has been removed from the kernel. strscpy_pad() can't be used
+as a drop-in replacement since it always NUL-terminates and some callers
+rely on copying exactly n bytes (i.e. strncpy(path, szLine + 5, 1)). So
+let's provide a local rtw_strncpy() with the very same semantics of
+strncpy() and map strncpy to it according to linux version >= 7.2.
+
+With commit:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=4dbd1829045ee4146ae16b0e1ad122d855a694cb
+remain_on_channel() gains argument rx_addr to filter by MAC address. So
+let's add that argument according to linux version >= 7.2.
+
+With commit:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=1a15bf9708ba3bf80410065e113aa17cd6a18dcf
+WIPHY_FLAG_SUPPORTS_5_10_MHZ has been removed along with 5/10 MHz
+channel support. So let's set it only according to linux version < 7.2.
+
+Upstream: https://github.com/morrownr/8821cu-20210916/pull/218
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ include/osdep_service_linux.h | 17 +++++++++++++++++
+ os_dep/linux/ioctl_cfg80211.c |  6 +++++-
+ 2 files changed, 22 insertions(+), 1 deletion(-)
+
+diff --git a/include/osdep_service_linux.h b/include/osdep_service_linux.h
+index c25f6a2..5ab5cec 100644
+--- a/include/osdep_service_linux.h
++++ b/include/osdep_service_linux.h
+@@ -214,6 +214,23 @@ typedef void *timer_hdl_context;
+ #define from_timer     timer_container_of
+ #endif
+ 
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 2, 0))
++/*
++ * strncpy() has been removed from the kernel. Provide a local replacement
++ * with the very same semantics (no forced NUL-termination, zero padding up
++ * to n) since some callers rely on copying exactly n bytes.
++ */
++static inline char *rtw_strncpy(char *dest, const char *src, size_t n)
++{
++	size_t len = strnlen(src, n);
++
++	memcpy(dest, src, len);
++	memset(dest + len, 0, n - len);
++	return dest;
++}
++#define strncpy		rtw_strncpy
++#endif
++
+ #if (LINUX_VERSION_CODE > KERNEL_VERSION(2, 5, 41))
+ 	typedef struct work_struct _workitem;
+ #else
+diff --git a/os_dep/linux/ioctl_cfg80211.c b/os_dep/linux/ioctl_cfg80211.c
+index b6d2dfc..2dca989 100644
+--- a/os_dep/linux/ioctl_cfg80211.c
++++ b/os_dep/linux/ioctl_cfg80211.c
+@@ -7681,7 +7681,11 @@ static s32 cfg80211_rtw_remain_on_channel(struct wiphy *wiphy,
+ #if (LINUX_VERSION_CODE < KERNEL_VERSION(3, 8, 0))
+ 	enum nl80211_channel_type channel_type,
+ #endif
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 2, 0))
++	unsigned int duration, u64 *cookie, const u8 *rx_addr)
++#else
+ 	unsigned int duration, u64 *cookie)
++#endif
+ {
+ 	s32 err = 0;
+ 	u8 remain_ch = (u8) ieee80211_frequency_to_channel(channel->center_freq);
+@@ -10368,7 +10372,7 @@ static int rtw_cfg80211_init_wiphy(_adapter *adapter, struct wiphy *wiphy)
+ 	#endif
+ #endif
+ 
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(3, 11, 0))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(3, 11, 0)) && (LINUX_VERSION_CODE < KERNEL_VERSION(7, 2, 0))
+ #ifdef CONFIG_WIFI_MONITOR
+ 	/* Currently only for Monitor debugging */
+ 	wiphy->flags |= WIPHY_FLAG_SUPPORTS_5_10_MHZ;
+-- 
+2.47.3
+
diff --git a/package/rtl8821cu/0004-Fix-build-for-kernel-7.3.patch b/package/rtl8821cu/0004-Fix-build-for-kernel-7.3.patch
new file mode 100644
index 0000000000..a7c7f23423
--- /dev/null
+++ b/package/rtl8821cu/0004-Fix-build-for-kernel-7.3.patch
@@ -0,0 +1,84 @@
+From 747d9586cd7c2caaf74d7f2caa1415e446e7432b Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 11 Nov 2026 11:56:01 +0100
+Subject: [PATCH] Fix build for kernel 7.3
+
+With commits:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=996753804410e1eb6dee4a1481b8eb6bc389e337
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=914781c72813989b512609a51f8abb68417f722d
+the cookie is pre-assigned by cfg80211 and remain_on_channel() and
+mgmt_tx() take it as u64 input argument instead of u64 pointer. So let's
+take the cookie by value and stop generating it in remain_on_channel()
+and mgmt_tx() according to linux version >= 7.3.
+
+Upstream: https://github.com/morrownr/8821cu-20210916/pull/218
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ os_dep/linux/ioctl_cfg80211.c | 20 +++++++++++++++++++-
+ 1 file changed, 19 insertions(+), 1 deletion(-)
+
+diff --git a/os_dep/linux/ioctl_cfg80211.c b/os_dep/linux/ioctl_cfg80211.c
+index 2dca989..1fa748b 100644
+--- a/os_dep/linux/ioctl_cfg80211.c
++++ b/os_dep/linux/ioctl_cfg80211.c
+@@ -7681,12 +7681,18 @@ static s32 cfg80211_rtw_remain_on_channel(struct wiphy *wiphy,
+ #if (LINUX_VERSION_CODE < KERNEL_VERSION(3, 8, 0))
+ 	enum nl80211_channel_type channel_type,
+ #endif
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 2, 0))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 3, 0))
++	unsigned int duration, u64 cookie_val, const u8 *rx_addr)
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 2, 0))
+ 	unsigned int duration, u64 *cookie, const u8 *rx_addr)
+ #else
+ 	unsigned int duration, u64 *cookie)
+ #endif
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 3, 0))
++	/* cookie is pre-assigned by cfg80211 */
++	u64 *cookie = &cookie_val;
++#endif
+ 	s32 err = 0;
+ 	u8 remain_ch = (u8) ieee80211_frequency_to_channel(channel->center_freq);
+ 	_adapter *padapter = NULL;
+@@ -7731,7 +7737,9 @@ static s32 cfg80211_rtw_remain_on_channel(struct wiphy *wiphy,
+ #endif
+ #endif
+ 
++#if (LINUX_VERSION_CODE < KERNEL_VERSION(7, 3, 0))
+ 	*cookie = ATOMIC_INC_RETURN(&prochinfo->ro_ch_cookie_gen);
++#endif
+ 
+ 	RTW_INFO(FUNC_ADPT_FMT"%s ch:%u duration:%d, cookie:0x%llx\n"
+ 		, FUNC_ADPT_ARG(padapter), wdev == wiphy_to_pd_wdev(wiphy) ? " PD" : ""
+@@ -8273,8 +8281,16 @@ static int cfg80211_rtw_mgmt_tx(struct wiphy *wiphy,
+ #else
+ 	struct cfg80211_mgmt_tx_params *params,
+ #endif
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 3, 0))
++	u64 cookie_val)
++#else
+ 	u64 *cookie)
++#endif
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 3, 0))
++	/* cookie is pre-assigned by cfg80211 */
++	u64 *cookie = &cookie_val;
++#endif
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(3, 14, 0)) || defined(COMPAT_KERNEL_RELEASE)
+ 	struct ieee80211_channel *chan = params->chan;
+ 	const u8 *buf = params->buf;
+@@ -8349,8 +8365,10 @@ static int cfg80211_rtw_mgmt_tx(struct wiphy *wiphy,
+ 	dvobj = adapter_to_dvobj(padapter);
+ 	pwdev_priv = adapter_wdev_data(padapter);
+ 
++#if (LINUX_VERSION_CODE < KERNEL_VERSION(7, 3, 0))
+ 	/* cookie generation */
+ 	*cookie = pwdev_priv->mgmt_tx_cookie++;
++#endif
+ 
+ #ifdef CONFIG_DEBUG_CFG80211
+ 	RTW_INFO(FUNC_ADPT_FMT"%s len=%zu, ch=%d"
+-- 
+2.47.3
+
diff --git a/package/rtl8821cu/0005-Fix-build-for-kernel-7.4.patch b/package/rtl8821cu/0005-Fix-build-for-kernel-7.4.patch
new file mode 100644
index 0000000000..4195f81240
--- /dev/null
+++ b/package/rtl8821cu/0005-Fix-build-for-kernel-7.4.patch
@@ -0,0 +1,119 @@
+From 052b08f66d217080c5499432588d8509f090f581 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 25 Dec 2026 13:58:54 +0100
+Subject: [PATCH] Fix build for kernel 7.4
+
+With commit:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=3191dfbf0779337292526bacb53ac442650099da
+add/get/del_key() take enum nl80211_key_type type instead of bool
+pairwise. So let's take the key type and retrieve pairwise from it
+according to linux version >= 7.4.
+
+With commit:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=d98a52ae914e9fef700047f1eca486087abb13db
+ndo_do_ioctl() has been removed, since nothing calls it anymore. So let's
+not set it and make is_rtw_ndev() recognize the driver's interfaces by
+ndo_start_xmit() instead according to linux version >= 7.4.
+
+Upstream: https://github.com/morrownr/8821cu-20210916/pull/218
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ os_dep/linux/ioctl_cfg80211.c | 18 +++++++++++++++---
+ os_dep/linux/os_intfs.c       |  9 ++++++++-
+ 2 files changed, 23 insertions(+), 4 deletions(-)
+
+diff --git a/os_dep/linux/ioctl_cfg80211.c b/os_dep/linux/ioctl_cfg80211.c
+index 1fa748b..480cc48 100644
+--- a/os_dep/linux/ioctl_cfg80211.c
++++ b/os_dep/linux/ioctl_cfg80211.c
+@@ -1932,13 +1932,18 @@ static int cfg80211_rtw_add_key(struct wiphy *wiphy,
+ 	, int link_id
+ #endif
+ 	, u8 key_index
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++	, enum nl80211_key_type type
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
+ 	, bool pairwise
+ #endif
+ 	, const u8 *mac_addr, struct key_params *params)
+ {
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
+ 	struct net_device *ndev = wdev->netdev;
++#endif
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++	bool pairwise = type == NL80211_KEYTYPE_PAIRWISE;
+ #endif
+ 	char *alg_name;
+ 	u32 param_len;
+@@ -2105,7 +2110,9 @@ static int cfg80211_rtw_get_key(struct wiphy *wiphy,
+ 	, int link_id
+ #endif
+ 	, u8 keyid
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++	, enum nl80211_key_type type
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
+ 	, bool pairwise
+ #endif
+ 	, const u8 *mac_addr, void *cookie
+@@ -2114,6 +2121,9 @@ static int cfg80211_rtw_get_key(struct wiphy *wiphy,
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
+ 	struct net_device *ndev = wdev->netdev;
+ #endif
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++	bool pairwise = type == NL80211_KEYTYPE_PAIRWISE;
++#endif
+ #define GET_KEY_PARAM_FMT_S " keyid=%d"
+ #define GET_KEY_PARAM_ARG_S , keyid
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
+@@ -2303,7 +2313,9 @@ static int cfg80211_rtw_del_key(struct wiphy *wiphy,
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0))
+ 	int link_id,
+ #endif
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++				u8 key_index, enum nl80211_key_type type, const u8 *mac_addr)
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) || defined(COMPAT_KERNEL_RELEASE)
+ 				u8 key_index, bool pairwise, const u8 *mac_addr)
+ #else	/* (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 37)) */
+ 				u8 key_index, const u8 *mac_addr)
+diff --git a/os_dep/linux/os_intfs.c b/os_dep/linux/os_intfs.c
+index 89a27b6..b340cd1 100644
+--- a/os_dep/linux/os_intfs.c
++++ b/os_dep/linux/os_intfs.c
+@@ -1764,7 +1764,10 @@ u16 rtw_os_recv_select_queue(u8 *msdu, enum rtw_rx_llc_hdl llc_hdl)
+ 
+ static u8 is_rtw_ndev(struct net_device *ndev)
+ {
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 29))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++	return ndev->netdev_ops
++		&& ndev->netdev_ops->ndo_start_xmit == rtw_xmit_entry;
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 29))
+ 	return ndev->netdev_ops
+ 		&& ndev->netdev_ops->ndo_do_ioctl
+ 		&& ndev->netdev_ops->ndo_do_ioctl == rtw_ioctl;
+@@ -1861,7 +1864,9 @@ static const struct net_device_ops rtw_netdev_ops = {
+ #endif
+ 	.ndo_set_mac_address = rtw_net_set_mac_address,
+ 	.ndo_get_stats = rtw_net_get_stats,
++#if (LINUX_VERSION_CODE < KERNEL_VERSION(7, 4, 0))
+ 	.ndo_do_ioctl = rtw_ioctl,
++#endif
+ #if ((LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0)) && defined(CONFIG_MP_INCLUDED))
+ 	.ndo_siocdevprivate = rtw_siocdevprivate,
+ #endif
+@@ -3362,7 +3367,9 @@ static const struct net_device_ops rtw_netdev_vir_if_ops = {
+ 	.ndo_start_xmit = rtw_xmit_entry,
+ 	.ndo_set_mac_address = rtw_net_set_mac_address,
+ 	.ndo_get_stats = rtw_net_get_stats,
++#if (LINUX_VERSION_CODE < KERNEL_VERSION(7, 4, 0))
+ 	.ndo_do_ioctl = rtw_ioctl,
++#endif
+ #if ((LINUX_VERSION_CODE >= KERNEL_VERSION(5, 15, 0)) && defined(CONFIG_MP_INCLUDED))
+ 	.ndo_siocdevprivate = rtw_siocdevprivate,
+ #endif
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
