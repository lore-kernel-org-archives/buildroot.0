Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F9D606A684
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n5dGnKhi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8EE6F60651;
	Thu, 31 Dec 2026 16:30:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TGddQjBdjZPr; Thu, 31 Dec 2026 16:30:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9CC46606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798734618;
	b=E8TuzNB4c3YYf0aHJRNwKrXgyO2NTrBx1RQP7+huFVfkyNLTBo9nO7tBrG/+nbkR5wwN
	 /8q2Ecqxdu2SdDvCd1kFNiTAabhNN7vTny19LcpvzLF7+cSm39U1mbRkuwggGu78+qDUu
	 SJd8TQCoKiRKtyN0LRqR/L1ceyPrs8dCTotUkq6KVwyWddYqvCT15AP4TlELld2a+tFO2
	 S30cXmInnrg7s1DOhNRAA+SA587Wv3r81jNIoE3Ugkp7joWd5GxHEKR40ZzxwA5oRxDm7
	 lQ9S/spPV5OnQeAv1K9Sln35r2X2Fz9+lTUcjIgnBbEW3hk1704NuIV/AQe2//UkoOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798734618;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+BZMYXRaY0avQVkPcZtKRLWntg+/0urcO3RwcOVakaQ=;
	b=j1aF0CqQ4vbaZfoTwPl20QZ/s8cNkEn1KR43upS6srsgtNl/3jQ5lkuNZ1Nt30864beM
	 pUZRjQ+NrA/zZBQpa/MAUi6JfoZN9oW2Lp4+pSIuAEarFa5wW0oTJfqsa8YT2HDjR54m9
	 2+eO6azeYIJLUrtZm5YQNVfH+3lODH7TzpHDIYbbzWU2ValfeDM0ZxhhhSXSQ72AXRxek
	 aHkq3cnWH8TTNo9N3R6eBvhtuqtmdLpHmzD6rjvj7OqCKTaO69fsODnQ1PKzzPhdede9R
	 JWz0P/kKWUAZmDjAyS+L3q36xlbN3O1F2GQx2AUpgd4qjXmkI2LARs1KFg07g3u7A3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798734618;
	bh=+BZMYXRaY0avQVkPcZtKRLWntg+/0urcO3RwcOVakaQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n5dGnKhiJp0rGHKXBw8zEvFTaCv4Dl1J0rJSHsXaKO2wLROaSD9vyPccr/0AxjfYa
	 Nt4SNuNDGLhy//WiF516A+AY4zdRfPCapQyWNbf3neScDpN6c5fbnEnH7I2NxjgqNg
	 v2cvtYfJHDGGtdvswO3xJacrD+SjZwEqavcwF8zs+8RL0l1oQJXkZbrFQeWboyw9Xn
	 UQlgsm46gL3HrPsfgGN1ph7LU8Cztk93I4CMwjgSMJ7/v0vodvg84o8US/YcHiXPHH
	 l5Ru+l2lP7+2ugpWzIdByrwXoKLaWMUYKi60N9d6ztGZlhjBDFa2DIjCiWl2TWyVdR
	 ZJW2rEy8lq7qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9CC46606EC;
	Thu, 31 Dec 2026 16:30:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 11E93E2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:30:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 042A7606EC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:30:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xl3-n-VseIQz for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:30:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 14B4660651
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 14B4660651
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:30:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1D2054E4039A;
 Thu, 31 Dec 2026 16:30:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D787D608A6;
 Thu, 31 Dec 2026 16:30:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A541F11550051; Thu, 31 Dec 2026 17:30:07 +0100 (CET)
Date: Thu, 31 Dec 2026 17:30:06 +0100
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azaC_B_TfGsCsdI3@windsurf>
References: <20261102103825.381431-1-adam.duskett@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261102103825.381431-1-adam.duskett@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/mender-artifact: depend on
 BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 02, 2026 at 11:38:25AM +0100, Adam Duskett wrote:
> host-mender-artifact uses a vendored github.com/mendersoftware/openssl package.
> Every file that defines Ctx, Conn, NewCtxFromFiles and so on has import "C".
> When CGO_ENABLED=0, Go skips those files, produces the following errors:
> ```
> vendor/github.com/mendersoftware/openssl/net.go:25:7: undefined: Ctx
> vendor/github.com/mendersoftware/openssl/net.go:45:43: undefined: Ctx
> vendor/github.com/mendersoftware/openssl/net.go:53:41: undefined: Ctx
> vendor/github.com/mendersoftware/openssl/net.go:81:38: undefined: Ctx
> vendor/github.com/mendersoftware/openssl/net.go:81:62: undefined: Conn
> vendor/github.com/mendersoftware/openssl/net.go:100:45: undefined: Ctx
> vendor/github.com/mendersoftware/openssl/net.go:101:20: undefined: Conn
> vendor/github.com/mendersoftware/openssl/net.go:163:54: undefined: Ctx
> vendor/github.com/mendersoftware/openssl/net.go:163:78: undefined: Conn
> vendor/github.com/mendersoftware/openssl/http.go:38:14: undefined: NewCtxFromFiles
> vendor/github.com/mendersoftware/openssl/http.go:38:14: too many errors
> ```
> 
> Fixes:
> https://autobuild.buildroot.net/results/10ed7f2457c197facc439fa626e446fc6424d79d//
> https://autobuild.buildroot.net/results/4c4bfa2f35bcb1a6023fc9c879479afe8cdba870/
> https://autobuild.buildroot.net/results/4f38f75f893bdf1801f60dc0a86ab23b60e518e9/
> https://autobuild.buildroot.net/results/ac955c67490ce8d58f0b373aecec85068b4e3b07/
> 
> Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>

Thanks for the patch! I've applied it to the Buildroot tree with a few
changes:

- Use BR2_PACKAGE_HOST_GO_HOST_CGO_LINKING_SUPPORTS instead of
  BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS, as suggested by
  Giulio. This is the symbol that controls CGO_ENABLED for host Go
  packages; using the TARGET symbol would also hide host-mender-artifact
  on targets where target Go is unavailable but host Go CGO works
  (e.g. or1k on x86_64).

- Add the same dependency to the "mender-update-modules needs mender"
  comment so that the menuconfig comment reflects the new dependency.

- Add Fixes: tags for the autobuilder failures and for the introducing
  commit 7b4561650d ("package/mender-artifact: bump version to 3.11.2"),
  and adjust the commit title/message accordingly.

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
