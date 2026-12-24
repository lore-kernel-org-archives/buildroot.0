Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EDA606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A6HT5WXZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 42013605D3;
	Thu, 24 Dec 2026 14:52:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XF5lG8hZSr8Q; Thu, 24 Dec 2026 14:52:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 60CFC60627
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123923;
	b=BkP2Vkt0cHb1UJCqG45XU/pwPQTJAa2Ag5LjCWKvd+M+5BxPwhdd8YhcpYCwYpBPQxKC
	 AlnjelRsO345tpdoAv+8NOccw1pWm4NDSkvwxC2D/zQbplyp6yMQGHbb5mMYINhP7JkQn
	 WLCo+qzso1E2EEF/IGaLxCApbF8YAdS4N22Ju9os0ANi4RHDL0JlTwD/2GKk8dFPG9WHu
	 T1GtydJIJ5bX8OmrXdaM9TVjGepleRxHOrWMqxgrLBoLyDKXlIp/5mLnnWtC1QVP+u71Q
	 PncUxPgKLJj1Obipth7WF2HUkZsfvGDoSf2iWohdL2kPCNwmu2gIpOi1XwZIOqM5k6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NXOCIKlf1aIccrI01nyd+QMZYY0wXPsDIXMBPj2251I=;
	b=FMtVE/5MfUrcUi+wqCqA0pUmZh5cUydCk0fW/NjJp6/gGy6Mqe4eAdZMvFLW6NueXb/D
	 MsIR0ZFwgYbXII65IID2qIHxS3JzeSRN5I2j3BUL/kL2kdzRJvum2Km17VdAD8SktGw62
	 Jg1a28CygTZWDeK8R0DbBEcke979Nv1um1T93Mv5YG88jAnZjSm87xZzKk8WPMHzLVLEs
	 dRYU/mqm616o46v5RyjUAo3nlEPUZYJ9OHO8Ckl14yMZsvHH8E8X1FGd6erKPWnPop1VF
	 k2hWWzyW46j3KcnZe3IdvbYnblAayjESKVpCZZLGnaahE9UVtxEVR8J93VvyHGXF4RQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123923;
	bh=NXOCIKlf1aIccrI01nyd+QMZYY0wXPsDIXMBPj2251I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=A6HT5WXZanLGcopWCsFsamBDzA5OmiRUDUAMEzWXGFeYAIQ5COufQFcc6GUMLL04f
	 kAJdvDu6fCSMlqFbICn7t/nN8UCWVtoJMidy/lPYg3JVYaMluiO03d8WuVfCb1jOh1
	 arhkBoCQc1ZshcsmgCKwORoEN/z5GOdr4efv5vrqhXX+MUgLBZMiM2lYl3zhvoE7sl
	 ETsExM4AF+M95174NwuHA6s6zWBawVZXThMwD6Ahhsqzg93uvNScGMaR+8RDEqeKaf
	 B5mVg/FTqRwWsfRAHHliA/XlpbbYcKa+tPeI/i4R1HqHGH4Bl/wJ4y8lg07JiQuUiX
	 MH1CDSzDx8cpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60CFC60627;
	Thu, 24 Dec 2026 14:52:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 11CE075
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:52:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0F22B60627
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:52:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FOFGLrFRvejF for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:52:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2300F605D3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2300F605D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:52:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id ECE144E41A91
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:51:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AEE11604ED;
 Thu, 24 Dec 2026 14:51:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 82624102F1ED1; Thu, 24 Dec 2026 15:51:56 +0100 (CET)
Date: Thu, 24 Dec 2026 15:51:55 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jagan Teki <jagan@amarulasolutions.com>
Message-ID: <ay0xiJemIuxKiaVz@windsurf>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
 <6fdb7c7a2a70a31b456aac1dccd73987667c8c4c.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <6fdb7c7a2a70a31b456aac1dccd73987667c8c4c.1798074661.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 16/21] configs/asus_tinker_rk3288: linux
 needs host-openssl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 07:57:39AM +0100, Giulio Benetti wrote:
> Since Linux 4.15 the multi_v7 defconfig ends up enabling
> CONFIG_SYSTEM_TRUSTED_KEYRING, so the kernel build compiles
> certs/extract-cert, which needs the OpenSSL headers on the host:
> 
> certs/extract-cert.c:21:10: fatal error: openssl/bio.h: No such file or directory
> 
> The build currently only succeeds when host-openssl is built for
> U-Boot (BR2_TARGET_UBOOT_NEEDS_OPENSSL) before the kernel, so enable
> BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL.
> 
> Fixes: 791d2ea8f816 ("configs/asus_tinker_rk3288: bump to Linux kernel 5.0 and u-boot 2019.01")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
