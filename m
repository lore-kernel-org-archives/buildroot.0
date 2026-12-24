Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D5A606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jzw67Utn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7998A60B1F;
	Thu, 24 Dec 2026 09:29:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4aBF0tQ0YJ3n; Thu, 24 Dec 2026 09:29:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 93F0A60B0C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798104561;
	b=Hdk+yh9ffkE46VhrHe2MiOBYs+zPm2HgGIX6CaTF/PjqV2+nMQS20kxJIn/ksEDVFNIZ
	 fJHWuc6nekDHVtGwKGfW5A3VjG7smybOfb902KQaxpiVMcUIUrqypskm+NeQWqChQVlIt
	 s9ShGt8thYUMdkuESoJp2ER55lSgeaXiO0BFBIqmWrerHz620r0OKLXQtF3LOM5JxgWR7
	 yfJteqGrTePwKM0985ySFiHJufq/kL91koNQ7wCtD/7R1zPFX6HXGmcnX1wucrMMdx8X6
	 /gTxrAjMQi6wiTuylkBGEJQCbeU2r+dCb+FYgCIptAsG+yRu+YgxavI1mwY9bA0nXpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104561;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=a38cKx44/2PHXmsk2yylZwpRIcTnD07ektoRyqWWwe4=;
	b=Axz7Jsuz6wLKwuZehPMnJxxPGYTWKVAb5hVSBaewRk4OoPFV94+E03MzOrzxZ8dX0RjJ
	 4JLrw0NORiMxpyiJxH6h0t1NNYsRQOloy4Q2bFLouBflJtJ02oSqYwrLW+7zAVlfilNaE
	 lS62pvGKELXQXUcykftrSQHfdda88x1ogucSjfMB6+99+9ymtc8kdrxP/NkpYIpQUCBqY
	 Pa8vcXQOdo2Ykw0A/ioRy+h9JNQzBJa0SOzOBMcklIt5bj97vnJdKls2toLtS8WMWWfV/
	 A+UGBnOQRCKJtI6s7uUuTnxl+NsW5zNHJhfaoVIclscsvveqMNTUQ8locSS9pgYGE5w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798104561;
	bh=a38cKx44/2PHXmsk2yylZwpRIcTnD07ektoRyqWWwe4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Jzw67UtnLJ4Ua+4MegSXt6OpsChT+fUS3cvy7rvFKsl35mpBFZTLFgvVtSZpKp8r3
	 6NTQw+e8jjmx3i1q7F15lUni1jySKLaS2UxIe+Jqaq4YT/6M1c3kwLQ/8Ss0yALUEx
	 bTypQOO9khNF3WnqwGyxOlDHaduEkDHzph1Fdf15+zl/MR12uxwR6bKPrRlNLDHC7H
	 o50UIdYg10trJBp452zY+phk24goTuqh+Jl993JB86yxh60rV+UcYyYqdz6kFdMRZj
	 yxy+mraH0T2eRYrQInRsbf7ytHmCWvH3MyG/L5GRLwBpGvShBBU2dKije0DR+nlslm
	 HvswLzRn9x42Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93F0A60B0C;
	Thu, 24 Dec 2026 09:29:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6633C75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:29:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5860660B0C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:29:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VqO67qOOX3wp for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:29:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5F7C76062D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5F7C76062D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:29:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 604E41A1B4B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:29:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 26E2D604ED;
 Thu, 24 Dec 2026 09:29:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 53AC9103C0F75; Thu, 24 Dec 2026 10:29:16 +0100 (CET)
Date: Thu, 24 Dec 2026 10:29:15 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayzlrGartNqJ625g@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <0d852c221420bc7b987b3decadb829761dcbcb78.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0d852c221420bc7b987b3decadb829761dcbcb78.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/10] package/tinyproxy: fix build with
 uClibc-ng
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:51:26PM +0100, Giulio Benetti wrote:
> loop.c includes pthread.h before the configuration header defines
> _GNU_SOURCE. This exposes copy_file_range() without the definition
> of off_t in unistd.h. Include common.h first so the C library sees
> the same feature test macros in all headers.
> 
> Fixes:
> https://autobuild.buildroot.org/results/29dc13130a0682c5c0c65bf4b1241d8b3a968371
> 
> Fixes: 32ca386dab8c ("package/tinyproxy: bump to version 1.11.0")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

You got some skeptical feedback from upstream on this one. And indeed,
it's odd for a uClibc header to expose some function prototypes under
certain conditions, without having the necessary type definitions
under the same conditions.

Even though including common.h everywhere would seem logical as well
regardless.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
