Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B60606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DO3uIvbk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BAvzklac
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21A4340572;
	Sat, 26 Dec 2026 17:57:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N1yZUNyB3QvO; Sat, 26 Dec 2026 17:57:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2C6C540580
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307867;
	b=kn+dmLSUdSR6RivMF3SYylrJwwdRBS+d9Ot4EMq0mFf5xSj0ncXED+CPhOuWWNMOP3y/
	 5H7lOjEvutrfPMvZyt5eeCNXp2q31SCn+MurPYlZSRt/v3AJg/Ew6L19I1fnA1Irn3lhV
	 oJCMbwPmTlvyhN5Nj4+rsoCqce/uqWTg/mEW0wawGLolEIHh69VqaJSVld2x48Lv7Q/Fg
	 gfXHdISFfYGr28kBYoS6Tb3R/Mrs+NVMwzz62Bnb1HRzZ/8BwsMjK9Vc5fCqaJTSFm7CV
	 oMxZJxUclA5u089VNkP+gJmYWhk1YgLmgJG1cpUG/Jq2f/XaasQfI9foPlc4gcbu1RQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307867;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=nZGwVMetx3IjEUAEglqaYCc31BFpaxwhBQeMqfRzKHc=;
	b=l0qGoPq1YfdtM4bhLwPT9yCHVr+v+DDC/cEzOZPyhEidMNHmkYumPPVip7bDwqr+jm7U
	 5QMlPugbz6f6PLbu7HDsKDMftBZoCq4wbiyYmlSrdIoj1H1jRjEHQ6triZ1xhFioYR4S1
	 0JiYtvO0QSVZEAfpS/Dkf+lJvRmuomEBmg5sCqQqaLXAnwwc7YEoHF+5qCprlv6nQoRev
	 gpFocsDiELKx2HfxND/+pYz/z8n2Z39LG7e3cCCS8jTNKs97Un0waAmZpEkuViAJKbbwk
	 EQnp9wWmmZZZHnVD3lzMFO4CIlLAYvszLIFr4oIuyIexuzOUT41tzZVsKIm19ceB2vg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307867;
	bh=nZGwVMetx3IjEUAEglqaYCc31BFpaxwhBQeMqfRzKHc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DO3uIvbk06QF41zsSc2lNM3oz7Vp/mT03I09r3Tanlmcpztf6i+IczelwXVJ1bvEF
	 r25zuJxjTauZUtNd4368JpXac9W+IdjRKvZi5tRPWggHYO/FF8X/xOtIcRXXsIIuNw
	 Jdpq2wr/QQJS+leYHfuV086Jdcvw9CSOaFTnwfm5ykQq/VasvvarW+a1lrS9zhsBOL
	 NdEOoUJaxvF0wzs681D7Ah+bq1gYOsC8yeyqJJQcvh3LUADZui4MyBK7IZCcIvYpE8
	 KDXndy7jJvvyetJafXKAufkr3ii1WGOUQE9QtWohgXOVSxkcxik6AuKOIxFpbTOx+J
	 jWu7gA8jSoOnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C6C540580;
	Sat, 26 Dec 2026 17:57:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 34BAE75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26EC74004D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RXfuwW9lGxS8 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:57:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EBB9F40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=BAvzklac
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EBB9F40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:41 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hW1Rx92avct6mhW1SxIw3t; Sat, 26 Dec 2026 18:57:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798307859; bh=ZmUR2nlo7AzC7aMQQiv3G549mORW5nkTOfMj0vGxIgM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=BAvzklac5TAva51mtrXxd85tuKrljOIGW+9XiDt2FyvgfwKid/vOQYk5GpdVB7mZF
 91KmusH88cV6p0lantgNbMSBT8zo8eIbVePqS+C61KR/M6SIvBWey8IM6ClpoK1TH3
 0TDf+2uB+LfKugA5/DN/M/g4zEo+78Xb5cRo+lo+OSX2klW0uno6QzNo+Eme3d4FcH
 d0esi1bLS+nbPeH97omcHTdQ8xIjLCrrD0UJrUNUe8zScbP67Gi3P9mNOvdpxuznaS
 4DSMEw8o2SEkZ8Q36KzYzmJR34uYa3TEhx5vjJ5KF/IrXqmUGgkJQRWHt1Wp04aknm
 g+jpoSRlLkv8w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, geomatsi@gmail.com, lkundrak@v3.sk, ju.o@free.fr, 
 kanakshilledar@gmail.com, jan.kraval@gmail.com, kanak.shilledar@axis.com, 
 dlemoal@kernel.org, michel.stempin@wanadoo.fr, jagan@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com, festevam@gmail.com, outtierbert@gmail.com
In-Reply-To: <20261226163840.397707-3-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
 <20261226163840.397707-3-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 18:57:38 +0100
