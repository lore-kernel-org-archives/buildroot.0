Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F370606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TVlRmmss
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F35F7605DE;
	Mon, 30 Nov 2026 09:56:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cCA45IPkDOFQ; Mon, 30 Nov 2026 09:56:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93B6460660
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032579;
	b=r1/HcxfqrRK00YnGnBMw+esNqCOoRf1hwOIVTSnDW2cW8wBL2Kj/eM8WbV3h78mvRfwt
	 Y8iOm5d1vQyuw094rJEYb+ve1xHNKkBaWlN637yZMe6p4ebSazrChafnzhRz1agZGPqpf
	 Nesty7nuJsNdehnlensBXOyCeO9tFAXcVbwcUuv3srdmwlvIbuomKmeQDLsWOBjaoHNRK
	 mxdl8zAxtsiqj2Ab6yxmViieB+L+7nSwals7WMAZwNJLzBVFc9qCGL8n39TgMJOwTdP96
	 jfVzdnOba0f8htZfNbg7bh7nXB3dvuSyK5c8t23aA1f5XVTV959KF4GNwU76nW5NZ0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6DqZnSsh4I9Ln7pEYBw6e1iqBws/Y7HX6JVVz8r/d/Q=;
	b=aW7k/WYIpUlcQ38eu8LDJTJHZF5bewpSFNcUDTqfo/tl4M8DsUYZ8Kbaq72ZEhvQKMIp
	 3jpQrQUSt7LytdFR8Nh7+W7CUvJQ7qAIoJnWPo69vslUocas7SZJYHzRiQAzfcaTb8WKj
	 1YSHyY2qJ+z6p0EPuKqcmkm6g0EBI1kE/77LWqT7zrogJMrzwpPZLGA7F93eC9XuGvg5n
	 j1sqveYHLJO7VLDcprvZI+AwkSEO72RedROqsy1DExTG83ns+ga0VMdBZNh1l5XktvNaU
	 CNQqrMB10IZIHRAIfGBoWpf/Tb8Al59j9MSTNkuE5U0yOUtF3r7xVYBzPxwSumNH54w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032579;
	bh=6DqZnSsh4I9Ln7pEYBw6e1iqBws/Y7HX6JVVz8r/d/Q=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TVlRmmssXdB4VdyatnWL+xNq+eX621X1S+rNegDJYkhnqGb+9gk3f8Jtsa6J2PCa2
	 Igtu3weOpCCZb2bUIyy2wlirS0g9E1UBwggBamX0a6h9l/0EyO5CjmG7HMseJBaAha
	 ZWpXDGGppDllH8RNPJW1MCiZNDiv9VOsLw4cK1Z4SX0LjN9/rJGDOKs3abfPwIsBOr
	 4X16u/du2/KX5VaQ9wKGc/8Z4TX0Hb0ejCg/EYggYokb3Ws2h/XqRfg5eYvMBacZo1
	 4X9VkPgc5+7A7dVc0hLzTVHMBZYMfYxFHVe1XbBZKOZPEcKyYg7pk1EkeaH4PWplFB
	 wYHeBFtQySJ6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93B6460660;
	Mon, 30 Nov 2026 09:56:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 586CB712
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:56:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49FD04018E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eAMqQPWICMn9 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F091840064
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F091840064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:56:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 623B84E41809;
 Mon, 30 Nov 2026 09:56:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2F58C6007C;
 Mon, 30 Nov 2026 09:56:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 41C8A11EA0472; Mon, 30 Nov 2026 10:56:11 +0100 (CET)
Date: Mon, 30 Nov 2026 10:56:10 +0100
To: yann.morin@orange.com
Cc: buildroot@buildroot.org
Message-ID: <aw1H64sGmkrOauV3@windsurf>
References: <6b0cfcd4.b1a1f242.237ced.c37e@mx.google.com>
 <aw0xMWekw_sYMnvQ@yd-6wlzhs3>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aw0xMWekw_sYMnvQ@yd-6wlzhs3>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [autobuild.buildroot.org] Your daily results for
 2026-11-29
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:17:53AM +0100, yann.morin@orange.com wrote:
> On 2026-11-30 04:34 -0000, Buildroot Notifications spake thusly:
> > Outdated packages
> > -------------------------------+----------+-----------------------------------------------+--------------+--------------
> >   amazon-ecr-credential-helper |  DISTRO  | https://release-monitoring.org/project/359761 | v0.12.0      | 0.13.0      
> >          distribution-registry |  DISTRO  | https://release-monitoring.org/project/378976 | v3.1.1       | 3.1.2       
> >          docker-credential-gcr |  DISTRO  | https://release-monitoring.org/project/377457 | v2.2.1       | 2.2.2       
> >                           gpsd |  DISTRO  | https://release-monitoring.org/project/006846 | 3.27.5       | 3.28        
> >                      mosquitto |  DISTRO  | https://release-monitoring.org/project/006078 | 2.1.2        | 2.1.4       
> >                         skopeo |  DISTRO  | https://release-monitoring.org/project/009216 | 1.24.1       | 1.25.2      
> 
> Weird.. Except for gpsd, all are already updated in the master branch
> since last monday...

When there is a "next" branch opened, which is the case currently,
then the comparison is done between "next" and release-monitoring.org
(as next is usually expected to have the latest version). But if those
bumps were security bumps that landed but are not in next, then it's
"normal" that you see this discrepancy.

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
