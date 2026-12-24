Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620A3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OUf4MHSo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ6vMQQM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCD5160884;
	Thu, 24 Dec 2026 14:42:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1C3JfZYLYPHD; Thu, 24 Dec 2026 14:42:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9549B60757
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123347;
	b=RXRsQ0Iu4CPQ3wiUz8roMCMYHrsSkEdUhnZgTrMV3JVdcRs10gy5/cPb3C/trq86/QPw
	 c7zOABuHNq62iF1RoSJBoffvd31NIH+Syq2QbJ3XSMBHDk5aHRaHG7NQlScbd2k2KVjSz
	 933IIC6n8bXZRSHu0M+CXzO+DtcT7qm35bSN9KFqj5XkoiWbqzaijVjaPKj42r2EwB3hk
	 jwMWHN/HbxpHfgT7l880KLpcWqXTI8do3NkHIvlNXIRuJ+BjK7PCOj/yJDY1z43cJBogT
	 hB7AcNfzTF12TyHc4fRK2jxwKSauUg1RS+YPaG8zDHaaifWkkeWS6F5RxIcPHZSa9rA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pqwSYdlqR0c+R/7WNfR4JHvoo2xB7XhcFsMVhOBObJ8=;
	b=i/hrOjooGYDzgbW6bmedpj34prjOHnxNQUuaFCtYbKxzugXhHWWgK1wmHZ+onV5G1xKU
	 4dmYL5n33fOX2iF+ArVqOudnv6Z1ra0JYfuaZ18R+TkSE9UDl8tJBS2DIZfnA3wo/Jgxd
	 HOyba+kB73jDXoTxM+zlowdx9wQ29PNPeQdeITW0jZ2SM8xs+Ems4jJbVYRxzrJMNOfwL
	 vr7Rs1NAKt6Xzo8HaN2dj6LE+qbKRZhKr3TCIQZCpUYAB57+7jWCcNeWurC6L4pc36JKq
	 /iq8ocrINW2WQ4Rh2RIi3k3MUirXfI+UmuguQoLbngl8iBY/fAusYndvmUe1GY2575A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123347;
	bh=pqwSYdlqR0c+R/7WNfR4JHvoo2xB7XhcFsMVhOBObJ8=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OUf4MHSoTy29mNARgk+scgvJ6adagetMASRUcrfgDw3rPVdYN86k3ELe5wLKE3UfW
	 EY6R58NIOiEyV/0sL2MIKC0tI5IlsRC+U4e3lw/qLioSIJteesT44+Ybojlt2lyv7d
	 U8HekrSiRy5UsSH9DkrnfQmDVwklrzKPgjeLznU1PkmU80LLZgrSnvEuaqzY7ttTV5
	 S6HH3Z9MGcQ8FzeQXaeSZm5utsBKuswACCarlLYqcyFqdTeVaPcEDdILcH4xWE/r/Y
	 2D21lfcM8M4aNFeGttxP7WTs69cDyoXlrwjodqSWXj4Hc+Mn8gzTePOil7+xiaRVmb
	 vM9+wiFw9XaNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9549B60757;
	Thu, 24 Dec 2026 14:42:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D6A422B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:42:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 848BB40B57
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:42:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c_BDJsF4VoOj for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:42:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DD78E40B4E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tJ6vMQQM
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DD78E40B4E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:42:23 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4f137ad46d4so1126351f8f.2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798123342; x=1798728142; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BTsqh+h0u6/6rdazOjJ4Wjj7lzVfCx8DHbCmZSqjNXg=;
 b=tJ6vMQQMlCOU15QH5BwiMQQCbJH0MTm1YdPQdsu5Lgd36dmpdt3heXpiGQ0/9PwRCR
 09EBXj3FHwYE5mRpIstN5PBMJarrlUAc7G1b18R63as3nbtAPBD+QHNXmfTxFFohjpWe
 qiknY18Q0X5viv+iX04taRMpXSkkapeGXzmpGqYAmNyhAYD3PBx8B5u2rrUiRfN6vYHW
 V7sVfOc71UdUyI0HetOelmvurt+mhDkd32LNtdBcI40UbPYeiU3WYWfbzcUL2DWPY3i2
 mc+x4esMVCTIBDuOWdHM/PDToVAcAdDKv/YUDwC0hzLIgPVa3ddn5wC55/F1XR0DYQbs
 QfQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798123342; x=1798728142;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BTsqh+h0u6/6rdazOjJ4Wjj7lzVfCx8DHbCmZSqjNXg=;
 b=mDiizyYm2BuVaMPihqC10RkQZcsULM9sajC/7Vk1RJslf/g4ubovNW+OD3i7I0cCau
 Cw87kLXnAl1G57bBdMNgmYOLjaFqid0Zd5fOTGXk9GmaKLqsFNnRWH0+advK1FYjQUy6
 bLzjkrluE1carzs1HRw5u39YwD4FG1smL0WVzzdtzxdFTY/VbkSvkVb8G/BqeQOg7gqU
 Y63bNYqdqYJsHuoyvIbW9ARPWsJyPMmdDrArpxaCsmMb80zpiRiLu1tDwTh7lo/xqyIK
 4xgXaB+YbgCv65mEoy1g7wX/SzFG5i4+BlepbJPtohMpqTt3SPuwHSYt9P49/nksHpr5
 qavQ==
X-Gm-Message-State: AB4q+uF3G1+0U3/5+JuLklLz+rj08/+057H0D9zdukKs6q0TGzPn7O0o
 Na815pHjn1r2KCGo/4BUadPWffuakfrPBhCrTK+Q/ZmQoHEXRnN1bsfk+JmIKw==
