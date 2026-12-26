Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D220606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aNYVKOmO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B04180C8A;
	Sat, 26 Dec 2026 13:59:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pUZbK57_ZZRV; Sat, 26 Dec 2026 13:59:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9ED6A80C70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293556;
	b=csSstXkVtMn+Wt3W+p/lmyUKv+wBYopg+IMgLw8eioP+wdrrfDiZLCW0AomBuyNCfHvg
	 2uOqORaPnB1wem/Hq/fPboPsB+wp9BYMZT9J4qHalW9h3oSw4VMYcfNXxMGV+gL9JwCl8
	 KHUdT4BMp+E0639owyIvatP+6vT+XMFnbdS/V8ToEMRPslkC6eQBCntB0jpPK5EAo8X/l
	 SeoxWhWRvmhT+kizjdlhwnKU4qhIzZrfdUfTqDR6BBXdMGbCxjvc7ojxTCE3SEDNvKhKC
	 WJsmup3ZkI8BL7V5OXCNRcUPLM6loAJpdw10CEliO5ak1tqyhsrO4J4XgBm+zFtK0lQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293556;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KfUo/A4bAp3dQRaBHQWgorgz9xU6Z61sZi72yAYB1VI=;
	b=csjTOuHB0G5U0DX7oCf2r0z2PvWU6RielFUV1ODHkzZArjpRHdk1t9Hghwf1mhCwVQmN
	 57tMCgb5eMa7M2HXjS2Uw+315A7ncIvORI6jnccN3++urk89+ZUwd6j56eDrNXI8LW333
	 KTHAG0ozKw+18LO2Op+ZLGhBH2ubJenObPKxn6UqtcjEB+P6AcdpHUUz/BD2uW0v3GUy2
	 ksNAjLz0qlAUC6kuxq/Y/wPtUxQD7DdQllS2cLW1+urzXVNFdYK9EyrzGaQRv0cQBWrpd
	 DHDP6DgcYjF4NjZ2j/4ToFzYy+5TYsFZPjyjbGpE/GAm8EAhv5Q1KE9eJed1x3hvoag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293556;
	bh=KfUo/A4bAp3dQRaBHQWgorgz9xU6Z61sZi72yAYB1VI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aNYVKOmO1niHtMqUfJ/+hCpMqIZfmcKDzpHFe1kEWhPhU/xfxodVzqZ7ppCEjIKXH
	 5Lw+Q1R8crRJobPOyhzglm2DFn1GtayQqDrr5NR0N7biQx5E3e09vuADQ8Il5/KfdS
	 WVysdHj1G6PbyVAPEE0KLImMzGW1ggnzmcxDxqtth+RdkG2vXV4ibQW/R887LYLPkh
	 mVWPL8jebj9c54gCPP20h/7EYNRx6UJ1x2BAcNSdZhJMldxBQRj3Rg942EvoIu/kWd
	 YlSao7oYNIZ6rKmqobtVGD2IstjFKYT+NgMr2QU3ryQIcV0GqgRJyb54H5mgsdvZai
	 0xyOH0M2m7LSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9ED6A80C70;
	Sat, 26 Dec 2026 13:59:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 766721A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 689A980C70
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WClA8ENc-vVQ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 986E980C4E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 986E980C4E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:59:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 08A821A1C3F;
 Sat, 26 Dec 2026 13:59:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BD980608A6;
 Sat, 26 Dec 2026 13:59:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B0A3711550051; Sat, 26 Dec 2026 14:59:09 +0100 (CET)
Date: Sat, 26 Dec 2026 14:59:08 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Etienne Carriere <etienne.carriere@foss.st.com>,
 Fiona Klute <fiona.klute@gmx.de>
Message-ID: <ay_IJ9cX6WwMfBC8@windsurf>
References: <20261226135411.3444002-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226135411.3444002-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/optee-client: tidy up
 S30tee-supplicant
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

On Sat, Dec 26, 2026 at 02:54:11PM +0100, Angelo Compagnucci wrote:
> Align the start script with package/busybox/S01syslogd, the reference
> in the manual:
> 
> - use the long form of the start-stop-daemon options
> - read the arguments from /etc/default/tee-supplicant, if it exists
> - drop the sleep in restart, stop already waits for the daemon to exit
> 
> Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
