Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB63606A699
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 15:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SG2t+iYV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E31B605C7;
	Thu, 24 Dec 2026 15:08:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G4RUj0hVX0mX; Thu, 24 Dec 2026 15:08:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 17A0E60726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124895;
	b=WFJDWBQSAvtiWDBzOnwArNU9Rpvk6wMcMQH7TG+ZwyNXZEIfp/Imw6+BoiMzSKCfaLTz
	 bW3bYVJjN5elCzpos6NwHtASBCaB8WxJgueJSkkraEEwRCItn+RxK3frQTGjoQFAOf4vs
	 Sk7IN5XJ388hHdJch13a6Glw0squpahcytXGzo1eITXJI6io+O179r3ZymqlLZImqo3kN
	 X6jqEhlFMA+vP3s3lWmbNskVXPjpHJi/F7fE9Upz0/ZQyrR234YHob7KjaDvi3LaXNZEQ
	 lPNrwlmO2WWdsvByQS4Pg/9UG2ki5KGCMJ3JR02f4yZA9QKm9ZFEKR5WQTDuEa+o31A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124895;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=puWVNIvx1dPNLXaHW9RWDOWqLQCgW/dMfvFZ6PQswDM=;
	b=DX/ikSCHhHY+At6bpf30l79ZgSnxJOgHWBF5KPYPWexwiQ624IPW+iK9EaNnDLVcEkRB
	 0//pNG3ZAVNoNHZo8ft1RDd7VbozX4eaf7vaZaUiv57DGAZnbEjyq2/l3WLNy3ydTpurv
	 FdfWP+HaoZAl+6zhOxwR7As6onAaDsTx+2wIT5JvjRky0L+isKmld9FXDhYwMTKA4sP9n
	 YvDtmAjKgqsR0MYpg0VqaLQ0NeBdbaBu45aL+AhOl/IGjI2yzPBOvTbsceRC2y2fZvhPh
	 8ZFg2+CP09bIEsZgb+qENOt18OQQzWm9ci9z3ObGTipdenDH8aI04K/LypM8afD78fA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798124895;
	bh=puWVNIvx1dPNLXaHW9RWDOWqLQCgW/dMfvFZ6PQswDM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SG2t+iYVlHLiEkp+/hi6flK7Ag/BK+9gGzRsxu7gWzXb+olcBWyijlB5M14pX+ytJ
	 J44H9bhDTHSEmr8CcGlmTtnAPC3E3R+XVRJeuf7vTjM0we+fbdZ4/8+mXmcXVbJOZq
	 S9KtgyIw/7WTWPAECFuxr0r98qFfN3+5Fp2MzCbdH8QVZL2Ab1sTu6GFFHHSt7rxZj
	 TKMtdACLyq8ZCOX1npOjgCfl+dctLrPCAhQV806+f8ANy1gDRVicuFKS/0WItV5qiT
	 TBqVGEi3Ra94teoRV7Rj0qeJeDEso/HbUMX1fpKdRXWNR0qVeGhFlJkqDcSm26br5b
	 J5GeutR2EzRyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17A0E60726;
	Thu, 24 Dec 2026 15:08:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DEE51389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:08:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CE2A1403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:08:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GU8RGgnTwfm7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 15:08:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D8E3B403E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D8E3B403E7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:08:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id BBA57C0D61A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:08:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7139C5FB45;
 Thu, 24 Dec 2026 15:08:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F05B3115500D3; Thu, 24 Dec 2026 16:08:07 +0100 (CET)
Date: Thu, 24 Dec 2026 16:08:04 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <ay01HHM51wu3_kAQ@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <f8f62e431658bfb4a5e6b714759316abf30d09fe.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f8f62e431658bfb4a5e6b714759316abf30d09fe.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 4/9] package/luasyslog: fix build with Lua
 5.1 on musl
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

On Wed, Dec 23, 2026 at 12:17:05PM +0100, Giulio Benetti wrote:

> +# The bundled Lua compatibility code does not detect strerror_r on musl
> +# and tries to use the optional C11 strerror_s instead.
> +ifeq ($(BR2_TOOLCHAIN_USES_MUSL),y)
> +LUASYSLOG_CONF_ENV = CPPFLAGS="$(TARGET_CPPFLAGS) -DCOMPAT53_HAVE_STRERROR_R=1"
> +endif

Meh, instead of this workaround, can we try to upstream a proper
solution?

Basically, replace

#ifndef COMPAT53_HAVE_STRERROR_R
#  if defined(__GLIBC__) || defined(_POSIX_VERSION) || defined(__APPLE__) || \
      (!defined (__MINGW32__) && defined(__GNUC__) && (__GNUC__ < 6))
#    define COMPAT53_HAVE_STRERROR_R 1
#  else /* none of the defines matched: define to 0 */
#    define COMPAT53_HAVE_STRERROR_R 0
#  endif /* have strerror_r of some form */
#endif /* strerror_r */

#ifndef COMPAT53_HAVE_STRERROR_S
#  if defined(_MSC_VER) || (defined(__STDC_VERSION__) && __STDC_VERSION__ >= 201112L) || \
      (defined(__STDC_LIB_EXT1__) && __STDC_LIB_EXT1__)
#    define COMPAT53_HAVE_STRERROR_S 1
#  else /* not VC++ or C11 */
#    define COMPAT53_HAVE_STRERROR_S 0
#  endif /* strerror_s from VC++ or C11 */
#endif /* strerror_s */

by proper logic in configure.ac, which tests the availability of
functions instead of doing random checks on zillions of macros?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