X-Gm-Gg: AZFdTZeKEtlO2rMqBrS6k+98ueD6+GkZCbnkYTUeNSwpO/xZnLW05uvk20HZudBiiV+
 Rc6W1SX1wRo5FkCj7ijRUI8VVaGSMjZxYcjUSbIXem/O6DHED7Xd0p0TWxGsJ2iUtQzV5WNMVjX
 Bi9uOdhF3BtYeyb6kpiT4mkAt/xkZXWWgJbTENDdfvIQUdG52Y9twIHuNYHUo3Axc323KSNt3se
 aNaQahlvNdx4SPt9dF9eokL6nCmxrUNOAmjYrv+PEIkaHXN9dZBeXCGPjwiE00D1MoTXJDJ0Mjq
 cgN6EToun6SRlL24OVjmqcqvqbZQBVIBPF/bxZkSZWgjMYMD+04tnfxU3OMeXdc6trFo9iRhrI4
 X7+rROQjPgye8CmATvnNnLNaMA2Z9WNLtDkiznFhdPN3qMjDzm1+bAqZ/feWg6f3tSTeoK7OFa4
 W3Jy666cL/1pC3srPlZ0x3MNNsiga9xqQYWdKME7V+ypfgxqVoIZAy/WQOKHq0IOTH3Cs7UhH4f
 heUVv4P75ft1x6YxSdjTQ9m5RhRXaIrzRjDRaX3EHm/GRu2klWIoXga0qPmI+5zhmT1vRMjvfwI
 zOsJ57wvzSL8k3HaLt2PDj1feXzmhKcZdyyivZuU+QOLj3qWrFY70zRfUSfs2VkH1ri9+9iUkx+
 mQ7tCXQAMqgAPvv5HcqzuB4kRP172dPoSOqZJI7QB6A54uWnaLuFtzvhk0fyjChFp
X-Received: by 2002:a05:6000:26d2:b0:4f1:4b09:431f with SMTP id
 ffacd0b85a97d-4f14b094542mr7234942f8f.18.1798123341311; 
 Thu, 24 Dec 2026 06:42:21 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0bcc1ee0bsm16697596f8f.4.2026.12.24.06.42.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 06:42:20 -0800 (PST)
