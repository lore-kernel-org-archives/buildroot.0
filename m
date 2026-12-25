Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63222606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DrYtWP8X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YvbmSckN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38F10404F4;
	Fri, 25 Dec 2026 14:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QZ_Te1XsZUOf; Fri, 25 Dec 2026 14:13:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7B947403AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798208000;
	b=pjFa+dyi8xdJuWNI+8cZ+k8y4/zznIgE7uFesp3kGK6LHqS/pe6AwoCQ1P3SmrGza9/b
	 uByOek7zSr+KX4Uoj4d+rBtPmTQ0zOTtn1PYpNMFTKuphJ+dRSYSgmBLqQWvTtRuzAYvF
	 FQ5Jt5npOApSBQnax1MMSF82eS457BnzHbr0SosBmqUoOo0v267JUuWGTfmfnDRK+x+zn
	 JUY/jOB3ycvCD44Ig6mDcAX5REZxf/Umn7+onfFHtO62ZHpiW6vXKgdgdns03uYsYq/gL
	 2vnVpn0PAzfGjXeq1+M92IeupihLuxO/PjUFZc/dlexUowl9N+C2wyxtMnI4KHhUKGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798208000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:In-Reply-To:References:From:Date:To:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=utlYJhsrQ650kaD417CHognkiuiAq83fWOfBFq9Rkgc=;
	b=ftFWLTXLo5okxEScd7V4+RAefQc/M7g3IH4uNDUVZOrf6ZYBHF/xPUPLfGItqzwLtVsW
	 LTaz5Y3IKykY4hBLI5P8Le9ZmtUURevBocaQymG50BxvTj6UxbNlNQjoRQ7oJWdj56R8T
	 2z5zBQiDNvGdNu4Ow4KLSND9PSSxCTvo9rarheIkXddkX+aEGd/NtRykuIaddp0QyDeVS
	 QOLm0B/ck0/av0Rf0gxpLJ0byZttEBFj5SgLCrgXitLc1M+k6DPTFhPWt6yXutaMSdKIS
	 B3XZrlKnna8nghfTMBSFyC2pHDe3rOJGTzgaRBa7JwrN0QN1owGnn0ihC9Rhfy01WHg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798208000;
	bh=utlYJhsrQ650kaD417CHognkiuiAq83fWOfBFq9Rkgc=;
	h=In-Reply-To:References:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DrYtWP8X/1xEQxG4eN+MGyfNC5mt23O+HTMNHiuoRCoTHbBEdyKCqI8T8MVHIY3tn
	 UkpLMk6qn9WVeiOFkY0Mq7FhpNV9AKRcrs+lFZ65LWsiDGo24SAmLykCnBws7BeuuZ
	 GIzjTQFR+2BG2kMwpTE9MAGEnhQTUmiNBHjsUn4Wl6uhkaUr2oAXnqkPwYxiVPxcku
	 Loa31PxEPcOYRRBXDeNuQFdDP0dxxHl5hB7rn+Z5/EYC2FL+tM6MCpp/4yIsAstiQ7
	 QlE4gO/twLV20dT1o8eqyrxuh5UczLmdqz3GbExbDCZ1bb9zIs2FelIfDEJBJtnusU
	 I5KU1HbC+h4cQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B947403AA;
	Fri, 25 Dec 2026 14:13:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EC65E6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D2C30400E2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3iWOypaVbUjB for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:13:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org ACF00400E0
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=YvbmSckN
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ACF00400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h62hxxdSUct6mh62ixFMgn; Fri, 25 Dec 2026 15:13:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798207992; bh=ySO+NeflmZRvwl8lv//bnuI8PGu5O6giJkDQ3pNQzQE=;
 h=From:Date:Subject:To:MIME-Version:Content-Type;
 b=YvbmSckNMlmYzm2IATYfiMt+dBbxakq8ZVfcfXlWnFjGaVyXe/3X9M27How/Gf+Yr
 FOq1btjiq6jQkBaRTIgIj7iNj1GX3TKE1/ezzVfbCXAmD+Uq190xDdfdtPPLzRblkL
 o4hVKuzluicKk0KJ0VV/q2urojDBqTT7nmkBsqt0aPZ9KCJ6MnfwdSAneYHclO21gR
 fPemgwUkudj9rPImO3SB7k4bRunrD+G/RjMW7Jev2k57a2hbkZaCbExnnVZJ9W+3No
 7usi785es+9NGu6eKZ6hO907h4JFOphAky5ftOGP7YnrBwZ/HbBPHQivRHBE3wnFb2
 cvwKUkql5QIqA==
Message-ID: <d1d5d16fe1787a5bdb05d8a560c8c653a232258c.1798207954.git.giulio.benetti@benettiengineering.com>
In-Reply-To: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
References: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 25 Dec 2026 15:13:01 +0100
To: buildroot@buildroot.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIm4UINKXUSyoFwtOJARljnDUHmtYDBHriRxGX8JX4YizepazMeEr6o3e89UvquGo5j5sYuXZ6pWOqGe7g5V4W1KHIN2pZRUBydCano2VY+kKQyv0F/c
 XT9wpyNd5clBfgejln4XVRVkA1xpTWXQert2n95WOw5xwm40F8/MGjDAKwmbiNq/Vb/m12zKODv4eawKVF3R63NdmPbldWpTib13rUWOTUU3LEvlgW0UBHms
 LP6DAhhlwS5CFm8LzsWVOQ==
