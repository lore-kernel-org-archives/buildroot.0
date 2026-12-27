Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFB2606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 17:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M8tY5qQZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1566F4055F;
	Sun, 27 Dec 2026 17:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qwXYCHVMzZL9; Sun, 27 Dec 2026 17:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2559D4054E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798394077;
	b=Y54NBYxwOhSeR1BjILeRbaL4OdrYpoN8QrAIbWO3hhdghH9EtbFoiUh/Ln16MomLyBFg
	 9vQWHyDcRzw8UdYnwFDh8aZFELVmDar7Fo/XCyL/wjPptD3PL7CZlyc1vjLPOipAWWQ+k
	 64ToFtkzuVLCWHSlHjTiS78NVR8VNMiU6lpRkdBLQU8/F4Xhpj00x1PQvJOahOZjIaYST
	 57tDWMQPmb7sxSEoIh4uVAFadsXnS5BkC+B/t7CG2VgZaCrJOZcxWSGv+gXOcjn99D6wS
	 tMkw/wUxlYhHB1HDp06DrmDq/vss0FfcMIHNfgToB/5yZp4jUtpHv7E7UNi9BTV7GLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798394077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JUdHfzxbuBprwvYZIUOM1Iwhf9CrpykSC9lHfHAvFCs=;
	b=XqCrtt8j3vm+jH0we1S6ANmUvJbvykvTwA0/8fVAxnrFpQusg5il/dA5VXhF6Io1xjqv
	 EsFN+aFvFPnN3cy+Zv+894Rq+QEp0pFn0BG4gihgi5XmvsRdgiEpXAukJO1zLWsp7eBXq
	 +3/5/M4ueKmKf4heUjkYh0UPkWH/pbxz9s+1g+Cbkur+d3XYRJY8rhBDp1wgNGzj7ib3m
	 fOeb7rgs4ObBuzr+PSZwjFK8aYTVW9OWfM77t39JgpNYpNzCrZT+LwwzwZS2OVW1oI9o0
	 HDiAumTbyY4FQcAneOYWrVut8IJPaGZImdyX2PwiC29S1XfUKPlxgRHaLn1fktvkfPA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798394077;
	bh=JUdHfzxbuBprwvYZIUOM1Iwhf9CrpykSC9lHfHAvFCs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=M8tY5qQZwPFJbbHkoVicf+SQAHAQtPH0DyAmhxUwWAR9nCMLYUjve5LJI54bP/CK2
	 tWFiTYDLa+cpOLhk9eMr74TGNBBgCxvN4+F68SiERTdWKv8klhiGtdbffW6AvKzq/Q
	 bajbLjde3fxFScwMVg7/xrk5JXmlwmJdXhqzkimqBHFOIa2bj0W/94bMv89T6ehKCu
	 aIoOR/o4VrMX9FXPGAepHmnZPMmevlL7H1wwrM7XRyqe666GzGLFea1MjN5jRMJtvN
	 wna9eLsw+LcSaA1WNLZ+BxueCWM0EMrRFwBbh4uVJnjIcsOmrinfhAljwgvRbb5vHr
	 OYWhK2ITj8vyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2559D4054E;
	Sun, 27 Dec 2026 17:54:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C9E1E3F9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:54:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BC2A18087C
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vPUzNmvAxg-0 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 17:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4AAAE8087B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4AAAE8087B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:54:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 021461A1B28;
 Sun, 27 Dec 2026 17:54:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BE776604C9;
 Sun, 27 Dec 2026 17:54:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1168E11550051; Sun, 27 Dec 2026 18:54:26 +0100 (CET)
Date: Sun, 27 Dec 2026 18:54:25 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jesse Taube <Mr.Bossman075@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Leo Yu-Chi Liang <ycliang@andestech.com>, 
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Message-ID: <azFQnmBZ4sdp2yyk@windsurf>
References: <79e975bd834c31053b062de2efecd0457de577ee.1798380928.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <79e975bd834c31053b062de2efecd0457de577ee.1798380928.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/3] configs: use host dtc for U-Boot on
 boards that need pylibfdt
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 03:15:28PM +0100, Giulio Benetti wrote:
> Since swig was bumped to 4.5, the pylibfdt built by U-Boot before 2026.10
> cannot be loaded by binman, because swig dropped the Python 2
> compatibility macros:
> 
>   ImportError: [...]/_libfdt.so: undefined symbol: PyInt_AsLong
> 
> U-Boot builds its own dtc and pylibfdt only if DTC is not passed to it.
> Enable BR2_TARGET_UBOOT_NEEDS_DTC, so that it uses host-dtc and
> host-python-pylibfdt, that already supports swig 4.5.

I have a hard time following here. If U-Boot builds its own pylibfdt
and doesn't use the external pylibfdt even though it is built thanks
to BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y, shouldn't
BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y imply BR2_TARGET_UBOOT_NEEDS_DTC=y?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