Message-ID: <179830785888.3509704.4171268969913074048@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfArIhy6+f4Q3+xdRJ8U7dK8zdG93dj9YbWqaNcopwHCTR5k/nO4FYD6QVcaf60s+JOHAuehnptIhHKcK6k8m5gos3A1DW0no1wEYMGljUXj2I2IBQyPP
 yPHaJPWxuu7EIByeYnz8yKNw6bv127Aam5Qe+r6VGLekZ6Emy2up4w/WPvRPcZTWijiZ+W0SOrB/QAUCyubOeld7QKgPFWORMgBr2vcndY0vLj2Unz85AUOk
 bcpkg2grmaDTx2YorljvvHatGHQLGv4EK1380H1Ve9BFUjD4eKB/0kbKQl16Ho8Hk6nm2EaWYaVBk9T6bbhMVxpag7Q30046RvHZ5FQtLSHas9vPLQ0C/mfZ
 nL+Wj/sDCRpcRpHV8uZiZ7B3rmoc+9ZG0meMb7VQxYZP1kkkJKo/esHSlqT6VACdy7G9Yk2FKWyAVOA+w82VG+9tKDTnU5N8nFI7UAgGLBjFqyoEfv0FdxI6
 c6fKUbZIo6hQdzxisdwj9vp8NuJrIT22JXDzyqyCFTDVS8OnL0Zvr00kDCBFSKNTNIc+fXM2CMp/3nf8MZX1Bd25pHVw/z/FioqDHcCnnMmTEs41cjLNPJLa
 aLYJOJG4FSf1TX5Qj5ua4BJiIgowPSqE0Otp+A2ikZEjKyd1snkT5U6X0/sY4NkfT1H3nCJSpIYWcnwRN3BVJt+Q
Subject: Re: [Buildroot] [PATCH 02/19] system: add an option to set up Wi-Fi
 at boot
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +config BR2_SYSTEM_DHCP_WIFI

I found two cases where we generate a configuration that can't work.

With SysV init, ifupdown scripts and wpa_supplicant enabled, I could
set the Wi-Fi interface even with BusyBox and ifupdown both disabled.
S40network then calls an absent /sbin/ifup.

I also tried setting both DHCP options to wlan0. BusyBox ifup -n -a
exited 1 with 'interface declared auto twice', before bringing up lo.

Would you be OK with giving the Wi-Fi stanza precedence in that case?
With the change below I got one wlan0 stanza and ifup accepted it.
Using eth0 and wlan0 together still generated both stanzas.

--- a/system/Config.in
+++ b/system/Config.in
@@ -538,6 +538,7 @@
 	default ""
 	depends on BR2_INIT_BUSYBOX || BR2_INIT_SYSV
 	depends on BR2_PACKAGE_IFUPDOWN_SCRIPTS
+	depends on BR2_PACKAGE_BUSYBOX || BR2_PACKAGE_IFUPDOWN
 	depends on BR2_PACKAGE_WPA_SUPPLICANT
 	help
 	  Enter here the name of the Wi-Fi interface (E.G. wlan0) to
@@ -548,9 +549,10 @@
 
 	  If left empty, no Wi-Fi interface is configured.
 
-comment "automatic Wi-Fi configuration needs ifupdown scripts and wpa_supplicant"
+comment "Wi-Fi needs BusyBox or ifupdown, ifupdown scripts and wpa_supplicant"
 	depends on BR2_INIT_BUSYBOX || BR2_INIT_SYSV
-	depends on !BR2_PACKAGE_IFUPDOWN_SCRIPTS || !BR2_PACKAGE_WPA_SUPPLICANT
+	depends on !BR2_PACKAGE_IFUPDOWN_SCRIPTS || !BR2_PACKAGE_WPA_SUPPLICANT || \
+		!(BR2_PACKAGE_BUSYBOX || BR2_PACKAGE_IFUPDOWN)
 
 endif # BR2_ROOTFS_SKELETON_DEFAULT
 
--- a/package/ifupdown-scripts/ifupdown-scripts.mk
+++ b/package/ifupdown-scripts/ifupdown-scripts.mk
@@ -20,8 +20,11 @@
 endef
 
 IFUPDOWN_SCRIPTS_DHCP_IFACE = $(call qstrip,$(BR2_SYSTEM_DHCP))
+IFUPDOWN_SCRIPTS_WIFI_IFACE = $(call qstrip,$(BR2_SYSTEM_DHCP_WIFI))
 
 ifneq ($(IFUPDOWN_SCRIPTS_DHCP_IFACE),)
+# When both options name the same interface, use the Wi-Fi stanza.
+ifneq ($(IFUPDOWN_SCRIPTS_DHCP_IFACE),$(IFUPDOWN_SCRIPTS_WIFI_IFACE))
 define IFUPDOWN_SCRIPTS_DHCP
 	( \
 		echo ; \
@@ -32,6 +35,7 @@
 		echo "  hostname \$$(hostname)"; \
 	) >> $(TARGET_DIR)/etc/network/interfaces
 endef
+endif
 define IFUPDOWN_SCRIPTS_DHCP_OPENRC
 	echo "ifup $(IFUPDOWN_SCRIPTS_DHCP_IFACE)" \
 		> $(TARGET_DIR)/etc/ifup.$(IFUPDOWN_SCRIPTS_DHCP_IFACE)
@@ -40,8 +44,6 @@
 endef
 endif
 
-IFUPDOWN_SCRIPTS_WIFI_IFACE = $(call qstrip,$(BR2_SYSTEM_DHCP_WIFI))
-
 ifneq ($(IFUPDOWN_SCRIPTS_WIFI_IFACE),)
 define IFUPDOWN_SCRIPTS_WIFI
 	( \

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