Subject: [Buildroot] [PATCH 2/3] package/esp-hosted: fix build failure with
 Linux >= 7.4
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

Linux 7.4 passes the key type to the add_key() and del_key() cfg80211
callbacks instead of the pairwise boolean, so the build fails with:

esp_cfg80211.c:2771:20: error: initialization of 'int (*)(struct wiphy *, struct wireless_dev *, int, u8, enum nl80211_key_type, const u8 *, struct key_params *)' from incompatible pointer type

Add a pending upstream patch to take the key type and derive the boolean
from it.

Fixes:
https://autobuild.buildroot.org/results/24839ca2b0eb3eee6f0af594ac16f8f54dde3524

Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Build-tested with Linux 7.4 (arm, SDIO and SPI) and Linux 7.3.11
(powerpc64le, SDIO, with the esp-hosted version of 2026.11.x), not tested
on hardware.

 ...p_hosted_ng-Fix-build-for-kernel-7.4.patch | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 package/esp-hosted/0001-fix-esp_hosted_ng-Fix-build-for-kernel-7.4.patch

diff --git a/package/esp-hosted/0001-fix-esp_hosted_ng-Fix-build-for-kernel-7.4.patch b/package/esp-hosted/0001-fix-esp_hosted_ng-Fix-build-for-kernel-7.4.patch
new file mode 100644
index 0000000000..76125767b0
--- /dev/null
+++ b/package/esp-hosted/0001-fix-esp_hosted_ng-Fix-build-for-kernel-7.4.patch
@@ -0,0 +1,73 @@
+From 89492d9e90dbb9c87abe4fbdca83e34fed213fad Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 25 Dec 2026 13:58:55 +0100
+Subject: [PATCH] fix(esp_hosted_ng): Fix build for kernel 7.4
+
+With commit:
+https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=3191dfbf0779337292526bacb53ac442650099da
+add/del_key() take enum nl80211_key_type type instead of bool
+pairwise. So let's take the key type and retrieve pairwise from it
+according to linux version >= 7.4.
+
+Upstream: https://github.com/espressif/esp-hosted-linux/pull/12
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ host/esp_cfg80211.c | 24 +++++++++++++++++++++---
+ 1 file changed, 21 insertions(+), 3 deletions(-)
+
+diff --git a/host/esp_cfg80211.c b/host/esp_cfg80211.c
+index dffaeef..4a49577 100644
+--- a/host/esp_cfg80211.c
++++ b/host/esp_cfg80211.c
+@@ -1293,9 +1293,17 @@ static int esp_cfg80211_del_key(struct wiphy *wiphy, struct wireless_dev *wdev,
+ #else
+ static int esp_cfg80211_del_key(struct wiphy *wiphy, struct net_device *dev,
+ #endif
+-				INT_LINK_ID u8 key_index, bool pairwise,
++				INT_LINK_ID u8 key_index,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++				enum nl80211_key_type type,
++#else
++				bool pairwise,
++#endif
+ 				const u8 *mac_addr)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++	bool pairwise = type == NL80211_KEYTYPE_PAIRWISE;
++#endif
+ 	struct esp_wifi_device *priv = NULL;
+ 
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
+@@ -1319,9 +1327,17 @@ static int esp_cfg80211_del_key(struct wiphy *wiphy, struct net_device *dev,
+ 
+ #if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
+ static int esp_cfg80211_add_key(struct wiphy *wiphy, struct wireless_dev *wdev,
+-				INT_LINK_ID u8 key_index, bool pairwise,
++				INT_LINK_ID u8 key_index,
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++				enum nl80211_key_type type,
++#else
++				bool pairwise,
++#endif
+ 				const u8 *mac_addr, struct key_params *params)
+ {
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++	bool pairwise = type == NL80211_KEYTYPE_PAIRWISE;
++#endif
+ 	struct net_device *dev = wdev->netdev;
+ #else
+ static int esp_cfg80211_add_key(struct wiphy *wiphy, struct net_device *dev,
+@@ -1346,7 +1362,9 @@ static int esp_cfg80211_add_key(struct wiphy *wiphy, struct net_device *dev,
+ 	esp_dbg("\n");
+ 
+ 	if (params->key_len == 0) {
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 4, 0))
++		return esp_cfg80211_del_key(wiphy, wdev, ZERO_LINK_ID key_index, type, mac_addr);
++#elif (LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0))
+ 		return esp_cfg80211_del_key(wiphy, wdev, ZERO_LINK_ID key_index, pairwise, mac_addr);
+ #else
+ 		return esp_cfg80211_del_key(wiphy, dev, ZERO_LINK_ID key_index, pairwise, mac_addr);
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
