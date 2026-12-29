Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38973606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SratQck5;
	dkim=temperror header.d=git.sr.ht header.i=@git.sr.ht header.a=rsa-sha256 header.s=20240113 header.b=bxDAjIX8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17A3D80C0F;
	Tue, 29 Dec 2026 14:11:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dR9y4dTXLeQS; Tue, 29 Dec 2026 14:11:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8FD9580A88
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798553467;
	b=Jfg38OAKuGCGjT1fYPF1KYubSPp1uHUhYwaKUxb2iWpzlltJEn4aFtJ95UIGJ1gdIYES
	 9AULFf3XEc+jVWSB/6zbrdeLu8cFlUFAwqTa9GQLN5VR0hULEnC4fiag1bzsN9J+Ew9/0
	 E87mjJJzxohvebQcPgXNJ92PV4ZBkp0+FgCcm805k4lZMPW5L3o68+2WX80GPNNtthtxM
	 Oy/5bAtbTjbqotB/oaf4Gtl32AwGuFt3LZuf8C1ldLLH+0GUkal1naE10wDMGKqLL28LO
	 ncNbZZEv1V3HYCP/XP+7DDKHnPZ46u5BmHTuCVdv69daD5Wg55v+rBtxD+qDQfWeFwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798553467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Message-ID:X-Mailer:In-Reply-To:To:
	 Cc:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=h9b2dQbc6HfYR9QX7snnEbcym1zXbnIqZ0x1+nvlPlo=;
	b=e+/FdMSvk4xnmQgv4tU1rG+2V63k3WDR2Hi3m+9YLWVRwpRy6qcYFERGFqc+o4JOYgIW
	 ufPYN1vCqtRPjDgtUBq0yWesTgrKe+nZHEI7cd1Xsp7Zkd4pbLwVP28mzCeZ+YhShormU
	 Iem8awu3RIw80varklcaTVrQOScgqxmBy5vgkh7JXCWm2HKo+tdNdlceiCJDIKbZJKUAk
	 MHkBB/iUBI+9oMkjN0BdwsMlzUNJm8s/hq3oU1KOHaJK40ZOTRHJIAAex8dFfQ8H1xr2q
	 YcRN2EbhcheA43LUctUSwkz6gLDtVgAwoa0xdb1lPGrIidANbT+1k6mFoVw6EBhsEcQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798553467;
	bh=h9b2dQbc6HfYR9QX7snnEbcym1zXbnIqZ0x1+nvlPlo=;
	h=From:Date:In-Reply-To:To:Cc:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=SratQck5vynAJFsGuhUl+lp5yuEWfAmg6K2SkrHKzLv5hvkit8LdmIS0iIJ1ova90
	 9ApcV0p9HTWNNxMViW+Uoi3h9qeXVxo3IOBBUAeMnbkyHxG+jjhCfdAZkSL8D0bJYu
	 aLxqrlVLjFJ4GjiHxZmnuyRjIcYoHqijjl54MP1rp/YEfDVhdLLmD3ouB5haD9rn6m
	 oVEpR2l9ShC0J3juEUDKkwtJztBia69cf88GHHJlN74x1Hdp403vUHGG1fPChV5BBd
	 X8Vj1B0MtTJrGCzq1NPp/YecMkt8fkF5r1gUjhRsuHBefrojqs1ao7f9jvYYb+IxRI
	 7UiUqPSdDRMyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FD9580A88;
	Tue, 29 Dec 2026 14:11:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 83EFF1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:11:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 697084008F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:11:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bSaOfHDlzBfw for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:11:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 104094007C
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=46.23.81.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.23.81.152;
 helo=mail-a.sr.ht; envelope-from=outgoing@sr.ht; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=git.sr.ht
Received: from mail-a.sr.ht (mail-a.sr.ht [46.23.81.152])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 104094007C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:11:03 +0000 (UTC)
DKIM-Signature: a=rsa-sha256; bh=ozVUuogFn0cOrEwb7du6ACKrZ6P1yz4Ky4IXmvPcpeI=; 
 c=simple/simple; d=git.sr.ht;
 h=From:Date:Subject:Reply-to:In-Reply-To:To:Cc; q=dns/txt; s=20240113;
 t=1798553072; v=1;
 b=bxDAjIX8JdeGuz0CzRm5X7zumbRu2g2oHVFR9giZxyVVLyNp/DZsD/fbSKCJmKZltJZ+0LfH
 wJuFGyAJJ5Bmm64HijKEMeFILdgLGCaIfZMK1i0UeajmbNF5lHQ/DaafzAOC6PDHwOUpwFs9tNZ
 nDAjLRCdP9Gjyq2fhoGXNo6m+a4EHCjDijR9JD0NM4XFi+hP1XoNlJMj876L/BQ7plUlBVXdcgy
 44ncyBi9vePfpSfny68Dm6SWh13yQA7moS+NjjoNqYTR4e1o80HS/bIy9lXsK2VhEsA5r+aAxbn
 NuBk0iwIZzjQkPQgrVkScdD9G4pYNEecKzWBh5Bw61Stg==
Received: from git.sr.ht (unknown [46.23.81.155])
 by mail-a.sr.ht (Postfix) with ESMTPSA id A05C3235FB;
 Tue, 29 Dec 2026 14:04:32 +0000 (UTC)