Date: Thu, 24 Dec 2026 15:42:19 +0100
From: =?iso-8859-1?B?TOlv?= DENIEUL <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Vincent Jardin <vjardin@free.fr>
Message-ID: <ay0vS32rMDF3xP4x@leo-ThinkPad-P16s-Gen-4-AMD>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH v7] package/qoriq-cst: new package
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NXP Code Signing Tool (CST) for QorIQ and Layerscape secure boot.

Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
---
Changes v6 -> v7:
 - rebase on current master
 - bump to the current upstream master (c9ef0e6f)
 - drop the cst_verify patches (upstream PR #11): nothing in Buildroot
   uses cst_verify yet
 - refresh the --srkh-file patch from upstream PR #10
 - add the gen_fusescr le:/be: prefix patch (upstream PR #14)
 - add the single PRI_KEY patch (upstream PR #13)

Changes v5 -> v6:
 - add the version bump and the patches, missing from v5

Changes v4 -> v5:
 - reducing the number of patches

Changes v3 -> v4:
 - rebase on current master
 - regenerate the OpenSSL 3 patch from the upstream commit
 - add create_hdr --hash without the private keys (merged upstream)
 - add create_hdr --srkh-file (upstream PR #10)
 - add cst_verify (upstream PR #11)

Changes v2 -> v3:
 - rename to qoriq-cst, to avoid confusion with the unrelated i.MX
   CST

Changes v1 -> v2:
 - bump to lf-6.18.37-2.1.0
 - replace the OpenSSL 3 patch by the commit merged upstream, as no
   release tag includes it yet
---
 DEVELOPERS                                    |   3 +
 package/Config.in                             |   1 +
 package/Config.in.host                        |   1 +
 ...pt-a-le-or-be-byte-order-prefix-on-S.patch | 287 ++++++++++++++++++
 ...-a-single-PRI_KEY-for-the-KEY_SELECT.patch | 221 ++++++++++++++
 ...rkh-file-to-write-the-SRKH-as-gen_fu.patch | 218 +++++++++++++
 package/qoriq-cst/Config.in                   |  12 +
 package/qoriq-cst/Config.in.host              |   8 +
 package/qoriq-cst/qoriq-cst.hash              |   2 +
 package/qoriq-cst/qoriq-cst.mk                |  45 +++
 10 files changed, 798 insertions(+)
 create mode 100644 package/qoriq-cst/0001-gen_fusescr-accept-a-le-or-be-byte-order-prefix-on-S.patch
 create mode 100644 package/qoriq-cst/0002-create_hdr-allow-a-single-PRI_KEY-for-the-KEY_SELECT.patch
 create mode 100644 package/qoriq-cst/0003-create_hdr-add-srkh-file-to-write-the-SRKH-as-gen_fu.patch
 create mode 100644 package/qoriq-cst/Config.in
 create mode 100644 package/qoriq-cst/Config.in.host
 create mode 100644 package/qoriq-cst/qoriq-cst.hash
 create mode 100644 package/qoriq-cst/qoriq-cst.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 205cc2274c..baafd4be6f 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2223,6 +2223,9 @@ F:	package/freescale-imx/imx-sm/
 N:	Lee Jones <lee.jones@linaro.org>
 F:	boot/afboot-stm32/
 
+N:	Leo DENIEUL <leo.denieul.yoshino@gmail.com>
+F:	package/qoriq-cst
+
 N:	Leon Anavi <leon.anavi@konsulko.com>
 F:	board/olimex/a10_olinuxino
 F:	configs/olimex_a10_olinuxino_lime_defconfig
diff --git a/package/Config.in b/package/Config.in
index 0477474865..0c2d3b97f6 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2754,6 +2754,7 @@ menu "Security"
 	source "package/optee-test/Config.in"
 	source "package/paxtest/Config.in"
 	source "package/policycoreutils/Config.in"
+	source "package/qoriq-cst/Config.in"
 	source "package/refpolicy/Config.in"
 	source "package/restorecond/Config.in"
 	source "package/selinux-python/Config.in"
diff --git a/package/Config.in.host b/package/Config.in.host
index 595caf9e7f..6a27a6cd4d 100644
--- a/package/Config.in.host
+++ b/package/Config.in.host
@@ -100,6 +100,7 @@ menu "Host utilities"
 	source "package/python-xlrd/Config.in.host"
 	source "package/python3/Config.in.host"
 	source "package/qemu/Config.in.host"
+	source "package/qoriq-cst/Config.in.host"
 	source "package/qoriq-rcw/Config.in.host"
 	source "package/qt6/Config.in.host"
 	source "package/raspberrypi-usbboot/Config.in.host"
diff --git a/package/qoriq-cst/0001-gen_fusescr-accept-a-le-or-be-byte-order-prefix-on-S.patch b/package/qoriq-cst/0001-gen_fusescr-accept-a-le-or-be-byte-order-prefix-on-S.patch
new file mode 100644
index 0000000000..f8c53de7e6
--- /dev/null
+++ b/package/qoriq-cst/0001-gen_fusescr-accept-a-le-or-be-byte-order-prefix-on-S.patch
@@ -0,0 +1,287 @@
+From ecbb55b2d7e779e89ddce32f1a7c7334acc546a3 Mon Sep 17 00:00:00 2001
+From: Leo Denieul <leo.denieul.yoshino@gmail.com>
+Date: Fri, 4 Dec 2026 14:45:52 +0100
+Subject: [PATCH] gen_fusescr: accept a le: or be: byte order prefix on SRKH
+ words
+
+CST prints the SRKH as big endian words. They are right as is for a
+big endian SFP, but must be byte swapped for a little endian SFP,
+otherwise secure boot fails. gen_fusescr cannot tell which order was
+written.
+
+Accept an optional prefix on the SRKH words:
+  le: words byte swapped from the CST --hash print, for a little
+      endian SFP
+  be: words as printed, for a big endian SFP
+
+gen_fusescr checks it against the SFP of PLATFORM: a wrong prefix is
+an error, a missing prefix on a little endian SFP is a warning. The
+generated fuse script is unchanged, and files without a prefix keep
+working.
+
+The SFP byte order of each platform is given by sfp_order_of() in
+taal, so that other tools can share the same table.
+
+Little endian SFP: LS1028A, LS1088A, LS2080A, LS2085A, LS2088A,
+LX2160A. Big endian SFP: LS1012A, LS1043A, LS1046A (TF-A soc.def
+NXP_SFP_ENDIANNESS, U-Boot SYS_FSL_SFP_LE for LS2080A/LS2085A).
+
+Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
+Upstream: https://github.com/nxp-qoriq/cst/pull/14/commits/eb8ee87df850e974e3d78be7ae339be273cc2fdb
+---
+ common/include/global.h                       |  8 ++++
+ common/parse_utils.c                          | 38 +++++++++++++++----
+ .../gen_fusescr/ls104x_1012/input_fuse_file   |  3 ++
+ .../gen_fusescr/ls2088_1088/input_fuse_file   |  3 ++
+ taal/include/taal.h                           |  4 ++
+ taal/taal.c                                   | 14 +++++++
+ tools/fuse_provisioning/gen_fusescr.c         | 31 +++++++++++++++
+ 7 files changed, 93 insertions(+), 8 deletions(-)
+
+diff --git a/common/include/global.h b/common/include/global.h
+index 9f765ef..9f8edd3 100644
+--- a/common/include/global.h
++++ b/common/include/global.h
+@@ -127,6 +127,13 @@ struct ap_file_t {
+ 	uint32_t offset;
+ };
+ 
++enum sfp_order {
++	SFP_ORDER_UNSET = 0,
++	SFP_ORDER_NONE,
++	SFP_ORDER_LE,
++	SFP_ORDER_BE,
++};
++
+ struct g_data_t {
+ 	char *input_file;
+ 
+@@ -247,6 +254,7 @@ struct g_data_t {
+ 	int povdd_gpio;
+ 	uint32_t otpmk[8];
+ 	uint32_t srkh[8];
++	enum sfp_order srkh_order;
+ 	uint32_t dcv[2];
+ 	uint32_t drv[2];
+ 	uint16_t mc_era;
+diff --git a/common/parse_utils.c b/common/parse_utils.c
+index df8fd87..c412d68 100644
+--- a/common/parse_utils.c
++++ b/common/parse_utils.c
+@@ -429,6 +429,28 @@ int find_cfw_from_file(char *file_name)
+ 	return SUCCESS;
+ }
+ 
++static uint32_t parse_srkh_word(char *str)
++{
++	enum sfp_order o = SFP_ORDER_NONE;
++
++	if (strncmp(str, "le:", 3) == 0) {
++		o = SFP_ORDER_LE;
++		str += 3;
++	} else if (strncmp(str, "be:", 3) == 0) {
++		o = SFP_ORDER_BE;
++		str += 3;
++	}
++
++	if (gd.srkh_order == SFP_ORDER_UNSET) {
++		gd.srkh_order = o;
++	} else if (gd.srkh_order != o) {
++		printf("Error: the SRKH words do not all have the same le:/be: prefix\n");
++		exit(EXIT_FAILURE);
++	}
++
++	return STR_TO_UL(str, 16);
++}
++
+ int fill_gd_input_file(char *field_name, FILE *fp)
+ {
+ 	int i, ret = SUCCESS;
+@@ -933,56 +955,56 @@ int fill_gd_input_file(char *field_name, FILE *fp)
+ 
+ 	case FIELD_SRKH_0:
+ 		if (file_field.count == 1) {
+-			gd.srkh[0] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[0] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+ 
+ 	case FIELD_SRKH_1:
+ 		if (file_field.count == 1) {
+-			gd.srkh[1] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[1] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+ 
+ 	case FIELD_SRKH_2:
+ 		if (file_field.count == 1) {
+-			gd.srkh[2] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[2] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+ 
+ 	case FIELD_SRKH_3:
+ 		if (file_field.count == 1) {
+-			gd.srkh[3] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[3] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+ 
+ 	case FIELD_SRKH_4:
+ 		if (file_field.count == 1) {
+-			gd.srkh[4] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[4] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+ 
+ 	case FIELD_SRKH_5:
+ 		if (file_field.count == 1) {
+-			gd.srkh[5] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[5] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+ 
+ 	case FIELD_SRKH_6:
+ 		if (file_field.count == 1) {
+-			gd.srkh[6] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[6] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+ 
+ 	case FIELD_SRKH_7:
+ 		if (file_field.count == 1) {
+-			gd.srkh[7] = STR_TO_UL(file_field.value[0], 16);
++			gd.srkh[7] = parse_srkh_word(file_field.value[0]);
+ 			gd.flags |= (0x1 << FLAG_SRKH_SHIFT);
+ 		}
+ 		break;
+diff --git a/input_files/gen_fusescr/ls104x_1012/input_fuse_file b/input_files/gen_fusescr/ls104x_1012/input_fuse_file
+index 7a71401..ea2490a 100644
+--- a/input_files/gen_fusescr/ls104x_1012/input_fuse_file
++++ b/input_files/gen_fusescr/ls104x_1012/input_fuse_file
+@@ -30,6 +30,9 @@ OTPMK_6=
+ OTPMK_7=
+ ---------------------------------------------------
+ # Super root key hash [Optional]
++# Optional prefix le: or be:
++#le: words byte swapped from the CST --hash print, for a little endian SFP
++#be: words as printed, for a big endian SFP
+ SRKH_0=
+ SRKH_1=
+ SRKH_2=
+diff --git a/input_files/gen_fusescr/ls2088_1088/input_fuse_file b/input_files/gen_fusescr/ls2088_1088/input_fuse_file
+index ee26ca1..09bb137 100644
+--- a/input_files/gen_fusescr/ls2088_1088/input_fuse_file
++++ b/input_files/gen_fusescr/ls2088_1088/input_fuse_file
+@@ -30,6 +30,9 @@ OTPMK_6=
+ OTPMK_7=
+ ---------------------------------------------------
+ # Super root key hash [Optional]
++# Optional prefix le: or be:
++#le: words byte swapped from the CST --hash print, for a little endian SFP
++#be: words as printed, for a big endian SFP
+ SRKH_0=
+ SRKH_1=
+ SRKH_2=
+diff --git a/taal/include/taal.h b/taal/include/taal.h
+index 911ad42..a9e2c4b 100644
+--- a/taal/include/taal.h
++++ b/taal/include/taal.h
+@@ -28,6 +28,8 @@
+ #ifndef _TAAL_H_
+ #define _TAAL_H_
+ 
++#include <global.h>
++
+ enum cfg_taal {
+ 	TA_1_X_PBL = 0,		/* P4080, P3041, P5020, P5040 */
+ 	TA_1_X_NONPBL,		/* P1010, BSC9132 */
+@@ -73,4 +75,6 @@ int taal_dump_header(enum cfg_taal);
+ /* Get TA from File */
+ enum cfg_taal get_ta_from_file(char *file_name);
+ 
++enum sfp_order sfp_order_of(enum cfg_taal ta);
++
+ #endif
+diff --git a/taal/taal.c b/taal/taal.c
+index df2a3d1..1349bb3 100644
+--- a/taal/taal.c
++++ b/taal/taal.c
+@@ -301,3 +301,17 @@ enum cfg_taal get_ta_from_file(char *file_name)
+ 	fclose(fp);
+ 	return TA_UNKNOWN_MAX;
+ }
++
++enum sfp_order sfp_order_of(enum cfg_taal ta)
++{
++	switch (ta) {
++	case TA_3_0:
++	case TA_3_1:
++	case TA_3_2:
++		return SFP_ORDER_LE;
++	case TA_2_1_ARM8:
++		return SFP_ORDER_BE;
++	default:
++		return SFP_ORDER_NONE;
++	}
++}
+\ No newline at end of file
+diff --git a/tools/fuse_provisioning/gen_fusescr.c b/tools/fuse_provisioning/gen_fusescr.c
+index e721cf6..d9d3d76 100644
+--- a/tools/fuse_provisioning/gen_fusescr.c
++++ b/tools/fuse_provisioning/gen_fusescr.c
+@@ -207,6 +207,32 @@ exit:
+ 	return ret;
+ }
+ 
++static int check_order_srkh(enum cfg_taal ta)
++{
++	enum sfp_order sfp = sfp_order_of(ta);
++
++	if (gd.srkh_order == SFP_ORDER_UNSET || sfp == SFP_ORDER_NONE)
++		return SUCCESS;
++
++	if (gd.srkh_order == SFP_ORDER_NONE) {
++		if (sfp == SFP_ORDER_LE)
++			printf("\nWarning: the SRKH words printed by CST must be"
++				" byte swapped for the little endian SFP of"
++				" PLATFORM, prefix them with le: once swapped\n");
++		return SUCCESS;
++	}
++
++	if (gd.srkh_order != sfp) {
++		printf("\nError: SRKH words are for a %s endian SFP, the SFP"
++		       " of PLATFORM is %s endian\n",
++		       (gd.srkh_order == SFP_ORDER_LE) ? "little" : "big",
++		       (sfp == SFP_ORDER_LE) ? "little" : "big");
++		return FAILURE;
++	}
++
++	return SUCCESS;
++}
++
+ int main(int argc, char **argv)
+ {
+ 	enum cfg_taal cfg_taal;
+@@ -261,6 +287,11 @@ int main(int argc, char **argv)
+ 	if (ret != SUCCESS)
+ 		return ret;
+ 
++	/* Check the SRKH le:/be: prefix against the SFP of PLATFORM */
++	ret = check_order_srkh(cfg_taal);
++	if (ret != SUCCESS)
++		return ret;
++
+ 	/* Fill fuse header structure */
+ 	ret = fill_fuse_structure();
+ 	if (ret != SUCCESS)
+-- 
+2.53.0
+
diff --git a/package/qoriq-cst/0002-create_hdr-allow-a-single-PRI_KEY-for-the-KEY_SELECT.patch b/package/qoriq-cst/0002-create_hdr-allow-a-single-PRI_KEY-for-the-KEY_SELECT.patch
new file mode 100644
index 0000000000..da260d255f
--- /dev/null
+++ b/package/qoriq-cst/0002-create_hdr-allow-a-single-PRI_KEY-for-the-KEY_SELECT.patch
@@ -0,0 +1,221 @@
+From c522c9bbf6fb94da1f2a0c3296b80027c16f08b2 Mon Sep 17 00:00:00 2001
+From: Leo Denieul <leo.denieul.yoshino@gmail.com>
+Date: Fri, 27 Nov 2026 15:15:33 +0100
+Subject: [PATCH] create_hdr: allow a single PRI_KEY for the KEY_SELECT SRK
+
+With several public keys in PUB_KEY, create_hdr requires PRI_KEY to
+list as many private keys, and stops otherwise:
+
+  PUB_KEY=srk1.pub,srk2.pub
+  KEY_SELECT=2
+  PRI_KEY=srk2.pri
+
+  Public and Private Key Count Mismatch
+
+However only the private key at the KEY_SELECT position is used to
+sign. Requiring all of them is a security issue: every SRK private
+key, including the spare ones meant to stay offline, has to be copied
+to the build machine, which raises the risk of a leak. A leaked spare
+key can no longer be used to replace a compromised one.
+
+Accept either a single PRI_KEY, used as the private key of the
+KEY_SELECT public key, or the full list as before. Any other count is
+still rejected.
+
+Check that each private key matches its public key (same RSA modulus),
+so that a wrong PRI_KEY or KEY_SELECT fails when the header is created
+instead of at boot. Add smoke tests for both cases.
+
+Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
+Upstream: https://github.com/nxp-qoriq/cst/pull/13/commits/2a88d34d619118e5f79aa0d67c547270d774afda
+---
+ common/crypto_utils.c                       | 64 +++++++++++++++++++++
+ common/include/crypto_utils.h               |  1 +
+ tests/smoke.sh                              | 25 ++++++++
+ tools/header_generation/create_hdr_common.c | 25 +++++++-
+ 4 files changed, 112 insertions(+), 3 deletions(-)
+
+diff --git a/common/crypto_utils.c b/common/crypto_utils.c
+index 0882cd0..c20a094 100644
+--- a/common/crypto_utils.c
++++ b/common/crypto_utils.c
+@@ -278,6 +278,70 @@ out:
+ 	return ret;
+ }
+ 
++/***************************************************************************
++ * Function	:	crypto_pri_matches_pub
++ * Arguments	:	fname_pri - Private Key File Name
++ *			key_ptr - Public key as filled by crypto_extract_pub_key
++ *			len - Length of key_ptr (modulus then exponent)
++ * Return	:	SUCCESS if the private key has the same modulus, else
++ *			FAILURE
++ * Description	:	Check that a private key belongs to a public key.
++ ***************************************************************************/
++int crypto_pri_matches_pub(char *fname_pri, uint8_t *key_ptr, uint32_t len)
++{
++	FILE *fp;
++	EVP_PKEY *pri_key;
++	BIGNUM *n_pub;
++	int ret = FAILURE;
++#if OPENSSL_VERSION_NUMBER >= 0x30000000L
++	BIGNUM *n_pri = NULL;
++#else
++	RSA *rsa;
++	const BIGNUM *n_pri;
++#endif
++
++	fp = fopen(fname_pri, "r");
++	if (fp == NULL) {
++		fprintf(stderr, "Error in file opening %s:\n", fname_pri);
++		return FAILURE;
++	}
++
++	pri_key = PEM_read_PrivateKey(fp, NULL, NULL, NULL);
++	fclose(fp);
++	if (pri_key == NULL) {
++		fprintf(stderr, "Error in key reading %s:\n", fname_pri);
++		return FAILURE;
++	}
++
++	n_pub = BN_bin2bn(key_ptr, len / 2, NULL);
++	if (n_pub == NULL)
++		goto out;
++
++#if OPENSSL_VERSION_NUMBER >= 0x30000000L
++	if (EVP_PKEY_get_bn_param(pri_key, OSSL_PKEY_PARAM_RSA_N,
++				  &n_pri) == 1 &&
++	    BN_cmp(n_pri, n_pub) == 0)
++		ret = SUCCESS;
++	BN_free(n_pri);
++#else
++	rsa = EVP_PKEY_get1_RSA(pri_key);
++	if (rsa != NULL) {
++#if OPENSSL_VERSION_NUMBER < 0x10100000L
++		n_pri = rsa->n;
++#else
++		RSA_get0_key(rsa, &n_pri, NULL, NULL);
++#endif
++		if (BN_cmp(n_pri, n_pub) == 0)
++			ret = SUCCESS;
++		RSA_free(rsa);
++	}
++#endif
++	BN_free(n_pub);
++out:
++	EVP_PKEY_free(pri_key);
++	return ret;
++}
++
+ /***************************************************************************
+  * Function	:	crypto_print_attribution
+  * Arguments	:	None
+diff --git a/common/include/crypto_utils.h b/common/include/crypto_utils.h
+index df0f568..67b78db 100644
+--- a/common/include/crypto_utils.h
++++ b/common/include/crypto_utils.h
+@@ -42,6 +42,7 @@
+ #define CRYPTO_HASH_CTX_SIZE	0x400
+ 
+ int crypto_extract_pub_key(char *fname_pub, uint32_t *len, uint8_t *key_ptr);
++int crypto_pri_matches_pub(char *fname_pri, uint8_t *key_ptr, uint32_t len);
+ void crypto_hash_init(void *ctx);
+ void crypto_hash_update(void *ctx, void *data, uint32_t len);
+ void crypto_hash_final(void *hash, void *ctx);
+diff --git a/tests/smoke.sh b/tests/smoke.sh
+index f719c41..8a7635a 100755
+--- a/tests/smoke.sh
++++ b/tests/smoke.sh
+@@ -92,6 +92,31 @@ if openssl version | grep -qE '^OpenSSL ([3-9]|[1-9][0-9])\.'; then
+ 	pass "SubjectPublicKeyInfo public key accepted"
+ fi
+ 
++for i in 1 2 3; do
++        ./gen_keys -k srk$i.pub -p srk$i.pri 2048 > /dev/null
++done
++srk_input() {
++        sed -e 's/^PUB_KEY=.*/PUB_KEY=srk1.pub,srk2.pub,srk3.pub/' \
++            -e 's/^KEY_SELECT=.*/KEY_SELECT=2/' \
++            -e "s/^PRI_KEY=.*/PRI_KEY=$1/" \
++                input_files/uni_pbi/lx2160/input_pbi_flexspi_nor_secure > input_srk
++}
++srk_input srk2.pri
++./uni_pbi input_srk > srk_sel.log 2>&1 || { cat srk_sel.log; fail "single PRI_KEY at KEY_SELECT"; }
++pass "single PRI_KEY at KEY_SELECT=2 of 3 SRKs"
++srk_input srk1.pri
++if ./uni_pbi input_srk > srk_bad.log 2>&1; then
++        fail "PRI_KEY not matching KEY_SELECT was accepted"
++fi
++grep -q "does not match" srk_bad.log || { cat srk_bad.log; fail "no mismatch error"; }
++pass "PRI_KEY not matching KEY_SELECT rejected"
++srk_input srk2.pri,srk1.pri,srk3.pri
++if ./uni_pbi input_srk > srk_nn.log 2>&1; then
++        fail "swapped PRI_KEY list was accepted"
++fi
++grep -q "does not match" srk_nn.log || { cat srk_nn.log; fail "no mismatch error for swapped list"; }
++pass "swapped PRI_KEY list rejected"
++
+ # Other tools
+ ./gen_fusescr input_files/gen_fusescr/ls104x_1012/input_fuse_file > fuse.log 2>&1 || { cat fuse.log; fail "gen_fusescr"; }
+ [ -s fuse_scr.bin ] || fail "fuse_scr.bin not created"
+diff --git a/tools/header_generation/create_hdr_common.c b/tools/header_generation/create_hdr_common.c
+index 6df563e..81b31a2 100644
+--- a/tools/header_generation/create_hdr_common.c
++++ b/tools/header_generation/create_hdr_common.c
+@@ -394,7 +394,7 @@ int create_hdr(int argc, char **argv)
+  ***************************************************************************/
+ int create_srk_calc_hash(uint32_t max_keys)
+ {
+-	int i, ret;
++	int i, pri, ret;
+ 	uint32_t key_len;
+ 	uint8_t ctx[CRYPTO_HASH_CTX_SIZE];
+ 
+@@ -415,7 +415,8 @@ int create_srk_calc_hash(uint32_t max_keys)
+ 	}
+ 
+ 	if (gd.option_img_hash == 0 && gd.option_srk_hash == 0) {
+-		if (gd.num_srk_entries != gd.num_pri_key) {
++		if (gd.num_pri_key != 1 &&
++		    gd.num_pri_key != gd.num_srk_entries) {
+ 			printf("Public and Private Key Count Mismatch\n");
+ 			return FAILURE;
+ 		}
+@@ -433,6 +434,22 @@ int create_srk_calc_hash(uint32_t max_keys)
+ 			gd.key_table[i].key_len = htonl(key_len);
+ 		if (ret != SUCCESS)
+ 			break;
++		if (gd.num_pri_key == gd.num_srk_entries)
++			pri = i;
++		else if (i == gd.srk_sel - 1)
++			pri = 0;
++		else
++			pri = -1;
++
++		if (gd.option_img_hash == 0 && gd.option_srk_hash == 0 &&
++		    pri >= 0 &&
++		    crypto_pri_matches_pub(gd.pri_fname[pri],
++					   gd.key_table[i].pkey,
++					   key_len) != SUCCESS) {
++			printf("PRI_KEY %s does not match PUB_KEY %s (key %d)\n",
++			       gd.pri_fname[pri], gd.pub_fname[i], i + 1);
++			return FAILURE;
++		}
+ 	}
+ 
+ 	/* Update the size of SRK Table */
+@@ -497,8 +514,10 @@ int parse_input_file(char **list, uint32_t num_list)
+ int calculate_signature(void)
+ {
+ 	int ret;
++	uint32_t pri = (gd.num_pri_key == 1) ? 0 : gd.srk_sel - 1;
++
+ 	ret = crypto_rsa_sign(gd.img_hash, SHA256_DIGEST_LENGTH,
+-		gd.rsa_sign, &gd.rsa_size, gd.pri_fname[gd.srk_sel - 1]);
++		gd.rsa_sign, &gd.rsa_size, gd.pri_fname[pri]);
+ 	if (ret != SUCCESS)
+ 		printf("Error in Signing\n");
+ 
+-- 
+2.53.0
+
diff --git a/package/qoriq-cst/0003-create_hdr-add-srkh-file-to-write-the-SRKH-as-gen_fu.patch b/package/qoriq-cst/0003-create_hdr-add-srkh-file-to-write-the-SRKH-as-gen_fu.patch
new file mode 100644
index 0000000000..f5d7a06d7e
--- /dev/null
+++ b/package/qoriq-cst/0003-create_hdr-add-srkh-file-to-write-the-SRKH-as-gen_fu.patch
@@ -0,0 +1,218 @@
+From 39360b136b98a570824400a7b292fd755b649468 Mon Sep 17 00:00:00 2001
+From: Vincent <vjardin@free.fr>
+Date: Sun, 6 Dec 2026 22:47:20 +0100
+Subject: [PATCH] create_hdr: add --srkh-file to write the SRKH as gen_fusescr
+ fields
+
+The SRK table hash is the value to fuse in the SFP SRKH registers and
+cannot be changed afterwards.
+
+The header tools print it as 8 SFP_SRKHR words that the user then
+copies into the SRKH_0 to SRKH_7 fields of the gen_fusescr input file
+by hand, a step where a typo, a wrong word order or a stale value fuses
+an SRKH that matches no image.
+
+The printed words are not always the ones to fuse. TF-A fuse_prov
+writes each SRKH_n field with a 32 bit core write, so on a little
+endian SFP (LX2160A, LS1028A, LS1088A, LS2088A) each word has to be
+byte swapped for the fused SRKH to match the hash.
+On a big endian SFP (LS1043A, LS1046A, LS1012A) the printed words
+are used as they are.
+
+--srkh-file <file> writes those 8 fields directly, in the byte
+order of the SFP of PLATFORM, with the le: or be: prefix that
+gen_fusescr checks against its own PLATFORM. A PLATFORM without a
+known SFP byte order is refused. It works with or without --hash.
+
+The smoke test feeds both byte orders to gen_fusescr: on a little
+endian SFP the SRKH of fuse_scr.bin is the SRK hash itself, and words
+made for the other SFP are refused.
+
+Reported-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
+Signed-off-by: Vincent Jardin <vjardin@free.fr>
+Upstream: https://github.com/nxp-qoriq/cst/pull/10/commits/a6b3cfcfe0e56fc8b24124eb9af448a7cbaa4b2f
+Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
+---
+ common/include/global.h                       |  3 +
+ tests/smoke.sh                                | 23 ++++++++
+ tools/header_generation/create_hdr_common.c   | 59 +++++++++++++++++++
+ .../create_hdr_pbi/create_hdr_pbi_main.c      |  1 +
+ 4 files changed, 86 insertions(+)
+
+diff --git a/common/include/global.h b/common/include/global.h
+index 9f8edd3..0e673b8 100644
+--- a/common/include/global.h
++++ b/common/include/global.h
+@@ -37,6 +37,7 @@ int create_srk_calc_hash(uint32_t max_keys);
+ int parse_input_file(char **list, uint32_t num_list);
+ int calculate_signature(void);
+ int create_img_hash_file(void);
++int create_srkh_file(void);
+ int append_signature(void);
+ int create_ie_file(char *file_name);
+ int read_file_in_buffer(uint8_t *ptr, char *file_name);
+@@ -150,6 +151,7 @@ struct g_data_t {
+ 	uint8_t srk_hash_flag;
+ 	uint8_t hdr_file_flag;
+ 	uint8_t entry1_flag;
++	uint8_t srkh_file_flag;
+ 	uint8_t rcw_file_flag;
+ 	uint8_t rcw_opfile_flag;
+ 	char pub_fname[MAX_NUM_KEY][MAX_FNAME_LEN];
+@@ -179,6 +181,7 @@ struct g_data_t {
+ 
+ 	char hdr_file_name[MAX_FNAME_LEN];
+ 	char img_hash_file_name[MAX_FNAME_LEN];
++	char srkh_file_name[MAX_FNAME_LEN];
+ 	char rsa_sign_file_name[MAX_FNAME_LEN];
+ 	char sg_file_name[MAX_FNAME_LEN];
+ 
+diff --git a/tests/smoke.sh b/tests/smoke.sh
+index 8a7635a..e48d634 100755
+--- a/tests/smoke.sh
++++ b/tests/smoke.sh
+@@ -67,6 +67,29 @@ run_hdr pbi_ta3   rcw_sec.bin    uni_pbi    input_files/uni_pbi/lx2160/input_pbi
+ grep -qE '^[0-9a-f]{64}$' srk_hash.log || fail "--hash did not print a 64 hex digit SRK hash"
+ pass "--hash prints SRK hash"
+ 
++# --srkh-file writes the SRKH fields for the SFP of PLATFORM, gen_fusescr checks them
++srkh_fuse() {
++	local input=$1 template=$2
++	./uni_sign --hash --srkh-file srkh.txt "$input" > srkh.log 2>&1 || { cat srkh.log; fail "--srkh-file $input"; }
++	grep -v '^SRKH_' "input_files/gen_fusescr/$template/input_fuse_file" > input_fuse_srkh
++	cat srkh.txt >> input_fuse_srkh
++	rm -f fuse_scr.bin
++	./gen_fusescr input_fuse_srkh > fuse_srkh.log 2>&1
++}
++srkh_fuse input_files/uni_sign/lx2160/input_kernel_secure ls2088_1088 || { cat fuse_srkh.log; fail "gen_fusescr with little endian SRKH words"; }
++[ "$(grep -cE '^SRKH_[0-7]=le:[0-9a-f]{8}$' srkh.txt)" = 8 ] || fail "srkh.txt: 8 le: words expected"
++hash=$(grep -E '^[0-9a-f]{64}$' srkh.log)
++[ "$(od -An -tx1 -j44 -N32 fuse_scr.bin | tr -d ' \n')" = "$hash" ] || fail "fuse_scr.bin SRKH is not the SRK hash"
++pass "--srkh-file, little endian SFP: fuse_scr.bin carries the SRK hash"
++srkh_fuse input_files/uni_sign/ls104x_1012/input_bootscript_secure ls104x_1012 || { cat fuse_srkh.log; fail "gen_fusescr with big endian SRKH words"; }
++for i in 0 1 2 3 4 5 6 7; do
++	want=$(grep -oE "SFP SRKHR$i = [0-9a-f]{8}" srkh.log | cut -d' ' -f4)
++	grep -qx "SRKH_$i=be:$want" srkh.txt || fail "srkh.txt: SRKH_$i differs from be: SFP SRKHR$i"
++done
++pass "--srkh-file, big endian SFP: the words as printed"
++srkh_fuse input_files/uni_sign/lx2160/input_kernel_secure ls104x_1012 && fail "gen_fusescr took little endian SRKH words for a big endian SFP"
++pass "gen_fusescr refuses SRKH words made for another SFP"
++
+ # Two step flow: --img_hash, gen_sign, sign_embed
+ cp hdr_bs.out hdr_bs.ref
+ ./uni_sign --img_hash input_files/uni_sign/ls104x_1012/input_bootscript_secure > two_step.log 2>&1
+diff --git a/tools/header_generation/create_hdr_common.c b/tools/header_generation/create_hdr_common.c
+index 81b31a2..b8d85cd 100644
+--- a/tools/header_generation/create_hdr_common.c
++++ b/tools/header_generation/create_hdr_common.c
+@@ -50,6 +50,7 @@ static struct option long_options[] = {
+ 	{"in", required_argument, 0, 'i'},
+ 	{"app", required_argument, 0, 'a'},
+ 	{"app_off", required_argument, 0, 'o'},
++	{"srkh-file", required_argument, 0, 'k'},
+ 	{"help", no_argument, &gd.help_flag, 1},
+ 	{0, 0, 0, 0}
+ };
+@@ -58,6 +59,9 @@ static void print_usage(char *tool)
+ {
+ 	printf("\t--verbose          Display header Info after Creation\n");
+ 	printf("\t--hash             Print the SRK(Public key) hash.\n");
++	printf("\t--srkh-file <file> Write the SRK hash as the SRKH_0..SRKH_7\n");
++	printf("\t                   fields of a gen_fusescr input file, in\n");
++	printf("\t                   the byte order of the SFP of PLATFORM\n");
+ 	printf("\t--img_hash         Header is generated without Signature.\n");
+ 	printf("\t                   Image Hash is stored in separate file.\n");
+ 	printf("\t--help             Show the Help for Tool Usage.\n");
+@@ -256,6 +260,11 @@ int create_hdr(int argc, char **argv)
+ 				printf("offset is %d\n", offset);
+ 				append_flag = true;
+ 				break;
++			case 'k':
++				strncpy(gd.srkh_file_name, optarg,
++					MAX_FNAME_LEN - 1);
++				gd.srkh_file_flag = 1;
++				break;
+ 			default:
+ 				 printf("?? getopt returned character code 0%o ??\n", c);
+ 		}
+@@ -373,8 +382,20 @@ int create_hdr(int argc, char **argv)
+ 		srk = (uint32_t *)gd.srk_hash;
+ 		for (i = 0; i < SHA256_DIGEST_LENGTH / sizeof(uint32_t); i++)
+ 			printf("\n\t SFP SRKHR%i = %08x", i, htonl(srk[i]));
++		if (gd.srkh_file_flag) {
++			gd.srkh_order = sfp_order_of(cfg_taal);
++			ret = create_srkh_file();
++			if (ret != SUCCESS)
++				return ret;
++			printf("\n\t SRKH fields written to %s",
++			       gd.srkh_file_name);
++		}
+ 	} else {
+ 		printf("\nSRK (Public Key) Hash Not Available");
++		if (gd.srkh_file_flag) {
++			printf("\nError: --srkh-file needs the SRK hash\n");
++			return FAILURE;
++		}
+ 	}
+ 	ret = get_apnd_img(gd.input_file);
+ 	if (ret != SUCCESS)
+@@ -554,6 +575,44 @@ int append_signature(void)
+ 	return SUCCESS;
+ }
+ 
++/***************************************************************************
++ * Function	:	create_srkh_file
++ * Arguments	:	NONE
++ * Return	:	SUCCESS or FAILURE
++ * Description	:	Writes the SRK hash as SRKH_0..SRKH_7 gen_fusescr fields
++ ***************************************************************************/
++int create_srkh_file(void)
++{
++	int i;
++	FILE *fp;
++	const uint8_t *b;
++
++	if (gd.srkh_order != SFP_ORDER_LE && gd.srkh_order != SFP_ORDER_BE) {
++		printf("\nError: --srkh-file: SFP byte order of PLATFORM unknown\n");
++		return FAILURE;
++	}
++
++	fp = fopen(gd.srkh_file_name, "w");
++	if (fp == NULL) {
++		printf("Error in opening the file: %s\n", gd.srkh_file_name);
++		return FAILURE;
++	}
++	for (i = 0; i < SHA256_DIGEST_LENGTH / sizeof(uint32_t); i++) {
++		b = gd.srk_hash + i * sizeof(uint32_t);
++		if (gd.srkh_order == SFP_ORDER_LE)
++			fprintf(fp, "SRKH_%d=le:%02x%02x%02x%02x\n", i,
++				b[3], b[2], b[1], b[0]);
++		else
++			fprintf(fp, "SRKH_%d=be:%02x%02x%02x%02x\n", i,
++				b[0], b[1], b[2], b[3]);
++	}
++	if (fclose(fp) != 0) {
++		printf("Error in Writing to file %s\n", gd.srkh_file_name);
++		return FAILURE;
++	}
++	return SUCCESS;
++}
++
+ /***************************************************************************
+  * Function	:	create_img_hash_file
+  * Arguments	:	NONE
+diff --git a/tools/header_generation/create_hdr_pbi/create_hdr_pbi_main.c b/tools/header_generation/create_hdr_pbi/create_hdr_pbi_main.c
+index 0f725ec..1ed76b6 100644
+--- a/tools/header_generation/create_hdr_pbi/create_hdr_pbi_main.c
++++ b/tools/header_generation/create_hdr_pbi/create_hdr_pbi_main.c
+@@ -45,6 +45,7 @@ static struct option long_options[] = {
+ 	{"out", required_argument, 0, 'h'},
+ 	{"in", required_argument, 0, 'i'},
+ 	{"sben", no_argument, &gd.option_sb_en, 1},
++	{"srkh-file", required_argument, 0, 'k'},
+ 	{"help", no_argument, &gd.help_flag, 1},
+ 	{0, 0, 0, 0}
+ };
+-- 
+2.53.0
+
diff --git a/package/qoriq-cst/Config.in b/package/qoriq-cst/Config.in
new file mode 100644
index 0000000000..9a12564d07
--- /dev/null
+++ b/package/qoriq-cst/Config.in
@@ -0,0 +1,12 @@
+config BR2_PACKAGE_QORIQ_CST
+	bool "qoriq-cst"
+	select BR2_PACKAGE_OPENSSL
+	help
+	  NXP Code Signing Tool for QorIQ and Layerscape secure boot.
+
+	  The purpose of this variant is to verify the signatures of
+	  the bootloader directly on the target before an update and
+	  not to generate keys. It prevents the target from bricking
+	  the board by verifying the signatures.
+
+	  https://github.com/nxp-qoriq/cst
diff --git a/package/qoriq-cst/Config.in.host b/package/qoriq-cst/Config.in.host
new file mode 100644
index 0000000000..c1e5d36e1f
--- /dev/null
+++ b/package/qoriq-cst/Config.in.host
@@ -0,0 +1,8 @@
+config BR2_PACKAGE_HOST_QORIQ_CST
+	bool "host qoriq-cst"
+	help
+	  NXP Code Signing Tool for QorIQ and Layerscape secure boot.
+	  Provides tools to generate keys, create security headers and
+	  sign firmware images, especially the bootloader.
+
+	  https://github.com/nxp-qoriq/cst
diff --git a/package/qoriq-cst/qoriq-cst.hash b/package/qoriq-cst/qoriq-cst.hash
new file mode 100644
index 0000000000..e846488386
--- /dev/null
+++ b/package/qoriq-cst/qoriq-cst.hash
@@ -0,0 +1,2 @@
+sha256  53c3d6279d2abb19f4a6f3cc4eb8c3be743124bc0e1de62ffe0406162944af61  qoriq-cst-c9ef0e6fd7edbcc99515ffd2770acf22dd9272cc.tar.gz
+sha256  7c8437ed27fc42fb35a90e3be5f1dfbe1b877058df1784eeb59057ceb5acc8cc  LICENSE
diff --git a/package/qoriq-cst/qoriq-cst.mk b/package/qoriq-cst/qoriq-cst.mk
new file mode 100644
index 0000000000..fc85c1860c
--- /dev/null
+++ b/package/qoriq-cst/qoriq-cst.mk
@@ -0,0 +1,45 @@
+################################################################################
+#
+# qoriq-cst
+#
+################################################################################
+
+QORIQ_CST_VERSION = c9ef0e6fd7edbcc99515ffd2770acf22dd9272cc
+QORIQ_CST_SITE = $(call github,nxp-qoriq,cst,$(QORIQ_CST_VERSION))
+QORIQ_CST_LICENSE = BSD-3-Clause
+QORIQ_CST_LICENSE_FILES = LICENSE
+
+QORIQ_CST_DEPENDENCIES = openssl
+HOST_QORIQ_CST_DEPENDENCIES = host-openssl
+
+define QORIQ_CST_BUILD_CMDS
+	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) \
+		CC="$(TARGET_CC)" \
+		LD="$(TARGET_CC)" \
+		CROSS_COMPILE="$(TARGET_CROSS)"
+endef
+
+define QORIQ_CST_INSTALL_TARGET_CMDS
+	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) \
+		MANPAGE="" DESTDIR=$(TARGET_DIR) \
+		prefix=/usr install
+endef
+
+define HOST_QORIQ_CST_BUILD_CMDS
+	$(HOST_MAKE_ENV) \
+	CFLAGS="$(HOST_CFLAGS)" \
+	LDFLAGS="$(HOST_LDFLAGS)" \
+	$(MAKE) -C $(@D) \
+		CC="$(HOSTCC)" \
+		LD="$(HOSTCC)" \
+		CROSS_COMPILE=""
+endef
+
+define HOST_QORIQ_CST_INSTALL_CMDS
+	$(HOST_MAKE_ENV) $(MAKE) -C $(@D) \
+		MANPAGE="" DESTDIR=$(HOST_DIR) \
+		prefix=/usr install
+endef
+
+$(eval $(generic-package))
+$(eval $(host-generic-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
