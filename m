Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06824606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ddXKbKQp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D390B40503;
	Mon, 28 Dec 2026 16:05:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jSc8DFHOD92; Mon, 28 Dec 2026 16:05:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EF86A40512
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798473907;
	b=JQFGDvD4lC73acVJal+LPr9z9YBKhsa5BxzIdOVvu1d8D9Ox835OMMmdfk1zigAjqOEt
	 USzLrGe5Bi9SBDFbZgmQ/RORbMtj1GpgdNlW37smaKXASeXp+Fz7IK/y3pVkBN/b6R2FO
	 Z1m3bpjXJd6EGdDN5A6OUUrlqvF9BDQMKTlcwMlEN1hvazUK+eU22x3o/Ks0KBD0nbdsd
	 3dq5FdWceAYfAoLunE5DyxJBm6rR5/pAn06c+NvTZxwomQ7m4yVRJl8lYsgLJiM3XKS/q
	 OtaR5UDFnv1wjMvA0JIZjsCaJh8OakUQzCbwPlONzrX4+efj3ivJWfTRoXmVxGy9+Eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=O3LJndgrBQmMdOdWX40mQiTmtcUfs3nxx/y/RiK5xFA=;
	b=Dt6vmv/D5lqfPv2yoxtFgETRc09UGQJy0M8f2ra+lho4uY6V8FRUruvODjy8M35S3XRT
	 w8jnscm3cAZNuhqO7tWvHYxV1zsTVCrn6O/E/Jpb/+jgc2k98Q75rCc/fHC4DTqEZmLzx
	 uEn7u89PIUOl2bkZdMLplsZmnxJ5P5d+uAFQEnj3F50aFJauG0EiH44u3HhSQoQ9eZ/Up
	 Qf3OCsQ2jAKwc8JNr7/IE/Myq29ZdoHCCAYabrlXDqF3fnpCVa7rynHkgUCV0OwXfhcUm
	 8M6uiunFFoGwhakG76VR1SBHbnGa9FsEXIQ5DUf/RCKQLcB02H/nUVd4+nQtTlp6ckg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798473907;
	bh=O3LJndgrBQmMdOdWX40mQiTmtcUfs3nxx/y/RiK5xFA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ddXKbKQpTNpPFm24hclDq1MbqdU+tbhic4lAIcUCLY4WwYUcYR0aKWHAicSyS7bQX
	 iF9OLHYDDpW/VqeSqAqw3bk9ftKlF8jX0/9cJJm04YbT65NUWy+yyxinARfdkEWTPS
	 tjnWoB+89G5SOooN7ApKQ0Or/QWx+HGoML2DCOXrUtjQx2j8vyfvQftNfCrwO0JdlW
	 PyUamsJRbG9Su6k3oNkSB5znFpqb9ij1lCy6pRslF6mxynf8f2vXVDoDWPxN48FH9x
	 9eHdGVSKRy+G+ghdzovOhgpkmsD0hnbmfqUQJMVGNYWMg5VaVu4y8DlSRDh/pP3q6O
	 gEnWzzXJNZO6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EF86A40512;
	Mon, 28 Dec 2026 16:05:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AD892A0F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:05:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AA8C940503
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:05:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jFcNlQhiT0ea for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:05:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AFC65404EE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AFC65404EE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:05:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8446A1A1C7A;
 Mon, 28 Dec 2026 16:05:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5194560776;
 Mon, 28 Dec 2026 16:05:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C23E811550051; Mon, 28 Dec 2026 17:04:58 +0100 (CET)
Date: Mon, 28 Dec 2026 17:04:57 +0100
To: kilian.zinnecker@mail.de
Cc: buildroot@buildroot.org, Drew Fustini <dfustini@tenstorrent.com>, 
 Drew Fustini <drew@beagleboard.org>, robertcnelson@beagleboard.org,
 jkridner@beagleboard.org, Han Gao <rabenda.cn@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <azKIQhVjRiyfoCi3@windsurf>
References: <20250101205435.1513140-1-kilian.zinnecker@mail.de>
 <20250101205435.1513140-2-kilian.zinnecker@mail.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250101205435.1513140-2-kilian.zinnecker@mail.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v6 1/2] package/xuantie-bins: new package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Wed, Jan 01, 2025 at 09:54:33PM +0100, kilian.zinnecker--- via buildroot wrote:

> +XUANTIE_BINS_VERSION = 1.2.1
> +XUANTIE_BINS_SITE = $(call github,beagleboard,xuantie-ubuntu,beaglev-$(XUANTIE_BINS_VERSION))

On your v1, Robert Nelson from BeagleBoard suggested to use:

  https://git.beagleboard.org/beaglev-ahead/firmware

instead, and you seemed to agree, but your v6 is still not using this
repo. Any reason?

> +XUANTIE_BINS_LICENSE = PROPRIETARY

I believe it this is really the problematic point: since there is no
license, it means that nobody is allowed to redistribute those files,
which makes this package basically useless. Could you work with
BeagleBoard.org people to get at least a license file saying that
redistribution is permitted?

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
