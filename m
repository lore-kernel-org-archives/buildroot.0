Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35217606A508
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XH0RKPKo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08CF0606D5;
	Tue, 29 Dec 2026 16:23:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id czJfrFWMopsf; Tue, 29 Dec 2026 16:23:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1D22A606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798561385;
	b=UEQrH4RRMg2T1J9kavC8wOt7xLmHWs0axvrigPwUg8Mc1Nh06+QWE1O3M1QzalHY+Tww
	 wvagUIcQXkobIJUpwMtnhIQW6lC3tIPgSKAe8dvPAJ+Z+36h2QLk4wPXKodAZ2/eeMNeB
	 nheg48ps7hRVCRBKxwI+TxxhidevB+3gA6lqJZr4WYaZZ9lgG5CtMMKl1vPdj40qwIMKj
	 AFCnh3Bbo/qDyfPSW6qlERutQZnHXHcJwcLpCjVFdpfvfEGbdNetDe0REhq2ITN4X9Pw0
	 +IjjfApNvvx9juIHOefeXIDETzI94agv7Fcfz9hpR7qLtgkG6mEKzGzSUj5N55agtoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561385;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jeHUsSyf04DCHIxb1ImX68Dv4dz7ZL2QIIZBX5YoFOI=;
	b=B1Qe3vkOtVW/Df+x9Ci8N0v9SMH26cNggGeZQY02RbFkRfFyOjrETHG8a5LCrFjcC5if
	 4lR7npmSyRw11slD7r7OXiUZR2CGsIqOtd4m2QH4yo6sck8D27Gy4+LGvYA95IlLgs+tT
	 zKeeSADyE4KfhLT7IfE0tq1f8viBfNwsDkZcjLegohT92H0tdnTKuR4ICZRNTFFzbZlIS
	 lZCQBFKasXuSTsZZ8MrtvleGBAsuslQs1Gt7POJm5s4AKsuKdej1GwnIXlrPflm2MxgGR
	 1voQFuzQxXcnfuPYgKEYDm1mRGAGlXzS85PNmH0Sn1Sfmb/j64yWIR7xiPB57TixMHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798561385;
	bh=jeHUsSyf04DCHIxb1ImX68Dv4dz7ZL2QIIZBX5YoFOI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XH0RKPKoPbVtHf5nMVM5qmvwQ8bBEUZd45UdKE8tQWP2AyVnolqYV2gzCftrHti9o
	 chwbLIzWzsQ1ZVVf2RQ0Oj/grTISfs2y9ecev+PYm8y0Wu7x4b53MV+XcpN+OijqRj
	 doTEUrUPWatZ512Gyx2hjwJR3sFQW3UyswmzSZtU83iCwjCtKabXjvrBgScX20/ch4
	 Ut9peMROqz27LI0dgU+oI5l4accCXFddMeMA78yonT1xeCgqI5E+IN8B5RRYKls6pO
	 yW41Z2nNxy2YMMTzHhW5p0qMGkUZ+FE9C4rFzxvRktMlDfqQeoe1brwKjPKpn7HK+A
	 SkTJzdFwSJzlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D22A606D7;
	Tue, 29 Dec 2026 16:23:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B207E49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A3B9E401A1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ol-OeCRx4YtF for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9FE75400BC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9FE75400BC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:23:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8E1241A1C9E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:22:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5D0BA60772;
 Tue, 29 Dec 2026 16:22:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9FE3C1155007A; Tue, 29 Dec 2026 17:22:54 +0100 (CET)
Date: Tue, 29 Dec 2026 17:22:53 +0100
To: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azPeQBvwfdtquqcu@windsurf>
References: <20261229145736.578062-1-mr.zoltan.gyarmati@gmail.com>
 <20261229145736.578062-2-mr.zoltan.gyarmati@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229145736.578062-2-mr.zoltan.gyarmati@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] package/proj: needs gcc >= 7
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

On Tue, Dec 29, 2026 at 03:57:36PM +0100, Zoltan Gyarmati wrote:
> proj requires C++17, and unconditionally passes the
> -Wimplicit-fallthrough and -Wduplicated-branches warning options, so
> we update the gcc dependency accordingly and propagate it to the packages
> selecting proj: gdal, libgeotiff and python-pyproj (postgis already
> needs gcc >= 7).
> 
> Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>

Thanks for your patch. However, could you clarify since which proj
version is C++17 needed?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
