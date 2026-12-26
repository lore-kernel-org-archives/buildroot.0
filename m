Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888D6606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 17:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XM2IfeJd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NJPkc4rz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 61C9D605D1;
	Sat, 26 Dec 2026 17:57:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SCM-a51PkAR; Sat, 26 Dec 2026 17:57:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 70FBD60631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798307870;
	b=l1/cvJcdRlx6HXagt0sVb0I+oVFn0zukp781B5RO0/zXiyBr9LGGbHYtNdce4eNcf308
	 JqFvWw/TCCDtia86zgGTVsm5oEcM265TxwJ0wG6Bq7ZIqaQUSukBxSE2huqSx2J+2X5g7
	 D3Q6dYTR+nw9wsB8dbrKNWvyCeEKMQySOEqsAAgdTzjT4+XNQm2eWLXKo3IQDxeVJmgDf
	 le4q/DKyUnxe8zqNsIJiFppUFpM9KNFKDzKDNFIL0FWZKT4fsZhk76GJboEVUL0uhuwcr
	 SEdzmV1X2ggkCgbtqCVmfuHm0zGn60o8SMJ8D4MEyU8cwuSo8PMt5kzq+o9g2Rz4ARg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798307870;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=oxNfOlnNK70T9kqjS1wHxhN3jDyWY012zEaS3QXw/zg=;
	b=oPiKm3+8JF0YunGphsM50d8ZNZ2vsQX4GasdT+ZGILTZVhvZxOzf+BYJoAaxVkxcf7bL
	 ru8hKwHBReM2eA9yhFM9OqzIwg/hzEhA4dG5jfJt5X6+80XY23i0PqOGtUF1sGeet0POb
	 dlJBPaKWgyEpEg099Ly9BQalYlTmEywyv5gIFwqlICrLtMYH0pdFJ4SBUOtIwrhMkTU9b
	 sJGzpYbdUwUuG1eg9ORvCBJ3yhtoHhsSC9tirpw8wenmYtqFJFyAJ09Jsg2lyymTMw08F
	 1x/ThIOxOlnvXslxWD5i2drSczk9fn3JedVPbHuLfHtDwv3jaQ9tTu6hHhOtRuKfp/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798307870;
	bh=oxNfOlnNK70T9kqjS1wHxhN3jDyWY012zEaS3QXw/zg=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XM2IfeJd1EjrxiMoY6z/WrdpYM9EewOYAMC3ctXlrzScXryLzuIkZiTTBTReG7SNX
	 wJ+ntbUXJGjaQ9xTj2R0ioetHwCvjAtRK9EhSzTek3j/6jB2CjGH1R30sHYqZB+Q8b
	 btCLq3c0VKvGtlq06wp0gtGjtFx2d5SPc80AfGc/GSgIFdRmRUW1wCcW2EJaEsRaIA
	 VkBYdSxGVjNgl7YR/fCq9aBIFUdko6FgHHtDWTxAbHgdkfLerHShU4YRxiKIXb6r4y
	 O/KOO6QPvdN9oufi8O+PSIdYpvgeTEOQCfK6UxEOU1pGlfRechApqZLCOwQt5l04Mh
	 cbuei8mQ156Ow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70FBD60631;
	Sat, 26 Dec 2026 17:57:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FDEC2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 71E4240580
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zIqA6CKnIhgx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 17:57:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EB2CB40572
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NJPkc4rz
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB2CB40572
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 17:57:41 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hW1Rx92avct6mhW1TxIw4E; Sat, 26 Dec 2026 18:57:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798307860; bh=4EX9u1OaczHC6bQW7jFz0E1c3ARqk8yQPHlW3ot+vuQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NJPkc4rzByikV5qxRKeKkZlv0FbF0cKYsBHye1Gxkz/hAiiezl/y6YCZrBDasWC2Y
 Wm3FK+3YuI1ejhlPdUCUivaPCSCDaKV1o6wWSHr7AM9gc2pB28ooSwZMFtpbddnKo9
 9cGA9xDHfP9KKI9tu8msdsBBSNjOeJaqoXmNCiRaQ21ujnwd/skAbqxGPM+DM/AHc+
 MGZyr8TiEg7mE42vqb/MaZVAiyDVeKftdTzcJ6yvA4NzEpE0Y5/u9Tt3Y8K+nCtDpe
 HF9z7VxER8MyVjHDhDNknVCRYwmAEjDF8Qv1+kx1eq8ce/sKL6Cviz3dy598Upzu55
 dU85oASVgUEPQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, geomatsi@gmail.com, lkundrak@v3.sk, ju.o@free.fr, 
 kanakshilledar@gmail.com, jan.kraval@gmail.com, kanak.shilledar@axis.com, 
 dlemoal@kernel.org, michel.stempin@wanadoo.fr, jagan@amarulasolutions.com, 
 thomas.petazzoni@bootlin.com, festevam@gmail.com, outtierbert@gmail.com
