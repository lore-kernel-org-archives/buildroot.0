Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E99606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 14:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S3GzfDgW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A97C60659;
	Mon, 28 Dec 2026 14:04:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q1gN9Lm7eQ1Q; Mon, 28 Dec 2026 14:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 44956605D0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798466649;
	b=jigFw+k+tzbcc/xVWdlaWggC7lPRXu8so+UYup+Kjsx4hq+zVLFMdPivDAbKOT6de0Kz
	 Go4NSgk3r1PeAz5SQuU4SE6zpoGE0lRf53JMrAnN1KKGmN7u351BtxnY+rlg6U0EsDFQa
	 aR66dtYAPVNtcryh6iA0Yx0v235bY5qDQtWYJ5lrGoshKLZhlZj8IT+b0Dit6Lojck/dy
	 pjweMR4ZcbrDJRtQyYH81eL47tUd0sIQHjlEPFKV/XHsS8rqY1Guf1M/jSS+eBLF8xG6n
	 FiFZ3aJNDwbFD+Nhmfou1v7iHFpe/wpe51HmSNq4POq5DKm8MSMBB4Qr+S6iBiQwEvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798466649;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MocdEJZyZP/3ovjr0LqX9uOHxDBEPW61Wt6OktTPaRA=;
	b=GrxJfgJx7YvM8JCuc2EtZUbLpfPbGX2OMiGo8GaUQvJcqGei2ZAvlqRENWlGYAE1HlJ+
	 RVN5e/4oWRxxZaqB3kUbRM9CTy0XVmQowYbq98SlzFFKtM/Zm1qEZWvJw3wY/YD8DXiVI
	 iojp8qSA7pPD5ivccsVqtNbx1WffQ1FHgSjG3szCbVyA9nr9FkWUp/yj7dys5F9lgZf9e
	 mFU3dq4BM4tTkf72CjvGVh4kVLCqhPnn2ShH6gKjjScbsxUIsmvNMbkEGAQ5T7/JRbRj7
	 hrnogf1zt/d2Xhxzj/98RBgJYcB4SZNZHddrPEm3wnsdjoGwszpyR1vRNrdSLc0tOGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798466649;
	bh=MocdEJZyZP/3ovjr0LqX9uOHxDBEPW61Wt6OktTPaRA=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=S3GzfDgWfOR8mUf/S9QTzrVkgM7zhDZHWv05zGX3TIysYgtpd0oB/LM6z21fo6f66
	 ctOjSqmU2Yj1NfyzfVBwFeO07UfgiEmGxz0JfYC+Rr2xpPplxQPTYGz/ZPbu/ILwbl
	 5CEgKsNpDdHPJw49+AUqWvCfYm0y/X62PhuG07AzCuPwojsOJPchyLsKrDZuPdppb4
	 Eb8HVb717HM8EvShYr2Rxu2dtYn8hMux+fyFBXxFnNlcbIKXL6jP/Kw59l6tDLfY5x
	 Z3xdIcI/sVvtYk7PRfO3xP3VNh9ZQsJpo+bQwXn9vndJUZt1PxvX1LtHRatLNV7H0G
	 nfVVdys76+ubA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44956605D0;
	Mon, 28 Dec 2026 14:04:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 59B6149E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 14:04:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B4E960629
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 14:04:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CZ3s-iqXwLKC for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 14:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B7532605D0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B7532605D0
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 14:04:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8A1F8C12D64
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 14:04:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A6B1360776;
 Mon, 28 Dec 2026 14:04:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 34F4711550051; Mon, 28 Dec 2026 15:04:02 +0100 (CET)
Date: Mon, 28 Dec 2026 15:04:00 +0100
To: buildroot@buildroot.org, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Message-ID: <azJsLS7T3pO__FLx@windsurf>
References: <20261027170600.130042-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261027170600.130042-1-thomas.petazzoni@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/drogon: add CPE information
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 27, 2026 at 06:06:00PM +0100, Thomas Petazzoni via buildroot wrote:
> diff --git a/package/drogon/drogon.mk b/package/drogon/drogon.mk
> index 8c51d16ac0..4772228960 100644
> --- a/package/drogon/drogon.mk
> +++ b/package/drogon/drogon.mk
> @@ -10,6 +10,7 @@ DROGON_SITE_METHOD = git
>  DROGON_GIT_SUBMODULES = YES
>  DROGON_LICENSE = MIT
>  DROGON_LICENSE_FILES = LICENSE
> +DROGON_CPE_ID_VENDOR = drogon

I've applied, after adding the suggestion from Thomas Perale, further
refined to use patsubst:

+DROGON_CPE_ID_VENDOR = drogon
+DROGON_CPE_ID_VERSION = $(patsubst v%,%,$(DROGON_VERSION))

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
