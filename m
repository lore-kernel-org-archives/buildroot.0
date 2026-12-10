Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDA2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aJZqSoDi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24D9660B77;
	Thu, 10 Dec 2026 19:55:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l2zr6oOm1G1O; Thu, 10 Dec 2026 19:54:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 16CD060B4F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932498;
	b=gDd1a2gEBvlB+h7ln7Mz8WuZwRaxM3aF0E6BCRLa1aPxj3E+CkTvJk1QwwFFte3kEa61
	 qIjVJJK1WJYZKR5SF4fcjpdwZIs6NSJmzT/JMtnL7EofwIjAV3M8v4o/G2q+6Lr2iqAJg
	 mlSpZANtHGwofHtZfV0NFwD5jiqp2Jt7cvp0QPOm4OvuGCvuAwaSdHT4JjX6c67sxG/kK
	 3bhETLcYZEddWXfy3vPoLzPGqTyxK+FTNwhVaAoTxSxY+atp4mG4tWAjdJY5YlfLfYGUR
	 TuuU4OllC67OabaUrSB1VAVGNziEmJ13W370aNVVmrR7/pacX/Ijm/hEw/NTJ+Rujhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ujG8AO/siey7tsMALG9JAp3WVlXLXWfUCRDpNw/SRi0=;
	b=SuDKm7mr+vaHUleuf6sL9K7T2mnnAk9FVw2zuzTCeUz8pgziXzXXtk6AWFpcCdmsE60M
	 C4sXyIUOMhiXDqFQxYmG4f3/scZMsH7+Y1G4yYjQqoIo4XELgokm+sG+BmNy/0kJFmDUU
	 fVGY53lePYotgnNX/z9UftrvoHn5vV5TUoqObVvOOsyJssnvy/reBKDVCEu/8OWvymlFi
	 6Howct92w4lnvxpWTxgPX0AqDcXS64IQfA1z1ofj4wWjuGDj8+7Z6hHdMYJirWDgCAbNG
	 CK/YmJ5YWzGNHe3B6rcOsqfKQcAmBlrGJqS6Y0efVvwhKbBK3+e83xJ5Qv18sTXGfUg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796932498;
	bh=ujG8AO/siey7tsMALG9JAp3WVlXLXWfUCRDpNw/SRi0=;
	h=Date:References:In-Reply-To:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=aJZqSoDiMH45cq6mEJiCTQjL2A55z+rpWD2P9uEJtA/QIMBrc30nHDtL0xefadtLx
	 1gPiuzfMj2c8dep4W/oLEqZ42vWKpUCg7qxXlUCCPK+LxSUJG/7hhRo42gDKLe9hgy
	 ggITf3qhcX6dUQs6ogIO8Y3w+6lvOlwmyfui6E3yYDGCu10usrR8BUTnT45tezp/wl
	 RLodxgWA+hyMmcZG/Aj3zVPbcU92DLePJMIK0i8MnnnS7zFIG3RPwanSKWmmUq5uin
	 FefelrSZVcRRaZdIfhrc/wCkAggUlpBoBYq4V15cHQcnganhQuJv864KGt8WF3hd4f
	 B0TCsw2rDbmiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16CD060B4F;
	Thu, 10 Dec 2026 19:54:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BEEA426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F3CF260874
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dsve3hCt4sPP for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4060B60B27
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=luca.ceresoli@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4060B60B27
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 344BB4E41961;
 Thu, 10 Dec 2026 19:54:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0A70C60861;
 Thu, 10 Dec 2026 19:54:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8173E11ED1371; Thu, 10 Dec 2026 20:54:49 +0100 (CET)
Date: Thu, 10 Dec 2026 20:54:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-ti-sgx-updates-bbb-v1-4-9fa12ce11d8d@bootlin.com>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
To: buildroot@buildroot.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 4/5] configs/beaglebone: linux: enable fragment
 for GPU
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Luca Ceresoli via buildroot <buildroot@buildroot.org>
Reply-To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?utf-8?q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel built by this defconfig uses the in-tree omap2plus_defconfig,
which does not enable the options needed for the GPU to be enabled. Add the
fragment, so that if the userspace components get enabled the GPU is fully
supported.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 configs/beaglebone_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/beaglebone_defconfig b/configs/beaglebone_defconfig
index 134ec3fe0c8e..09d72528d471 100644
--- a/configs/beaglebone_defconfig
+++ b/configs/beaglebone_defconfig
@@ -14,6 +14,7 @@ BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.56"
 BR2_LINUX_KERNEL_DEFCONFIG="omap2plus"
+BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/beagleboard/beaglebone/linux-sgx.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="ti/omap/am335x-evm ti/omap/am335x-bone ti/omap/am335x-boneblack ti/omap/am335x-bonegreen ti/omap/am335x-evmsk ti/omap/am335x-boneblue ti/omap/am335x-boneblack-wireless ti/omap/am335x-bonegreen-wireless ti/omap/am335x-bonegreen-eco"
 BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
