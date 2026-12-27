Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4CB606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aXb32d9F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FE7E605D9;
	Sun, 27 Dec 2026 22:42:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vMHKiV3WkyWw; Sun, 27 Dec 2026 22:42:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 449C4605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411339;
	b=T0oyBhMTUcXJlAm6qlCedqoaIRLN6CglZ71yt/tEbS+feLMng5JeY54YLktEba9zrWmL
	 1w93VVSOaioZQt4ve7I9KolKol20GawSrSBgZmjO0gJWaV87Ps0Br1vaXQZEoeiZkkG0Q
	 s1Qepf8ycdMcpJMmqg/dExd+QwZo35j5D4KyeQZioXdgHWAaSHmqPVlduYQKyuziwxs3y
	 0pQgLzLM1zxUc+ocjKnFz0+aWne+mW44qJOjkbN6iDvBoXOTrik8+5WdP7FNdJCyizCF6
	 T1tuzOSMB6Zfw6LFFm7lK2+tl9r1bIPETmQ67DUlrhrTcgOsVmRNXsCl1aZOp7QGRVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m6HPmJuj7kmEZh/viSc/c46qLK0dAvrdu7OM9DSHv2M=;
	b=WL10df/K0VSRxtSM/TwCeKNh100QBiGQ/1W+sAD/z5IIdgaRZW48FdEsW2z4wmGs8Mr6
	 6JpGfZWQ+boDBGegJMBVZlx/aHwVB6NvYEfo/dRbxR6NCrt1FXrB1Ueco1f6roCjFddfY
	 yQdt52m1KeC4PFtefqX9gUV8xVjuUAJXPk1szP5porGBp+ZyjwuyoQsi5oY9vMZfk8w4H
	 NRO1dUMaliMBTpFhv93ehIg99ZeCo9jD/owDMhDCmjauQcKj3tZm3bb83Jdy5it1x57aa
	 roPaGswUBW01nm0L4pC7l7Iywo14WxVE36RydKve5aAy4WTLxvU7jooW0F3FQTCMW7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411339;
	bh=m6HPmJuj7kmEZh/viSc/c46qLK0dAvrdu7OM9DSHv2M=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aXb32d9FCguvYXKQsyd/LdR+LOLraXYEcLcWXwL7A1HzWr9QBBb/ktT96XkShyudp
	 KF1co82TEdjhemjkhhLI18WjClfz+zkvtFPGDTfdusK3uJqeTvVLilHxgumxAPxaHr
	 YyjlWiCIbA7OEubreDM249iYBtsPAbANhFEskiwR2853+JgV0LOoA+wjoB2KbLtTBG
	 QqPgI+agGffd4+EpXOPt9n5ad7erdimdlQSgPheKhAfCwnWIRDmO+9s4tVDKG78lpJ
	 ZtEYttgkkCtaKubx+qE8OjnLieDWpQKd92Ehp1o5VKpAvRAg8uU7QKoLYrvRxUAqyo
	 s6paeC8E1wx+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 449C4605F9;
	Sun, 27 Dec 2026 22:42:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A41BE7AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 89F9640525
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6GCjOXFexODE for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:42:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 90DA9404FF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 90DA9404FF
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:42:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 340364E41AF0;
 Sun, 27 Dec 2026 22:42:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EB9C6604C9;
 Sun, 27 Dec 2026 22:42:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F172411550051; Sun, 27 Dec 2026 23:42:13 +0100 (CET)
Date: Sun, 27 Dec 2026 23:42:13 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, paul.elder@ideasonboard.com, buildroot@bubu1.eu
Message-ID: <azGUQWTLPBfgUTog@windsurf>
References: <20261210140845.1421817-1-giulio.benetti@benettiengineering.com>
 <20261210140845.1421817-2-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210140845.1421817-2-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 2/2] package/raw2rgbpnm: fix build with
 GCC < 7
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

On Thu, Dec 10, 2026 at 03:08:45PM +0100, Giulio Benetti wrote:
> raw2rgbpnm uses __attribute__((fallthrough)), which is only supported
> since GCC 7. Older versions warn about an empty declaration, which
> breaks the build as the werror meson option is enabled by default:
> 
> ../raw2rgbpnm.c:471:3: error: empty declaration [-Werror]
>    __attribute__((fallthrough));
>    ^~~~~~~~~~~~~
> 
> Add a patch, submitted upstream, that adds a fallthrough macro which
> falls back to a no-op statement when the attribute is not supported.
> 
> Fixes: 218a6b7a7440 ("package/raw2rgbpnm: new package")
> 
> Assisted-by: Claude Fable 5.2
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