In-Reply-To: <20261226163840.397707-4-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
 <20261226163840.397707-4-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 18:57:39 +0100
Message-ID: <179830785986.3509704.4249558672930872943@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN+1rPZ/Twf8BgBzgSRpf9YckQuacLTAD6TVvZyl3AncFzo5kyJ/FNmDDsXDr/xTXrLpHaXMefcoDv4RY02dHD1xMd4YMbAnp6xrlCbip4SFnvQ3JvLS
 CJS3T8cypcdn4gOPc6mbr94pNdsGinoa+TJgHYUik/yJL9ZxMBhrAmKO1pql6EMv0l7TL4iQz4Qrk9U0TisdRE64laxeoFPeyy79kDcKm90MDSTqU9qh6FMy
 VXfe9McyTN7NSNqLDkTl2ZQlaKN70yFg6bClNCzM8NnqG+2mbE2kRg5sWi5Yh+GDOv/iNZhBFX2EeT4MoNKalf8bFTIlRojsuL49bZXYlPD9hJ5yLzrEyUR7
 uAeoFOAnmtdSNTCEtILObcSLeT9PvMjqs9+CUjOMgvN6bnTHwoaM2eaL+y2OMAuA703dXCmCCBXT055yTO9y1fIbooKfU+o60hmx3PhKQF2QTA8e+xvQvK8o
 pyiEnEl99mewR/fuiCbcvkZVR+tFbhwm6f+E7XXhcxoTpgb9B5ovmg+CxdTaF7fbEKsVyArwFSp2P1UfgOppICk8TIC+uzuvAKKMe96VnttGjBvzHFaTbm7e
 gaL11ONzdIeeZmCvlYyO2pySSTRQBJyNXUDTlKJt5f5s+2vSTZQ5I1osWQuz28GEXXzwS756/Ec9zEWNTELGM4mR
Subject: Re: [Buildroot] [PATCH 03/19] docs/manual: document Wi-Fi support
 in defconfigs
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +  appear, then starts +wpa_supplicant+ and the DHCP client.

With the default BusyBox configuration, ifup runs udhcpc before
/etc/network/if-up.d/wpasupplicant. The -b flag lets udhcpc continue
in the background. The 15-second wait is for the interface to appear,
not for association or a DHCP lease.

I'd also mention that /etc has to persist across reboots. A writable
tmpfs lets save_config succeed but loses the network at reboot.

--- a/docs/manual/adding-board-support.adoc
+++ b/docs/manual/adding-board-support.adoc
@@ -81,8 +81,11 @@
   +BR2_PACKAGE_WPA_SUPPLICANT_CLI+.
 
 * Set +BR2_SYSTEM_DHCP_WIFI+ to the name of the Wi-Fi interface, usually
-  +wlan0+. At boot, Buildroot waits up to 15 seconds for the interface to
-  appear, then starts +wpa_supplicant+ and the DHCP client.
+  +wlan0+. This option is available with BusyBox init or SysV init.
+  Enable the ifupdown scripts and either BusyBox or ifupdown. At boot
+  the scripts wait up to 15 seconds for the interface to appear.
+  With the default BusyBox configuration, +udhcpc+ can continue in
+  the background while the post-up hook starts +wpa_supplicant+.
 
 * If the Wi-Fi driver is a module, use _mdev_ or _eudev_ for the +/dev+
   management, so that it is loaded at boot. _eudev_ renames +wlan0+, unless
@@ -94,7 +97,9 @@
 
 * In the +readme.txt+ file of the board, point to this section.
 
-To connect the board to a network, run +wpa_cli+ on the board:
+To connect the board to a network, run +wpa_cli+ on the board.
+Use the network number returned by +add_network+ in the commands
+that follow (here it is +0+).
 
 ----
 # wpa_cli -i wlan0
@@ -111,4 +116,7 @@
 line. For a hidden network, also add +set_network 0 scan_ssid 1+.
 
 The network is saved in +/etc/wpa_supplicant.conf+, so the board connects to
-it at every boot. This needs a writable +/etc+.
+it at every boot. This needs a writable +/etc+ that persists across
+reboots. For a read-only root filesystem, provide a writable,
+persistent location for the configuration or provision the file
+before building the image.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