From: ~ysi-camerona <ysi-camerona@git.sr.ht>
Date: Tue, 29 Dec 2026 07:37:17 -0600
Message-ID: <179855307230.3767.17531364873984843933-1@git.sr.ht>
X-Mailer: git.sr.ht
In-Reply-To: <179855307230.3767.17531364873984843933-0@git.sr.ht>
To: buildroot@buildroot.org
Cc: giulio.benetti@benettiengineering.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH buildroot v2 1/1] package/rpi-pinctrl: create
 package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Reply-To: ~ysi-camerona <cameron.auser@yardi.com>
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

From: Cameron Auser <cameron.auser@yardi.com>

pinctrl supersedes raspi-gpio for GPIO control on Raspberry Pi boards.

Signed-off-by: Cameron Auser <cameron.auser@yardi.com>
---
Changes v1 -> v2:
  - Drop select BR2_PACKAGE_LIBGPIOD2 (suggested by Giulio)
  - LICENSE -> LICENCE in LICENSE_FILES (suggested by Giulio)
  - Add DEVELOPERS entry (suggested by Giulio)
  - Bump to latest upstream (commit 0042bc49)
  - Rebased on current master

Tested on a Raspberry Pi CM4 with the CM4 IO board.
---
 DEVELOPERS                           |  3 +++
 package/Config.in                    |  1 +
 package/rpi-pinctrl/Config.in        | 10 ++++++++++
 package/rpi-pinctrl/rpi-pinctrl.hash |  3 +++
 package/rpi-pinctrl/rpi-pinctrl.mk   | 13 +++++++++++++
 5 files changed, 30 insertions(+)
 create mode 100644 package/rpi-pinctrl/Config.in
 create mode 100644 package/rpi-pinctrl/rpi-pinctrl.hash
 create mode 100644 package/rpi-pinctrl/rpi-pinctrl.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 5d8bb02c96..a65d37976d 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -620,6 +620,9 @@ F:	configs/ti_am62px_sk_defconfig
 F:	configs/ti_am62x_sk_defconfig
 F:	configs/ti_am64x_sk_defconfig
 
+N:	Cameron Auser <cameron.auser@yardi.com>
+F:	package/rpi-pinctrl/
+
 N:	Carlo Caione <carlo.caione@gmail.com>
 F:	package/jailhouse/
 F:	package/sunxi-boards/
diff --git a/package/Config.in b/package/Config.in
index ba80002708..fa878ae399 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -598,6 +598,7 @@ endmenu
 	source "package/rng-tools/Config.in"
 	source "package/rockchip-mali/Config.in"
 	source "package/rockchip-rkbin/Config.in"
+	source "package/rpi-pinctrl/Config.in"
 	source "package/rs485conf/Config.in"
 	source "package/rtc-tools/Config.in"
 	source "package/rtl8188eu/Config.in"
diff --git a/package/rpi-pinctrl/Config.in b/package/rpi-pinctrl/Config.in
new file mode 100644
index 0000000000..c4b0140983
--- /dev/null
+++ b/package/rpi-pinctrl/Config.in
@@ -0,0 +1,10 @@
+config BR2_PACKAGE_RPI_PINCTRL
+	bool "rpi-pinctrl"
+	help
+	  pinctrl is a more powerful replacement for raspi-gpio,
+	  a tool for displaying and modifying the GPIO and
+	  pin muxing state of a system. It accesses the hardware
+	  directly, bypassing the kernel drivers, and as such
+	  requires root privilege
+
+	  https://github.com/raspberrypi/utils
diff --git a/package/rpi-pinctrl/rpi-pinctrl.hash b/package/rpi-pinctrl/rpi-pinctrl.hash
new file mode 100644
index 0000000000..8c4c1c076a
--- /dev/null
+++ b/package/rpi-pinctrl/rpi-pinctrl.hash
@@ -0,0 +1,3 @@
+# Locally computed:
+sha256  18c104af522e64251b9c72623d34a0a1926ed67537c7e4a9414bd130dbdbb9d9  rpi-pinctrl-0042bc493d71c86f15c502c3cf34a1e2bab62842.tar.gz
+sha256  731da956431d1a7c5073e7ee5ebe01f54e359c5339310b32f0893c6fe6507d5a  LICENCE
diff --git a/package/rpi-pinctrl/rpi-pinctrl.mk b/package/rpi-pinctrl/rpi-pinctrl.mk
new file mode 100644
index 0000000000..80f2c4b433
--- /dev/null
+++ b/package/rpi-pinctrl/rpi-pinctrl.mk
@@ -0,0 +1,13 @@
+################################################################################
+#
+# rpi-pinctrl
+#
+################################################################################
+
+RPI_PINCTRL_VERSION = 0042bc493d71c86f15c502c3cf34a1e2bab62842
+RPI_PINCTRL_SITE = $(call github,raspberrypi,utils,$(RPI_PINCTRL_VERSION))
+RPI_PINCTRL_LICENSE = BSD-3-Clause
+RPI_PINCTRL_LICENSE_FILES = LICENCE
+RPI_PINCTRL_SUBDIR = pinctrl
+
+$(eval $(cmake-package))
-- 
2.54.1
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
