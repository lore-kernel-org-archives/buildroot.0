Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06943606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WecKyDDi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA46C40637;
	Fri, 25 Dec 2026 16:13:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sEAGdA14bmYX; Fri, 25 Dec 2026 16:13:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CD1C340640
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215208;
	b=KQd1D32zB/nIPUxe9RGoK1v0DXJ7+yKJP45EUqxHeYG23YT/udXIPV1eDub3xX1AuURB
	 zcNOvx9h/wDVE4hWNb9ACqJTOSrxvoi7N6CrqGfQ8Gluqjczp4+ZLlSpGAz3J9FwxbxvL
	 DyHVCaNlVeUZSCm0/TunSDxaWki0/JEOiSYxK0jM1Xwp185CHOmQKhuGsVpHYp2TqFCHX
	 JaJvTFZKfVYG0178dPHOe0Kl9OX3v2INsMyO4Dd3OxKnAvNYvlFWVMW00HELM/fXal+k3
	 UQEBUJFypaC/prUKTEhlB2q+PgDFwzlgS7swvXpkCXTnzwI68ScihhLzwfZox6lF/3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Sm79B7XpGS6GOarQHLQPWUKFIqjS6W345lUFJECGhzI=;
	b=XGIZ4DF2p9+TA1rHQE5qNxID8gc6f2GJ/OhcptKyDnCsVz/XGAh8L84P0RhdYueqD7Zn
	 btk6vXqs8PcZspC2tprRGQzYQ3LhttXjA1ejJMg8ubdQngQcvQ4Z54UnI7j6XTXGBalTy
	 NygIvQEVuFRuSKDP4ERS6sa0LzKPjYhPhnWbip6Gm5qGhhDg+4SQnHPZ+PW/o+xHSikqD
	 lzmxTwicwvCTp7Zhg808zjDgxUNDSFUbiOMOfDiXtzZiE0Z+0aU9b61XnsjAbY+Hot245
	 x6aExC70NMoVTPXKHyQZARxpLuF8IyBLDUyMTZWM0G/hEBMdp4HCftZmM9VJJ3EZUgw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215208;
	bh=Sm79B7XpGS6GOarQHLQPWUKFIqjS6W345lUFJECGhzI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WecKyDDi0XKPpVHC8n0dSAvSllsUMKvslmiQKIinDNHuu4DBSl10hPBnIAmgomIOQ
	 qVTULZHkNU7cEIpkQWKATL5XEyHhizduEH30If4WLZZT7AJ304xaW+5ymfwRQWKo7S
	 J+1MB7hzxHFc7u7tRXTIcZCUJGc0rLN00zBZPQ0BybGC7Uy4ikQ5OBu6Hx3rJEWCyi
	 x1U7Dil7VZpfVTemjEpDacwUuSLv61lNtYsrTkT11kZusyw+Aoj89Pbmey2PiirYGc
	 QU++IfTwJMx+WoNzDWqVzQzsUe829mIu4ZuYR77dK3gUyq8xmktvBAmOwrabwNRA2N
	 liWvVTQdoU61A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CD1C340640;
	Fri, 25 Dec 2026 16:13:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 038392FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:13:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E98AE400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id is0DEX_5hmXO for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:13:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D6BB840068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D6BB840068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:13:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 51DBEC0D635
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:13:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 44185602EC;
 Fri, 25 Dec 2026 16:13:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5B83A11550051; Fri, 25 Dec 2026 17:13:23 +0100 (CET)
Date: Fri, 25 Dec 2026 17:13:22 +0100
To: Jeffy Chen <jeffy12354@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6Vh9yQKknkOvwv@windsurf>
References: <ayxhWNks9JJYOGRR@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayxhWNks9JJYOGRR@example.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] toolchain/toolchain-wrapper: strip host
 paths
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

On Thu, Dec 24, 2026 at 08:03:36AM +0800, Jeffy Chen wrote:
> Pass -fmacro-prefix-map=$(BASE_DIR)=buildroot in toolchain-wrapper
> for GCC 8+ when BR2_REPRODUCIBLE is disabled. Because GCC defines
> -fmacro-prefix-map only for C-family frontends (c-family/c.opt) and
> warns on Fortran/D, skip it when invoked as *-gfortran or *-gdc
> (Fortran/D sources are therefore left unchanged).
> 
> This prevents $(BASE_DIR) build paths from leaking into target
> binaries via __FILE__, __BASE_FILE__, and __builtin_FILE() (such as
> libstdc++ and glibc assertions), while preserving DWARF debug paths
> for GDB and keeping $(BASE_DIR) out of TARGET_CFLAGS (avoiding leaks
> into .pc and *-config files).

I'm not sure to understand what you mean by "keeping $(BASE_DIR) out
of TARGET_CFLAGS", could you clarify?

Also, I'm a bit confused by the logic in terms of options being
used. With your patch, it would be:

if reproducible
  if gcc >= 8
     use -ffile-prefix-map
  else
     use -fdebug-prefix-map
else
  use -fmacro-prefix-map
fi

Why don't we use the same in both reproducible and non-reproducible
cases? I'm sure there's a reason, but perhaps we should document it in
the .mk file as it's not obvious (to me at least).

Thanks for your feedback!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
